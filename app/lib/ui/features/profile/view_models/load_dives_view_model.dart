import 'dart:async';

import 'package:dive_computer/dive_computer.dart';
import 'package:flutter/foundation.dart';

import '../../../../data/repositories/dive_computer_repository.dart';
import '../../../../domain/computer_dives.dart';
import 'profile_view_model.dart';

enum LoadStep { search, help, reading, choose, review, saved }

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

  /// The computer's list, newest first, while the diver picks what to read.
  List<ListedDive> listed = const [];
  Set<String> inLog = const {};

  /// In the log with a chart read before 2.1: ticked, to read it again and update it.
  Set<String> outdated = const {};
  final picked = <String>{};
  Completer<List<String>?>? _choice;
  bool isSaving = false;

  StreamSubscription<FoundComputer>? _search;
  Timer? _searchTimeout;
  Reading? _reading;
  int? _serial;
  String? _newestNextTime;
  bool _disposed = false;

  List<NewComputerDive> get chosen => [
    for (final d in dives)
      if (!skipped.contains(d)) d,
  ];

  Future<void> search() async {
    await _stopSearch();
    if (_disposed) return;
    step = LoadStep.search;
    found = const [];
    notifyListeners();
    _search = computers.reader.search().listen(
      (c) {
        _searchTimeout?.cancel();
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

  /// [everything] also reads dives that were loaded, skipped or deleted before.
  Future<void> read(FoundComputer from, {bool everything = false}) async {
    if (step == LoadStep.reading) return;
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
      choose: (all) => _choose(all, everything ? null : known[_serial]),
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
    // The diver saw the whole list, so next time only dives newer than it are ticked.
    _newestNextTime = result == ReadingEnd.complete ? listed.firstOrNull?.id ?? previous : previous;
    dives = newComputerDives(read, serial, profile.diveLog);
    // The dives were picked before reading, so there is nothing left to choose.
    if (result == ReadingEnd.complete) {
      if (dives.isEmpty) {
        await _remember();
        addedIds = const [];
        step = LoadStep.saved;
        return _changed();
      }
      return save();
    }
    hasKnownDives = dives.where((d) => !d.refresh).length < read.length || (previous != null && !everything);
    step = LoadStep.review;
    // With nothing to save there will be no "Save" to remember this load.
    if (dives.isEmpty) await _remember();
    _changed();
  }

  void stopReading() => _reading?.stop();

  /// Ticks the dives that are new since the last load (on the first load, all those not in the log) and those with a chart to update.
  Future<List<String>?> _choose(List<ListedDive> all, String? newestBefore) {
    listed = all;
    outdated = {
      for (final d in all)
        if (hasOutdatedChart(d, _serial!, profile.diveLog)) d.id,
    };
    inLog = {
      for (final d in all)
        if (!outdated.contains(d.id) && isListedInLog(d, _serial!, profile.diveLog)) d.id,
    };
    final after = newestBefore == null ? null : int.tryParse(newestBefore, radix: 16);
    picked
      ..clear()
      ..addAll([
        for (final d in all)
          if (outdated.contains(d.id) ||
              (!inLog.contains(d.id) && (after == null || int.parse(d.id, radix: 16) > after)))
            d.id,
      ]);
    final choice = _choice = Completer();
    step = LoadStep.choose;
    _changed();
    return choice.future;
  }

  void togglePick(String id) {
    if (inLog.contains(id)) return;
    if (!picked.remove(id)) picked.add(id);
    notifyListeners();
  }

  /// Picks every dive not in the log, or none when they are all picked already.
  void toggleAll() {
    final all = [
      for (final d in listed)
        if (!inLog.contains(d.id)) d.id,
    ];
    if (picked.length == all.length) {
      picked.clear();
    } else {
      picked.addAll(all);
    }
    notifyListeners();
  }

  /// Leaves without reading anything, as when every dive is in the log already.
  void cancelPicks() {
    if (_choice case final c? when !c.isCompleted) c.complete(null);
  }

  void readPicked() {
    final choice = _choice;
    if (choice == null || choice.isCompleted || picked.isEmpty) return;
    step = LoadStep.reading;
    progress = null;
    notifyListeners();
    choice.complete([
      for (final d in listed)
        if (picked.contains(d.id)) d.id,
    ]);
  }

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
    if (_choice case final c? when !c.isCompleted) c.complete(null);
    unawaited(_stopSearch());
    _reading?.stop();
    super.dispose();
  }
}
