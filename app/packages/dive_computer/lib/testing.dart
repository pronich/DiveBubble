/// A made-up Peregrine for tests and screenshots.
library;

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'dive_computer.dart';
import 'src/fake_peregrine.dart';
import 'src/shearwater_reader.dart';

export 'src/fake_peregrine.dart';

/// Takes every step of a real download except Bluetooth itself.
class FakeDiveComputerReader implements DiveComputerReader {
  FakeDiveComputerReader(this.dives, {this.dropAfterPackets, this.problem, this.packetDelay = Duration.zero});

  /// Raw dives, newest first.
  List<Uint8List> dives;
  int? dropAfterPackets;
  SearchProblem? problem;
  Duration packetDelay;

  static const computer = FoundComputer(deviceId: 'fake', name: 'Peregrine');

  @override
  Stream<FoundComputer> search() => problem != null
      ? Stream.error(SearchException(problem!))
      : Stream.fromFuture(Future.delayed(const Duration(milliseconds: 100), () => computer));

  @override
  Reading read(
    FoundComputer computer, {
    required Map<int, String> newestKnown,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
    ChooseDives? choose,
  }) => LinkReading(
    connect: () async =>
        (FakePeregrine(dives, dropAfterPackets: dropAfterPackets, replyDelay: packetDelay), () async {}),
    model: 9,
    newestKnown: newestKnown,
    choose: choose,
    onInfo: onInfo,
    onDive: onDive,
    onProgress: onProgress,
  );
}

/// A generated Shearwater dive starting at the wall clock [start]; [decoStop] adds a 3 m stop.
Uint8List buildPeregrineDive({
  required DateTime start,
  required int minutes,
  required double maxDepth,
  int oxygen = 21,
  int temperature = 24,
  bool decoStop = false,
}) {
  final records = BytesBuilder();
  final ticks =
      DateTime.utc(start.year, start.month, start.day, start.hour, start.minute, start.second).millisecondsSinceEpoch ~/
      1000;
  void record(int type, Map<int, List<int>> fields) {
    final block = Uint8List(32)..[0] = type;
    fields.forEach((at, bytes) => block.setAll(at, bytes));
    records.add(block);
  }

  List<int> big(int value, int size) => [for (var i = size - 1; i >= 0; i--) value >> (8 * i) & 0xFF];

  // Opening (0x10-0x17) and closing (0x20-0x27) records describe the settings.
  void settings(int base, Map<int, List<int>> first) {
    record(base, {
      4: [40, 85],
      20: [oxygen],
      ...first,
    });
    record(base + 1, {16: big(1013, 2)});
    record(base + 2, {});
    record(base + 3, {3: big(1020, 2)});
    record(base + 4, {
      1: [6],
      16: [13],
      17: big(1, 2),
    });
    // One point every ten seconds.
    record(base + 5, {23: big(10000, 2)});
    for (var i = 6; i < 8; i++) {
      record(base + i, {});
    }
  }

  settings(0x10, {12: big(ticks, 4)});
  final total = minutes * 6;
  // The computer goes on for two minutes after surfacing.
  for (var i = 1; i <= total + 12; i++) {
    final t = i / total;
    final wave = math.sin(i / 9) * 0.6 + math.sin(i / 23) * 0.8;
    final depth = switch (t) {
      > 1 => 0.0,
      < 0.1 => maxDepth * t / 0.1,
      < 0.45 => maxDepth - 1.5 + wave,
      < 0.82 => maxDepth - (maxDepth - 6) * (t - 0.45) / 0.37 + wave,
      < 0.97 => decoStop ? 3.2 : 5 + wave / 4,
      _ => 4 * (1 - t) / 0.03,
    };
    final inDeco = decoStop && t > 0.4 && t < 0.97;
    final ndl = i == 1 ? 0 : (99 - math.max(0, depth - 8) * 4 - t * depth * 1.2).clamp(decoStop ? 1 : 6, 99).round();
    record(0x01, {
      1: big((math.min(math.max(depth, 0), maxDepth) * 10).round(), 2),
      3: big(inDeco ? 3 : 0, 2),
      8: [oxygen],
      10: [inDeco ? math.max(1, ((0.97 - t) * minutes).round()) : ndl],
      12: [0x12],
      14: [temperature + (t < 0.15 || t > 0.85 ? 1 : 0)],
      // CNS in %, and GF99: none (255) while loading, rising on the way up.
      23: [(t * 6).floor()],
      25: [t < 0.45 ? 0xFF : (math.min(t, 1) * 70).round()],
    });
  }
  settings(0x20, {4: big((maxDepth * 10).round(), 2), 6: big(minutes * 60, 3), 12: big(ticks + minutes * 60, 4)});
  record(0xFF, {
    1: [0xFD],
    10: [0x86],
    13: [9],
  });
  return records.toBytes();
}
