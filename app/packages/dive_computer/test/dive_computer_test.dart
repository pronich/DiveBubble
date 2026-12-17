import 'dart:typed_data';

import 'package:dive_computer/dive_computer.dart';
import 'package:dive_computer/src/native.dart' show parseDive;
import 'package:dive_computer/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final starts = [DateTime(2026, 11, 15, 12, 10), DateTime(2026, 11, 15, 9, 30), DateTime(2026, 9, 20, 13, 14)];
  final raws = [
    buildPeregrineDive(start: starts[0], minutes: 51, maxDepth: 22.3, oxygen: 32),
    buildPeregrineDive(start: starts[1], minutes: 48, maxDepth: 41, decoStop: true),
    buildPeregrineDive(start: starts[2], minutes: 39, maxDepth: 16.2, temperature: 15),
  ];

  Future<(ReadingEnd, List<ComputerDive>)> read(
    FakeDiveComputerReader reader, {
    Map<int, String> known = const {},
    int? stopAfter,
  }) async {
    final dives = <ComputerDive>[];
    late final Reading reading;
    reading = reader.read(
      FakeDiveComputerReader.computer,
      newestKnown: known,
      onInfo: (info) => expect(info, (model: 9, firmware: 86, serial: FakePeregrine.serial)),
      onDive: (dive) {
        dives.add(dive);
        if (dives.length == stopAfter) reading.stop();
      },
    );
    return (await reading.end, dives);
  }

  test('reads every dive, newest first', () async {
    final (end, dives) = await read(FakeDiveComputerReader(raws));
    expect(end, ReadingEnd.complete);
    expect(dives.map((d) => d.start), starts);
    final first = dives.first;
    expect((first.seconds, first.maxDepth, first.minTemperature), (51 * 60, 22.3, 24));
    expect(first.gases, [(o2: 32, he: 0)]);
    expect((first.samples.first.seconds, first.samples.last.seconds), (10, first.seconds));
    expect(first.samples.first.ndl, isNull);
    expect(first.samples[1].ndl, greaterThan(0));
    expect(dives[1].samples.any((s) => s.stop == 3 && s.ndl == null), isTrue);
    expect(dives[1].gases, [(o2: 21, he: 0)]);
  });

  test('stops at the newest dive already loaded from this very computer', () async {
    final (_, all) = await read(FakeDiveComputerReader(raws));
    final (end, dives) = await read(FakeDiveComputerReader(raws), known: {FakePeregrine.serial: all[1].id});
    expect((end, dives.single.id), (ReadingEnd.complete, all[0].id));
    final (_, none) = await read(FakeDiveComputerReader(raws), known: {FakePeregrine.serial: all[0].id});
    expect(none, isEmpty);
    final (_, other) = await read(FakeDiveComputerReader(raws), known: {1: all[0].id});
    expect(other, hasLength(3));
  });

  test('a lost connection keeps what was read', () async {
    final (end, dives) = await read(FakeDiveComputerReader(raws, dropAfterPackets: 195));
    expect(end, ReadingEnd.interrupted);
    expect(dives.length, inInclusiveRange(1, 2));
  });

  test('can be stopped halfway', () async {
    final (end, dives) = await read(FakeDiveComputerReader(raws), stopAfter: 1);
    expect(end, ReadingEnd.stopped);
    expect(dives.length, lessThan(3));
  });

  test('broken data is an error, not a crash', () {
    expect(() => parseDive('x', 9, Uint8List(64)), throwsFormatException);
    expect(() => parseDive('x', 9, raws.first.sublist(0, 200)), throwsFormatException);
  });
}
