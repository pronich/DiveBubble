import 'dart:async';
import 'dart:io';

import 'package:dive_computer/dive_computer.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/computer_dives.dart';
import '../../domain/entities/dive_buddies.dart';
import '../../domain/entities/dive_log_entry.dart';
import '../services/attachment_cache_service.dart';
import '../services/auth_required_exception.dart';
import '../services/dive_log_api_service.dart';
import '../services/error_codes.dart';
import '../services/local_store.dart';

enum _Photo { unchanged, set, removed }

/// What the server doesn't know yet about one dive.
class _Pending {
  _Pending({
    this.isNew = false,
    this.fields = false,
    this.profile = false,
    this.deleted = false,
    this.photo = _Photo.unchanged,
    this.photoFile,
    this.original,
    this.error,
  });

  /// Grows with every edit, so a reply to an older version can't mark a newer one as sent.
  int revision = 0;
  bool isNew;
  bool fields;

  /// The chart from a dive computer goes along with the fields.
  bool profile;
  bool deleted;
  _Photo photo;
  String? photoFile;

  /// The computer's bytes for this dive, waiting on the phone to be sent.
  ({String file, String format, int model})? original;
  String? error;

  bool get isDone => !deleted && !fields && photo == _Photo.unchanged && original == null;

  factory _Pending.fromJson(Map<String, dynamic> json) => _Pending(
    isNew: json['isNew'] == true,
    fields: json['fields'] == true,
    profile: json['profile'] == true,
    deleted: json['deleted'] == true,
    photo: _Photo.values.asNameMap()[json['photo']] ?? _Photo.unchanged,
    photoFile: json['photoFile'] as String?,
    original: switch (json['original']) {
      {'file': final String file, 'format': final String format, 'model': final int model} => (
        file: file,
        format: format,
        model: model,
      ),
      _ => null,
    },
    error: json['error'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'isNew': isNew,
    'fields': fields,
    if (profile) 'profile': true,
    'deleted': deleted,
    'photo': photo.name,
    if (photoFile != null) 'photoFile': photoFile,
    if (original case final o?) 'original': {'file': o.file, 'format': o.format, 'model': o.model},
    if (error != null) 'error': error,
  };
}

class _Record {
  _Record(this.entry, [this.pending]);

  DiveLogEntry entry;
  _Pending? pending;
}

/// The dive log as this phone sees it. Every change is saved here first and sent when there is a connection.
class DiveLogRepository extends ChangeNotifier {
  DiveLogRepository({
    required DiveLogApiService service,
    required LocalStore store,
    required Future<String?> Function() currentUserId,
    Future<void> Function(String url, String path)? cachePhoto,
  }) : _cachePhoto = cachePhoto ?? _putInPhotoCache,
       _service = service,
       _store = store,
       _currentUserId = currentUserId;

  static const _retryAfter = Duration(seconds: 30);

  final DiveLogApiService _service;
  final LocalStore _store;
  final Future<String?> Function() _currentUserId;
  final Future<void> Function(String url, String path) _cachePhoto;

  String? _userId;
  List<_Record> _records = [];
  List<DiveLogEntry> _entries = const [];
  String _photosPath = '';
  Timer? _retry;
  Future<void>? _queuedSync;

  // Network work runs one job at a time, so a refresh never overwrites an edit that is being sent.
  Future<void> _network = Future.value();

  /// Whose dives are loaded; null when signed out.
  String? get userId => _userId;

  /// Signed out, with the dives kept only on this phone.
  bool get isGuest => _opened && _userId == null;

  /// The guest's log, and the name other per-diver files on the phone use for a guest.
  static const guestKey = 'guest';

  bool _opened = false;

  Future<bool> isSignedInAs(String userId) async => await _currentUserId() == userId;

  /// Newest first.
  List<DiveLogEntry> get entries => _entries;

  static String _file(String? userId) => 'dives-${userId ?? guestKey}';

  Future<void>? _opening;

  /// Loads the signed-in diver's dives from the phone; does nothing when they already are.
  Future<void> open() => _opening ??= _open().whenComplete(() => _opening = null);

