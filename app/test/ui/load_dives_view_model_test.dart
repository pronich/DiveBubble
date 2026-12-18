import 'dart:convert';
import 'dart:io';

import 'package:dive_computer/dive_computer.dart';
import 'package:dive_computer/testing.dart';
import 'package:divebubble/data/repositories/dive_computer_repository.dart';
import 'package:divebubble/data/repositories/dive_log_repository.dart';
import 'package:divebubble/data/repositories/profile_repository.dart';
import 'package:divebubble/data/services/dive_log_api_service.dart';
import 'package:divebubble/data/services/local_store.dart';
import 'package:divebubble/data/services/profile_api_service.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:divebubble/ui/features/profile/view_models/load_dives_view_model.dart';
import 'package:divebubble/ui/features/profile/view_models/profile_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final nov12 = buildPeregrineDive(start: DateTime(2026, 11, 15, 12, 10), minutes: 51, maxDepth: 22.3, oxygen: 32);
  final nov09 = buildPeregrineDive(start: DateTime(2026, 11, 15, 9, 30), minutes: 48, maxDepth: 24);
  final sept = buildPeregrineDive(start: DateTime(2026, 9, 20, 13, 14), minutes: 39, maxDepth: 16.2, temperature: 15);

  late Directory dir;
  late LocalStore store;
  late DiveLogRepository log;
  late ProfileViewModel profile;
  late FakeDiveComputerReader reader;
  late List<Map<String, dynamic>> sent;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('load_dives_test');
    store = LocalStore(root: () async => dir);
    sent = [];
    log = DiveLogRepository(
      service: DiveLogApiService(
        baseUrl: 'http://server',
        getAccessToken: () async => 'token',
        client: MockClient((r) async {
          sent.add(jsonDecode(r.body) as Map<String, dynamic>);
          return http.Response(r.body, r.method == 'POST' ? 201 : 200);
        }),
      ),
      store: store,
      currentUserId: () async => 'anna',
    );
    await log.open();
    profile = ProfileViewModel(
      repository: ProfileRepository(
        store: store,
        service: ProfileApiService(baseUrl: 'http://server', getAccessToken: () async => null),
      ),
      diveLogRepository: log,
    );
    reader = FakeDiveComputerReader([nov12, nov09, sept]);
  });
  tearDown(() => dir.delete(recursive: true));

  Future<LoadDivesViewModel> load({
    bool everything = false,
    void Function(LoadDivesViewModel)? onChange,
  }) async {
    final load = LoadDivesViewModel(
      profile: profile,
      computers: DiveComputerRepository(store: store, diveLog: log, reader: reader),
    );
    addTearDown(load.dispose);
    if (onChange != null) load.addListener(() => onChange(load));
    await load.read(FakeDiveComputerReader.computer, everything: everything);
    return load;
  }

  test('saves new dives, completes the typed one, and the next load finds nothing', () async {
    await log.create(
      DiveDraft(divedAt: DateTime(2026, 9, 20, 13), maxDepthM: 15, siteName: 'Lillebælt', notes: 'crabs', buddies: [DiveBuddy(name: 'Mark')]),
    );
    final typed = log.entries.single.id;

    final first = await load();
    expect(first.step, LoadStep.review);
    expect(first.dives.map((d) => d.existingId), [null, null, typed]);
    await first.save();
    expect(first.addedIds, hasLength(2));

    final completed = log.entries.singleWhere((e) => e.id == typed);
    expect((completed.siteName, completed.notes, completed.buddies.single.name), ('Lillebælt', 'crabs', 'Mark'));
    expect((completed.localTime.minute, completed.maxDepthM, completed.durationMinutes), (14, 16.2, 39));
    expect(completed.profileSamples, isNotEmpty);
    expect(log.entries.first.gases, [const DiveGas(o2: 32)]);

    await log.sync();
    final withChart = sent.where((b) => b['profileSamples'] != null);
    expect({for (final b in withChart) b['computerDiveId']}, hasLength(3));
    expect(log.entries.every((e) => !e.isPending), isTrue);

    final again = await load();
    expect((again.step, again.dives.length, again.readCount), (LoadStep.review, 0, 0));
    // Reading from the very beginning doesn't offer the same dives twice either.
    final everything = await load(everything: true);
    expect((everything.dives.length, everything.readCount), (0, 3));
  });

  test('a load broken off is repeated in full', () async {
    reader.dropAfterPackets = 195;
    final broken = await load();
    expect((broken.step, broken.end), (LoadStep.review, ReadingEnd.interrupted));
    await broken.save();
    reader.dropAfterPackets = null;
    final again = await load();
    expect(again.dives, hasLength(3 - broken.readCount));
  });

  test('after stopping the very first load only newer dives are offered', () async {
    reader.dives = [nov09, sept];
    final first = await load(onChange: (l) => l.readCount == 1 ? l.stopReading() : null);
    expect(first.end, ReadingEnd.stopped);
    await first.save();
    reader.dives = [nov12, nov09, sept];
    final next = await load();
    expect(next.dives.single.dive.start.hour, 12);
  });

  test('a skipped dive is not offered again by itself', () async {
    final first = await load();
    first.toggle(first.dives.first);
    await first.save();
    expect(log.entries, hasLength(2));
    expect((await load()).dives, isEmpty);
    expect((await load(everything: true)).dives, hasLength(1));
  });

  test('reading everything waits for the computer to come back in Bluetooth mode', () async {
    final first = await load();
    first.toggle(first.dives.first);
    await first.save();
    await first.readEverything();
    expect(first.step, isNot(LoadStep.reading));
    while (first.step != LoadStep.review) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(first.dives, hasLength(1));
  });

  test('a new phone continues from the dives in the log', () async {
    await (await load()).save();
    await store.delete('computers-anna');
    expect((await load()).readCount, 0);
  });

  test('tells why there is nothing to load', () async {
    final load = LoadDivesViewModel(
      profile: profile,
      computers: DiveComputerRepository(store: store, diveLog: log, reader: reader..problem = SearchProblem.bluetoothOff),
    );
    addTearDown(load.dispose);
    await load.search();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect((load.step, load.problem), (LoadStep.help, LoadProblem.bluetoothOff));
    reader
      ..problem = null
      ..dropAfterPackets = 5;
    await load.read(FakeDiveComputerReader.computer);
    expect((load.step, load.problem), (LoadStep.help, LoadProblem.connectionLost));
  });
}
