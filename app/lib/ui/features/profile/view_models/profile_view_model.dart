import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../../data/services/error_codes.dart';

import '../../../../data/repositories/dive_buddies_repository.dart';
import '../../../../data/repositories/dive_computer_repository.dart';
import '../../../../data/repositories/dive_log_repository.dart';
import '../../../../data/repositories/gear_repository.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../data/repositories/specialty_repository.dart';
import '../../../../data/services/auth_required_exception.dart';
import '../../../../domain/computer_dives.dart';
import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../domain/entities/gear_ownership.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../domain/entities/specialty_certification.dart';

class ProfileViewModel extends ChangeNotifier {
  // specialtyRepository/gearRepository/diveLogRepository are optional — the throwaway ProfileViewModel LoginSheet builds to open EditProfilePage during onboarding only ever calls submit().
  ProfileViewModel({
    required ProfileRepository repository,
    SpecialtyRepository? specialtyRepository,
    GearRepository? gearRepository,
    DiveLogRepository? diveLogRepository,
    this.diveComputers,
    this.buddies,
  }) : _repository = repository,
       _specialtyRepository = specialtyRepository,
       _gearRepository = gearRepository,
       _diveLogRepository = diveLogRepository {
    _diveLogRepository?.addListener(notifyListeners);
    buddies?.addListener(notifyListeners);
  }

  final ProfileRepository _repository;
  final SpecialtyRepository? _specialtyRepository;
  final GearRepository? _gearRepository;
  final DiveLogRepository? _diveLogRepository;
  final DiveComputerRepository? diveComputers;
  final DiveBuddiesRepository? buddies;

  /// The signed-in diver, as far as the dive log knows.
  String? get userId => _diveLogRepository?.userId;

  /// Not signed in: dives are kept only on this phone, nothing that needs the server works.
  bool get isGuest => _diveLogRepository?.isGuest ?? false;

  /// Set by the app shell, which can show the sign-in sheet; [reason] says why an account is needed.
  Future<bool> Function(String reason)? signInPrompt;

  /// True when signed in already or right now; a guest's dives move into the account on the way.
  Future<bool> ensureAccount(String reason) async => !isGuest || (await signInPrompt?.call(reason) ?? false);