  Future<void> _open() async {
    final userId = await _currentUserId();
    if (_opened && userId == _userId) return;
    final previous = _userId;
    // Unsent dives stay on the phone until the same diver signs in again.
    if (previous != null && !_records.any((r) => r.pending != null)) await _store.delete(_file(previous));

    _retry?.cancel();
    _photosPath = await _store.photosPath();
    final json = await _store.read(_file(userId));
    _records = [
      for (final item in (json?['dives'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
        _Record(
          DiveLogEntry.fromJson(item['entry'] as Map<String, dynamic>),
          item['pending'] == null ? null : _Pending.fromJson(item['pending'] as Map<String, dynamic>),
        ),
    ];
    _userId = userId;
    _opened = true;
    _publish();
  }

  /// Removes a deleted account's dives from the phone, unsent ones included.
  Future<void> erase(String userId) async {
    final json = await _store.read(_file(userId));
    for (final item in (json?['dives'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>()) {
      final pending = item['pending'] as Map<String, dynamic>?;
      if (pending == null) continue;
      await _dropFiles(_Pending.fromJson(pending));
    }
    if (_userId == userId) {
      _records = [];
      _publish();
    }
    await _store.delete(_file(userId));
  }

  Future<void> create(DiveDraft draft, {String? photoPath}) async {
    _checkTimeIsFree(draft.divedAt);
    final id = const Uuid().v4();
    final pending = _Pending(isNew: true, fields: true);
    if (photoPath != null) await _attachPhoto(id, pending, photoPath);
    _records.add(_Record(DiveLogEntry.manual(id: id, draft: draft), pending));
    await _changed();
  }

  /// Adds dives read from a computer, or completes the entries they belong to. Returns the ids of the added ones.
  Future<List<String>> addComputerDives(List<NewComputerDive> dives) async {
    final added = <String>[];
    for (final d in dives) {
      final existing = _records.where((r) => r.entry.id == d.existingId && r.pending?.deleted != true).firstOrNull;
      if (existing != null) {
        existing.entry = d.refresh
            ? existing.entry.withRefreshedChart(d.dive)
            : existing.entry.withComputerDive(d.dive, d.computerDiveId);
        final pending = _touch(existing)
          ..fields = true
          ..profile = true;
        await _keepOriginal(existing.entry.id, pending, d.dive.original);
      } else {
        final id = const Uuid().v4();
        final pending = _Pending(isNew: true, fields: true, profile: true);
        await _keepOriginal(id, pending, d.dive.original);
        _records.add(_Record(DiveLogEntry.fromComputer(d.dive, id: id, computerDiveId: d.computerDiveId), pending));
        added.add(id);
      }
    }
    await _changed();
    return added;
  }

  Future<void> _keepOriginal(String id, _Pending pending, ComputerOriginal? original) async {
    if (original == null || kIsWeb) return;
    final previous = pending.original?.file;
    final name = '$id-${DateTime.now().millisecondsSinceEpoch}';
    await _store.addOriginal(name, original.bytes);
    pending.original = (file: name, format: original.format, model: original.model);
    if (previous != null) await _store.deleteOriginal(previous);
  }

  /// Removes what a dive kept on the phone while waiting to be sent.
  Future<void> _dropFiles(_Pending? pending) async {
    final photo = pending?.photoFile;
    if (photo != null) await _store.deletePhoto(photo);
    final original = pending?.original?.file;
    if (original != null) await _store.deleteOriginal(original);
  }

  /// [photoPath] replaces the photo and [removePhoto] clears it; with neither the photo stays.
  Future<void> update(String id, DiveDraft draft, {String? photoPath, bool removePhoto = false}) async {
    _checkTimeIsFree(draft.divedAt, exceptId: id);
    final record = _record(id);
    record.entry = record.entry.withDraft(draft);
    final pending = _touch(record)..fields = true;
    await _editPhoto(id, pending, photoPath, removePhoto);
    await _changed();
  }

  /// The dive's group, made up on the phone the first time its QR is shown, so it works offline.
  Future<String> shareGroup(String id) async {
    final record = _record(id);
    final existing = record.entry.groupId;
    if (existing != null) return existing;
    final group = const Uuid().v4();
    record.entry = record.entry.inGroup(group);
    _touch(record).fields = true;
    await _changed();
    return group;
  }

  /// Adds a buddy's dive to this log as the diver's own entry. Returns its id.
  Future<String> takeSharedDive(SharedDive dive) async {
    final draft = dive.toDraft();
    _checkTimeIsFree(draft.divedAt);
    final id = const Uuid().v4();
    final entry = DiveLogEntry(
      id: id,
      source: 'manual',
      divedAt: draft.divedAt,
      utcOffsetMinutes: dive.utcOffsetMinutes,
      createdAt: DateTime.now(),
    ).withDraft(draft).inGroup(dive.groupId, sharedByUserId: dive.userId, sharedByName: dive.name);
    _records.add(_Record(entry, _Pending(isNew: true, fields: true)));
    await _changed();
    return id;
  }

  /// Joins the diver's own entry to a buddy's dive; none of the diver's data changes.
  Future<void> linkToSharedDive(String id, SharedDive dive) async {
    final record = _record(id);
    record.entry = record.entry.inGroup(dive.groupId);
    _touch(record).fields = true;
    await _changed();
  }

  Future<void> leaveGroup(String id) async {
    final record = _record(id);
    record.entry = record.entry.inGroup(null);
    _touch(record).fields = true;
    await _changed();
  }

  /// How far apart two logs of one dive may start: computers and hand-typed times drift.
  static const sameDiveWindow = Duration(minutes: 30);

  /// The diver's entry of this dive: already linked, or the one starting closest to it.
  DiveLogEntry? entryMatching(SharedDive dive) {
    final linked = _entries.where((e) => e.groupId == dive.groupId).firstOrNull;
    if (linked != null) return linked;
    DiveLogEntry? best;
    for (final e in _entries) {
      final gap = e.divedAt.difference(dive.divedAt).abs();
      if (gap <= sameDiveWindow && (best == null || gap < best.divedAt.difference(dive.divedAt).abs())) best = e;
    }
    return best;
  }

  Future<void> setPhoto(String id, String? photoPath) async {
    await _editPhoto(id, _touch(_record(id)), photoPath, photoPath == null);
    await _changed();
  }

  Future<void> delete(String id) async {
    if (isGuest) {
      final record = _record(id);
      _records.remove(record);
      await _dropFiles(record.pending);
      return _changed();
    }
    // Sent even for a dive the server may never have seen: its "created" reply could have been lost.
    _touch(_record(id)).deleted = true;
    await _changed();
  }

  _Record _record(String id) => _records.firstWhere((r) => r.entry.id == id);

  _Pending _touch(_Record record) => (record.pending ??= _Pending())
    ..revision += 1
    ..error = null;

  void _checkTimeIsFree(DateTime time, {String? exceptId}) {
    final taken = _records.any(
      (r) => r.entry.id != exceptId && r.pending?.deleted != true && r.entry.divedAt.isAtSameMomentAs(time),
    );
    if (taken) throw Exception(describeErrorCode('dive_time_taken'));
  }

  Future<void> _editPhoto(String id, _Pending pending, String? path, bool remove) async {
    if (path == null && !remove) return;
    final previous = pending.photoFile;
    if (path != null) {
      await _attachPhoto(id, pending, path);
    } else {
      pending
        ..photo = _Photo.removed
        ..photoFile = null;
    }
    if (previous != null) await _store.deletePhoto(previous);
  }

  Future<void> _attachPhoto(String id, _Pending pending, String path) async {
    final dot = path.lastIndexOf('.');
    final extension = dot > path.lastIndexOf('/') ? path.substring(dot) : '.jpg';
    final name = '$id-${DateTime.now().millisecondsSinceEpoch}$extension';
    await _store.addPhoto(path, name);
    pending
      ..photo = _Photo.set
      ..photoFile = name;
  }

  /// Saved on the phone before this returns; sending goes on in the background.
  Future<void> _changed() async {
    _publish();
    await _save();
    unawaited(sync());
  }

  Future<void> _save() {
    if (!_opened) return Future.value();
    return _store.write(_file(_userId), {
      'dives': [
        for (final r in _records) {'entry': r.entry.toJson(), if (r.pending != null) 'pending': r.pending!.toJson()},
      ],
    });
  }

  void _publish() {
    _entries = [
      for (final r in _records)
        if (r.pending?.deleted != true) _view(r),
    ]..sort((a, b) => b.divedAt.compareTo(a.divedAt));
    notifyListeners();
  }

  DiveLogEntry _view(_Record r) {
    final p = r.pending;
    return r.entry.withLocalState(
      photoUrl: p == null || p.photo == _Photo.unchanged ? r.entry.photoUrl : null,
      localPhotoPath: p?.photoFile == null ? null : '$_photosPath/${p!.photoFile}',
      // A guest's dives aren't waiting for anything: they stay on the phone.
      isPending: p != null && _userId != null,
      syncError: p?.error,
    );
  }

  Future<T> _enqueue<T>(Future<T> Function() job) {
    final result = _network.then((_) => job());
    _network = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// Sends whatever is waiting; on a bad connection it tries again by itself.
  Future<void> sync() => _queuedSync ??= _enqueue(() async {
    // From here on new edits queue another run, since this one may already be past them.
    _queuedSync = null;
    try {
      await _push();
    } catch (e) {
      debugPrint('dive log: sending postponed: $e');
    }
  });

  /// Sends what is waiting, then takes the server's current list. Throws when there is no connection.
  Future<void> refresh() => _enqueue(() async {
    final userId = _userId;
    if (userId == null) throw const AuthRequiredException();
    // A pull to refresh is also the diver's way to retry a dive the server refused.
    for (final r in _records) {
      r.pending?.error = null;
    }
    await _adoptGuestDives(userId);
    await _push();
    final fetched = await _service.fetchEntries();
    if (_userId != userId) return;

    final waiting = {
      for (final r in _records)
        if (r.pending != null) r.entry.id: r,
    };
    _records = [for (final entry in fetched) waiting.remove(entry.id) ?? _Record(entry), ...waiting.values];
    _publish();
    await _save();
  });

  /// Moves dives logged before signing in into this account, leaving out ones it already has.
  Future<void> _adoptGuestDives(String userId) async {
    final json = await _store.read(_file(null));
    if (json == null) return;
    final guest = [
      for (final item in (json['dives'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
        _Record(
          DiveLogEntry.fromJson(item['entry'] as Map<String, dynamic>),
          item['pending'] == null ? null : _Pending.fromJson(item['pending'] as Map<String, dynamic>),
        ),
    ];
    if (guest.isNotEmpty) {
      final known = [...await _service.fetchEntries(), for (final r in _records) r.entry];
      if (_userId != userId) return;
      for (final g in guest) {
        final duplicate = known.any(
          (e) =>
              (g.entry.computerDiveId != null && e.computerDiveId == g.entry.computerDiveId) ||
              e.divedAt.isAtSameMomentAs(g.entry.divedAt),
        );
        if (duplicate) {
          await _dropFiles(g.pending);
          continue;
        }
        _records.add(g..pending = (g.pending ?? _Pending(isNew: true, fields: true)));
      }
      _publish();
      await _save();
    }
    await _adoptGuestComputers(userId);
    await _store.delete(_file(null));
  }

  // How far each computer was read moves along with the dives, so the next load doesn't start over.
  Future<void> _adoptGuestComputers(String userId) async {
    final guest = await _store.read('computers-$guestKey');
    if (guest == null) return;
    final mine = await _store.read('computers-$userId') ?? {};
    guest.forEach((serial, computer) => mine.putIfAbsent(serial, () => computer));
    await _store.write('computers-$userId', mine);
    await _store.delete('computers-$guestKey');
  }

  Future<void> requestComputer(String model) => _service.requestComputer(model);

  final _places = <String, List<String>>{};

  /// Kept for the app's lifetime: these change slowly. A failed fetch is tried again next time.
  Future<List<String>> places({String? country}) async {
    final key = country?.trim().toLowerCase() ?? '';
    return _places[key] ??= await _service.fetchPlaces(country: key.isEmpty ? null : country!.trim());
  }

  Future<DiveLogImportResult> importFile(String filePath) async {
    final result = await _service.importFile(filePath);
    await refresh();
    return result;
  }

  Future<void> _push() async {
    _retry?.cancel();
    final userId = _userId;
    while (userId != null) {
      // Checked before every request: the token always belongs to whoever is signed in now.
      if (_userId != userId || await _currentUserId() != userId) return;
      final record = _records.where((r) => r.pending != null && r.pending!.error == null).firstOrNull;
      if (record == null) return;

      final pending = record.pending!;
      final revision = pending.revision;
      try {
        await _send(record, pending, revision);
      } on DiveLogRejectedException catch (e) {
        if (pending.revision == revision) {
          if (e.isNotFound) {
            _records.remove(record); // deleted on another device
          } else {
            pending.error = e.message;
          }
        }
      } catch (_) {
        if (_userId == userId) _retry = Timer(_retryAfter, sync);
        rethrow;
      }
      if (_userId != userId) return;
      if (pending.isDone) record.pending = null;
      _publish();
      await _save();
    }
  }

  /// One step for one dive: its deletion, its fields, or its photo.
  Future<void> _send(_Record record, _Pending pending, int revision) async {
    final id = record.entry.id;
    bool unchanged() => pending.revision == revision;

    if (pending.deleted) {
      try {
        await _service.deleteEntry(id);
      } on DiveLogRejectedException catch (e) {
        if (!e.isNotFound) rethrow;
      }
      _records.remove(record);
      await _dropFiles(pending);
      return;
    }

    if (pending.fields) {
      final saved = pending.isNew
          ? await _service.createEntry(record.entry, withProfile: pending.profile)
          : await _service.updateEntry(record.entry, withProfile: pending.profile);
      pending.isNew = false;
      if (!unchanged()) return;
      record.entry = saved;
      pending
        ..fields = false
        ..profile = false;
      return;
    }

    if (pending.original case final original?) {
      final bytes = await _store.readOriginal(original.file);
      try {
        if (bytes != null) {
          await _service.putOriginal(id, format: original.format, model: original.model, bytes: bytes);
        }
      } on DiveLogRejectedException catch (e) {
        // Only a convenience for later: a refusal must not hold the dive back.
        debugPrint('dive log: original refused: $e');
      }
      if (pending.original?.file == original.file) pending.original = null;
      await _store.deleteOriginal(original.file);
      return;
    }

    final file = pending.photoFile;
    if (pending.photo == _Photo.set && file != null) {
      final path = '$_photosPath/$file';
      // Without this a lost file would block every dive queued behind it.
      if (!await File(path).exists()) {
        pending
          ..photo = _Photo.unchanged
          ..photoFile = null;
        return;
      }
      final saved = await _service.uploadPhoto(id, path);
      if (!unchanged()) return;
      await _keepDownloaded(saved.photoUrl, path);
      record.entry = saved;
      pending
        ..photo = _Photo.unchanged
        ..photoFile = null;
      await _store.deletePhoto(file);
      return;
    }

    final saved = await _service.deletePhoto(id);
    if (!unchanged()) return;
    record.entry = saved;
    pending.photo = _Photo.unchanged;
  }

  // The phone already has this picture, so it goes to the photo cache instead of being downloaded again.
  Future<void> _keepDownloaded(String? url, String path) async {
    if (url == null) return;
    try {
      // Only a convenience, so it must never hold up the dives waiting behind this one.
      await _cachePhoto(url, path).timeout(const Duration(seconds: 10));
    } catch (e) {
      debugPrint('dive log: could not cache the photo: $e');
    }
  }

  static Future<void> _putInPhotoCache(String url, String path) async => AttachmentCacheService.instance.putFile(
    url,
    await File(path).readAsBytes(),
    fileExtension: path.split('.').last,
  );

  @override
  void dispose() {
    _retry?.cancel();
    super.dispose();
  }
}
