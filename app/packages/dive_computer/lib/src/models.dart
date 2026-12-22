import 'dart:typed_data';

/// A computer found nearby. [deviceId] is this phone's own name for it and means nothing on another phone.
class FoundComputer {
  const FoundComputer({required this.deviceId, required this.name});

  final String deviceId;
  final String name;
}

/// What the computer says about itself once connected.
typedef ComputerInfo = ({int model, int firmware, int serial});

typedef ComputerGas = ({int o2, int he});

class ComputerSample {
  const ComputerSample({
    required this.seconds,
    required this.depth,
    this.temperature,
    this.ndl,
    this.stop,
    this.cns,
    this.gf99,
  });

  final int seconds;
  final double depth;
  final double? temperature;

  /// Seconds left without deco; null while in deco.
  final int? ndl;

  /// Depth of the next mandatory stop in metres.
  final double? stop;

  /// Oxygen toxicity in %, when the computer writes it.
  final int? cns;

  /// Shearwater's GF99 in %; null while tissues are still loading.
  final int? gf99;
}

class ComputerDive {
  const ComputerDive({
    required this.id,
    required this.start,
    required this.seconds,
    required this.maxDepth,
    required this.gases,
    required this.samples,
    this.original,
  });

  /// The computer's own mark for this dive, unique on that computer.
  final String id;

  /// The computer's wall clock; it doesn't know its time zone.
  final DateTime start;
  final int seconds;

  /// The computer's own maximum; it can lie between two samples.
  final double maxDepth;

  /// In order of use, whole percent.
  final List<ComputerGas> gases;

  /// Only the dive itself, without the minutes recorded back on the surface.
  final List<ComputerSample> samples;

  /// The bytes it was parsed from, so it can be parsed again when the app learns more.
  final ComputerOriginal? original;

  double? get averageDepth => samples.isEmpty ? null : samples.fold(0.0, (sum, s) => sum + s.depth) / samples.length;

  double? get minTemperature {
    final values = samples.map((s) => s.temperature).nonNulls;
    return values.isEmpty ? null : values.reduce((a, b) => a < b ? a : b);
  }
}

/// A dive exactly as the computer gave it.
class ComputerOriginal {
  const ComputerOriginal({required this.format, required this.model, required this.bytes});

  /// Which parser reads it, such as "shearwater".
  final String format;

  /// The model number the parser needs.
  final int model;
  final Uint8List bytes;
}

/// A dive in the computer's list, before it is read.
class ListedDive {
  const ListedDive({required this.id, required this.start, this.seconds});

  /// The same id the dive gets once read.
  final String id;

  /// The computer's wall clock.
  final DateTime start;

  /// Null when the computer's list doesn't say.
  final int? seconds;
}

/// Given the computer's list, newest first, returns the ids to read, or null to stop.
typedef ChooseDives = Future<List<String>?> Function(List<ListedDive> dives);

enum SearchProblem { bluetoothOff, notAllowed, notSupported }

class SearchException implements Exception {
  const SearchException(this.problem);

  final SearchProblem problem;

  @override
  String toString() => 'SearchException: ${problem.name}';
}

enum ReadingEnd {
  /// Every dive up to the newest known one was read.
  complete,
  stopped,
  couldNotConnect,
  interrupted,
}

/// A download in progress.
abstract interface class Reading {
  /// Never fails: problems are one of the ends.
  Future<ReadingEnd> get end;

  void stop();
}

abstract interface class DiveComputerReader {
  /// Computers as they are found; cancel the subscription to stop. Fails with [SearchException].
  Stream<FoundComputer> search();

  /// Reads dives newest first. [newestKnown] maps a computer's serial number to the dive to stop at.
  Reading read(
    FoundComputer computer, {
    required Map<int, String> newestKnown,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
    ChooseDives? choose,
  });
}