  /// False when it couldn't be sent.
  Future<bool> requestComputer(String model) async {
    try {
      await _diveLogRepository!.requestComputer(model);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Places other divers logged; empty when offline, the diver's own log still suggests.
  Future<List<String>> divePlaces({String? country}) async {
    try {
      return await _diveLogRepository!.places(country: country);
    } catch (_) {
      return const [];
    }
  }

  Profile? _profile;
  Profile? get profile => _profile;

  List<SpecialtyCertification> _specialties = [];
  List<SpecialtyCertification> get specialties => _specialties;

  List<GearOwnership> _gear = [];
  List<GearOwnership> get gear => _gear;

  /// Newest first; includes dives saved on this phone that the server doesn't have yet.
  List<DiveLogEntry> get diveLog => _diveLogRepository?.entries ?? const [];

  bool _isOffline = false;

  /// The last load found no connection, so what's shown is the copy kept on the phone.
  bool get isOffline => _isOffline;

  bool _importFailedOffline = false;

  /// The last file import never reached the server, so it needs a connection, not a different file.
  bool get importFailedOffline => _importFailedOffline;

  /// diveCount alone under-counts once anything's logged (most visibly after zeroing it out via "All my dives are logged").
  /// The name links and web pages show: the one chosen in privacy, or the first name.
  String get nameInLinks {
    final chosen = _profile?.nameInLinks.trim() ?? '';
    return chosen.isNotEmpty ? chosen : firstNameOf(_profile?.displayName ?? '');
  }

  int get totalDiveCount => (isGuest ? 0 : _profile?.diveCount ?? 0) + diveLog.length;

  /// Unlogged dives are assumed to come before the log, so the newest dive's number matches the total shown above the list.
  int diveNumberAt(int index) => totalDiveCount - index;

  /// The number a dive started at [time] would get if it were added now.
  int numberForNewDive(DateTime time) => totalDiveCount + 1 - diveLog.where((e) => e.divedAt.isAfter(time)).length;

  bool _isSubmittingDiveLog = false;
  bool get isSubmittingDiveLog => _isSubmittingDiveLog;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  bool _isUploadingPhoto = false;
  bool get isUploadingPhoto => _isUploadingPhoto;

  // Tracks *which* card is uploading, since several specialty cards can be on screen at once and a shared bool would spin all of them.
  String? _uploadingSpecialtyId;
  String? get uploadingSpecialtyId => _uploadingSpecialtyId;

  String? _error;
  String? get error => _error;

  bool _needsSignIn = false;
  bool get needsSignIn => _needsSignIn;

  Timer? _reconnect;

  /// [quietly] keeps what's on screen instead of showing a spinner.
  Future<void> load({bool quietly = false}) async {
    _reconnect?.cancel();
    _isLoading = !quietly;
    _error = null;
    _needsSignIn = false;
    notifyListeners();

    final dives = _diveLogRepository;
    await dives?.open();
    final userId = dives?.userId;
    if (dives != null && _profile?.id != userId)
      _profile = userId == null ? null : await _repository.cachedProfile(userId);
    // What the phone already has is shown right away, the server's answer replaces it below.
    notifyListeners();

    final errors = <Object>[];
    Future<void> part<T>(Future<T>? request, void Function(T) apply) async {
      if (request == null) return;
      try {
        apply(await request);
      } catch (e) {
        errors.add(e);
      }
    }

    await Future.wait([
      part(_repository.getProfile(), (v) => _profile = v),
      part(_specialtyRepository?.fetchSpecialties(), (v) => _specialties = v),
      part(_gearRepository?.fetchGear(), (v) => _gear = v),
      if (userId != null) part(dives!.refresh(), (_) {}),
      // Extras: being offline here must not hide the log.
      if (userId != null && buddies != null) buddies!.refreshQuietly(),
    ]);

    // A signed-in diver whose session can't be renewed right now is offline, not signed out.
    final stillSignedIn = userId != null && await dives!.isSignedInAs(userId);
    final noSession = errors.any((e) => e is AuthRequiredException);
    _needsSignIn = noSession && !stillSignedIn;
    _isOffline = !_needsSignIn && errors.any((e) => isConnectionError(e) || e is AuthRequiredException);
    if (!_needsSignIn && errors.isNotEmpty && !(_isOffline && _profile != null)) {
      _error = friendlyError(
        errors.firstWhere((e) => e is! AuthRequiredException, orElse: () => const SocketException('')),
      );
    }
    if (_isOffline) _reconnect = Timer(const Duration(seconds: 30), () => load(quietly: true));
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addSpecialty({
    required String specialty,
    String? customLabel,
    String? agency,
    String? certNumber,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final added = await _specialtyRepository!.addSpecialty(
        specialty: specialty,
        customLabel: customLabel,
        agency: agency,
        certNumber: certNumber,
      );
      _specialties = [..._specialties, added];
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> removeSpecialty(String id) async {
    try {
      await _specialtyRepository!.removeSpecialty(id);
      _specialties = _specialties.where((s) => s.id != id).toList();
      notifyListeners();
      return true;
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }

  Future<bool> setGearStatus({required String itemKey, required String status}) async {
    try {
      final updated = await _gearRepository!.setGearStatus(itemKey: itemKey, status: status);
      _gear = [..._gear.where((g) => g.itemKey != itemKey), updated];
      notifyListeners();
      return true;
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeGear(String itemKey) async {
    try {
      await _gearRepository!.deleteGear(itemKey);
      _gear = _gear.where((g) => g.itemKey != itemKey).toList();
      notifyListeners();
      return true;
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }

  /// Who sees the profile and the log, and the name links show; null leaves a setting as it is.
  Future<bool> updatePrivacy({String? profileVisibility, String? logVisibility, String? linkName}) async {
    final before = _profile;
    if (before != null) {
      _profile = before.copyWith(
        profileVisibility: profileVisibility ?? before.profileVisibility,
        logVisibility: logVisibility ?? before.logVisibility,
      );
      notifyListeners();
    }
    try {
      _profile = await _repository.updateProfile(
        profileVisibility: profileVisibility,
        logVisibility: logVisibility,
        linkName: linkName,
      );
      notifyListeners();
      return true;
    } catch (_) {
      // No _error here: it would swap the whole profile for an error screen; the caller shows a snackbar.
      _profile = before;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateLevel({
    required String certificationLevel,
    String? certificationAgency,
    String? certificationNumber,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      _profile = await _repository.updateProfile(
        certificationLevel: certificationLevel,
        certificationAgency: certificationAgency,
        certificationNumber: certificationNumber,
      );
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> uploadAvatar(String filePath) async {
    _isUploadingPhoto = true;
    notifyListeners();

    try {
      _profile = await _repository.uploadAvatar(filePath);
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isUploadingPhoto = false;
      notifyListeners();
    }
  }

  Future<bool> removeAvatar() async {
    _isUploadingPhoto = true;
    notifyListeners();

    try {
      _profile = await _repository.removeAvatar();
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isUploadingPhoto = false;
      notifyListeners();
    }
  }

  Future<bool> uploadCertificationPhoto(String filePath) async {
    _isUploadingPhoto = true;
    notifyListeners();

    try {
      _profile = await _repository.uploadCertificationPhoto(filePath);
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isUploadingPhoto = false;
      notifyListeners();
    }
  }

  Future<bool> uploadSpecialtyPhoto(String id, String filePath) async {
    _uploadingSpecialtyId = id;
    notifyListeners();

    try {
      final url = await _specialtyRepository!.uploadSpecialtyPhoto(id, filePath);
      _specialties = [
        for (final s in _specialties)
          if (s.id == id) s.copyWith(photoUrl: url) else s,
      ];
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _uploadingSpecialtyId = null;
      notifyListeners();
    }
  }

  /// Read once to prompt updating the unlogged-dives count in Edit Profile, then cleared so it doesn't repeat on every subsequent add.
  bool _justLoggedFirstEntry = false;
  bool consumeJustLoggedFirstEntry() {
    final v = _justLoggedFirstEntry;
    _justLoggedFirstEntry = false;
    return v;
  }

  /// Returns an error to show, or null once the dive is safe on the phone.
  Future<String?> addDive(DiveDraft draft, {String? photoPath}) => _writeDive(() async {
    final wasEmpty = diveLog.isEmpty;
    await _diveLogRepository!.create(draft, photoPath: photoPath);
    if (wasEmpty) _justLoggedFirstEntry = true;
  });

  /// Returns the ids of the added dives; the rest completed entries that were already there.
  Future<List<String>> addComputerDives(List<NewComputerDive> dives) async {
    final wasEmpty = diveLog.isEmpty;
    final added = await _diveLogRepository!.addComputerDives(dives);
    if (wasEmpty && added.isNotEmpty) _justLoggedFirstEntry = true;
    return added;
  }

  Future<String?> updateDive(String id, DiveDraft draft, {String? photoPath, bool removePhoto = false}) =>
      _writeDive(() => _diveLogRepository!.update(id, draft, photoPath: photoPath, removePhoto: removePhoto));

  Future<String?> setDivePhoto(String id, String? photoPath) =>
      _writeDive(() => _diveLogRepository!.setPhoto(id, photoPath));

  Future<String?> _writeDive(Future<void> Function() write) async {
    _isSubmittingDiveLog = true;
    notifyListeners();
    try {
      await write();
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      _isSubmittingDiveLog = false;
      notifyListeners();
    }
  }

  /// The dive's group id for its QR; works offline.
  Future<String> shareDive(String id) => _diveLogRepository!.shareGroup(id);

  /// Adds a buddy's dive to the log; returns the new entry's id, or throws with a message to show.
  Future<String> takeSharedDive(SharedDive dive, {String? proposalId}) async {
    final wasEmpty = diveLog.isEmpty;
    final id = await _diveLogRepository!.takeSharedDive(dive);
    if (wasEmpty) _justLoggedFirstEntry = true;
    if (proposalId != null) buddies?.dropProposal(proposalId);
    return id;
  }

  Future<void> linkToSharedDive(String id, SharedDive dive, {String? proposalId}) async {
    await _diveLogRepository!.linkToSharedDive(id, dive);
    if (proposalId != null) buddies?.dropProposal(proposalId);
  }

  Future<void> leaveDiveGroup(String id) => _diveLogRepository!.leaveGroup(id);

  Future<Profile> publicProfile(String userId) => _repository.getPublicProfile(userId);

  /// Blocking also ends the buddy link on the server.
  Future<void> blockUser(String userId) async {
    await _repository.blockUser(userId);
    await buddies?.refreshQuietly();
  }

  DiveLogEntry? entryMatching(SharedDive dive) => _diveLogRepository?.entryMatching(dive);

  /// After the account is deleted nothing of it should stay on the phone.
  Future<void> eraseLocalData(String userId) async {
    await _diveLogRepository?.erase(userId);
    await _repository.forgetCached(userId);
  }

  @override
  void dispose() {
    _reconnect?.cancel();
    _diveLogRepository?.removeListener(notifyListeners);
    buddies?.removeListener(notifyListeners);
    super.dispose();
  }

  /// A successful import with zero new dives (all duplicates) still returns null with an ImportResult the caller can inspect for the "N new, M already logged" toast.
  Future<DiveLogImportResult?> importDiveLog(String filePath) async {
    _isSubmittingDiveLog = true;
    notifyListeners();
    try {
      final wasEmpty = diveLog.isEmpty;
      final result = await _diveLogRepository!.importFile(filePath);
      if (wasEmpty && result.imported > 0) _justLoggedFirstEntry = true;
      _importFailedOffline = false;
      return result;
    } catch (e) {
      _importFailedOffline = isConnectionError(e);
      _error = friendlyError(e);
      return null;
    } finally {
      _isSubmittingDiveLog = false;
      notifyListeners();
    }
  }

  Future<bool> deleteDiveLogEntry(String id) async => (await deleteDiveLogEntries([id])).isNotEmpty;

  /// Returns the ids actually deleted, so the caller can report a partial failure.
  Future<List<String>> deleteDiveLogEntries(List<String> ids) async {
    final deleted = <String>[];
    for (final id in ids) {
      try {
        await _diveLogRepository!.delete(id);
        deleted.add(id);
      } catch (e) {
        _error = friendlyError(e);
      }
    }
    return deleted;
  }

  Future<bool> submit({
    required String displayName,
    required String location,
    required String bio,
    required int diveCount,
    required String languages,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      _profile = await _repository.updateProfile(
        displayName: displayName,
        location: location,
        bio: bio,
        diveCount: diveCount,
        languages: languages,
      );
      return true;
    } catch (e) {
      _error = friendlyError(e);
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
