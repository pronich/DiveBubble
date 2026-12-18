import 'dart:async';

import 'package:dive_computer/dive_computer.dart';
import 'package:flutter/foundation.dart';

import '../../../../data/repositories/dive_computer_repository.dart';
import '../../../../domain/computer_dives.dart';
import 'profile_view_model.dart';

enum LoadStep { search, help, reading, review, saved }

enum LoadProblem { notFound, couldNotConnect, connectionLost, bluetoothOff, notAllowed, notSupported }

/// Search for a computer, read it, choose dives, save.
class LoadDivesViewModel extends ChangeNotifier {
  LoadDivesViewModel({required this.profile, required this.computers});

  static const _searchTime = Duration(seconds: 30);

  final ProfileViewModel profile;
  final DiveComputerRepository computers;

  LoadStep step = LoadStep.search;
  LoadProblem problem = LoadProblem.notFound;

  List<FoundComputer> found = const [];
  Map<String, DateTime> lastLoads = const {};

  FoundComputer? computer;
  bool isConnected = false;

  /// Nothing was ever loaded from it, so all of its dives are being read.
  bool isFirstLoad = false;
  int readCount = 0;
  double? progress;

  ReadingEnd? end;

  /// Some of the computer's dives were left out because the log has them.
  bool hasKnownDives = false;
  List<NewComputerDive> dives = const [];
  final skipped = <NewComputerDive>{};
  List<String> addedIds = const [];
  bool isSaving = false;

  StreamSubscription<FoundComputer>? _search;
  Timer? _searchTimeout;
  Reading? _reading;
  int? _serial;
  String? _newestNextTime;
  bool _disposed = false;

  /// The next read takes every dive: set by [readEverything] until the computer shows up again.
  bool everythingNext = false;

  List<NewComputerDive> get chosen => [for (final d in dives) if (!skipped.contains(d)) d];

  Future<void> search() async {
    await _stopSearch();
    if (_disposed) return;
    step = LoadStep.search;
    found = const [];
    notifyListeners();
    _search = computers.reader.search().listen(
      (c) {
        _searchTimeout?.cancel();
        // Back in Bluetooth mode after a load: carry on with reading everything.
        if (everythingNext && c.deviceId == computer?.deviceId) {
          unawaited(read(c, everything: true));
          return;
        }
        found = [...found, c];
        notifyListeners();
      },
      onError: (Object error) => _fail(switch (error) {
        SearchException(problem: SearchProblem.bluetoothOff) => LoadProblem.bluetoothOff,
        SearchException(problem: SearchProblem.notSupported) => LoadProblem.notSupported,
        _ => LoadProblem.notAllowed,
      }),
    );
    _searchTimeout = Timer(_searchTime, () => _fail(LoadProblem.notFound));
    lastLoads = await computers.lastLoads();
    _changed();
  }

  void showHelp() => _fail(LoadProblem.notFound);

  void _fail(LoadProblem why) {
    unawaited(_stopSearch());
    problem = why;
    step = LoadStep.help;
    _changed();
  }

  Future<void> _stopSearch() async {
    _searchTimeout?.cancel();
    final search = _search;
    _search = null;
    await search?.cancel();
  }

  /// The computer leaves Bluetooth mode after a load, so reading everything starts with a new search.
  Future<void> readEverything() {
    everythingNext = true;
    return search();
  }

  /// [everything] also reads dives that were loaded, skipped or deleted before.
  Future<void> read(FoundComputer from, {bool everything = false}) async {
    if (step == LoadStep.reading) return;
    everything = everything || (everythingNext && from.deviceId == computer?.deviceId);
    everythingNext = false;
    computer = from;
    step = LoadStep.reading;
    isConnected = false;
    readCount = 0;
    progress = null;
    dives = const [];
    skipped.clear();
    _serial = null;
    notifyListeners();

    // Some phones can't connect while they are still searching.
    await _stopSearch();
    final known = await computers.newestKnown();
    if (_disposed) return;
    final read = <ComputerDive>[];
    final reading = _reading = computers.reader.read(
      from,
      newestKnown: everything ? const {} : known,
      onInfo: (info) {
        _serial = info.serial;
        isConnected = true;
        isFirstLoad = everything || !known.containsKey(info.serial);
        _changed();
      },
      onDive: (dive) {
        read.add(dive);
        readCount = read.length;
        _changed();
      },
      onProgress: (value) {
        progress = value;
        _changed();
      },
    );
    final result = end = await reading.end;
    _reading = null;
    if (_disposed) return;

    final serial = _serial;
    if (serial == null || (read.isEmpty && result == ReadingEnd.interrupted)) {
      if (result == ReadingEnd.stopped) return search();
      return _fail(result == ReadingEnd.couldNotConnect ? LoadProblem.couldNotConnect : LoadProblem.connectionLost);
    }
    final previous = known[serial];
    // A broken load is repeated from where it was; stopping the very first one means "the older ones aren't needed".
    final isFinal = result == ReadingEnd.complete || (result == ReadingEnd.stopped && previous == null);
    _newestNextTime = isFinal ? read.firstOrNull?.id ?? previous : previous;
    dives = newComputerDives(read, serial, profile.diveLog);
    hasKnownDives = dives.length < read.length || (previous != null && !everything);
    step = LoadStep.review;
    // With nothing to save there will be no "Save" to remember this load.
    if (dives.isEmpty) await _remember();
    _changed();
  }

  void stopReading() => _reading?.stop();

  void toggle(NewComputerDive dive) {
    if (!skipped.remove(dive)) skipped.add(dive);
    notifyListeners();
  }

  Future<void> save() async {
    if (isSaving) return;
    isSaving = true;
    notifyListeners();
    addedIds = await profile.addComputerDives(chosen);
    await _remember();
    isSaving = false;
    step = LoadStep.saved;
    _changed();
  }

  Future<void> _remember() => computers.remember(computer!, _serial!, newest: _newestNextTime);

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_stopSearch());
    _reading?.stop();
    super.dispose();
  }
}
