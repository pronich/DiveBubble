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
  // Dive id and bytes of every original sent.
  late List<(String, int)> originals;
  // Answers as the server did for dives an app before 2.1 had sent.
  var beforeChartVersions = false;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('load_dives_test');
    store = LocalStore(root: () async => dir);
    sent = [];
    originals = [];
    beforeChartVersions = false;
    log = DiveLogRepository(
      service: DiveLogApiService(
        baseUrl: 'http://server',
        getAccessToken: () async => 'token',
        client: MockClient((r) async {
          if (r.url.path.endsWith('/original')) {
            expect(r.url.queryParameters['format'], 'shearwater');
            expect(int.tryParse(r.url.queryParameters['model'] ?? ''), isNotNull);
            originals.add((r.url.pathSegments[1], r.bodyBytes.length));
            return http.Response('', 204);
          }
          final body = jsonDecode(r.body) as Map<String, dynamic>;
          sent.add(body);
          if (beforeChartVersions) {
            body.remove('chartVersion');
            for (final p in body['profileSamples'] as List? ?? const []) {
              (p as Map).removeWhere((k, _) => k == 'cnsPercent' || k == 'gf99');
            }
          }
          return http.Response(jsonEncode(body), r.method == 'POST' ? 201 : 200);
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
  // A save that is still running can recreate a file while the folder goes.
  tearDown(() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    if (dir.existsSync()) await dir.delete(recursive: true).catchError((_) => dir);
  });

  /// Reads with the dives the screen ticks, after [pick] changes them; with nothing ticked, leaves the list.
  Future<LoadDivesViewModel> load({
    void Function(LoadDivesViewModel)? pick,
    void Function(LoadDivesViewModel)? onChange,
  }) async {
    final load = LoadDivesViewModel(
      profile: profile,
      computers: DiveComputerRepository(store: store, diveLog: log, reader: reader),
    );
    addTearDown(load.dispose);
    var answered = false;
    load.addListener(() {
      if (load.step == LoadStep.choose && !answered) {
        answered = true;
        pick?.call(load);
        load.picked.isEmpty ? load.cancelPicks() : load.readPicked();
      }
      onChange?.call(load);
    });
    await load.read(FakeDiveComputerReader.computer);
    return load;
  }

  test('saves the ticked dives straight after reading, completes the typed one, and offers nothing twice', () async {
    await log.create(
      DiveDraft(divedAt: DateTime(2026, 9, 20, 13), maxDepthM: 15, siteName: 'Lillebælt', notes: 'crabs', buddies: [DiveBuddy(name: 'Mark')]),
    );
    final typed = log.entries.single.id;

    final first = await load();
    expect(first.listed, hasLength(3));
    expect(first.step, LoadStep.saved);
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
    expect({for (final (id, _) in originals) id}, {for (final e in log.entries) e.id});
    expect(originals.every((o) => o.$2 > 0), isTrue);
    expect(Directory('${dir.path}/dive_log/originals').listSync(), isEmpty);

    final again = await load();
    expect((again.inLog.length, again.picked.length, again.readCount), (3, 0, 0));
  });

  test('a chart loaded before 2.1 is ticked to read again, and only once', () async {
    beforeChartVersions = true;
    await load();
    await log.sync();
    beforeChartVersions = false;
    expect(log.entries.every((e) => e.hasOutdatedChart && e.profileSamples.every((p) => p.cnsPercent == null)), isTrue);

    final oldest = log.entries.last.id;
    sent.clear();
    originals.clear();
    late Set<String> ticked;
    final again = await load(pick: (l) => ticked = {...l.picked});
    expect(ticked, hasLength(3));
    expect((again.inLog.length, again.outdated.length, again.readCount, again.addedIds.length), (0, 3, 3, 0));
    final refreshed = log.entries.singleWhere((e) => e.id == oldest);
    expect((refreshed.chartVersion, refreshed.profileSamples.first.cnsPercent), (currentChartVersion, 0));
    expect(log.entries, hasLength(3));

    await log.sync();
    expect(sent.every((b) => b['chartVersion'] == 2 && (b['profileSamples'] as List).isNotEmpty), isTrue);
    expect({for (final (id, _) in originals) id}, {for (final e in log.entries) e.id});

    final last = await load();
    expect((last.inLog.length, last.outdated.length, last.picked.length), (3, 0, 0));
  });

  test('reads only the dives picked, and next time ticks only newer ones', () async {
    final first = await load(
      pick: (l) => l
        ..toggleAll()
        ..togglePick(l.listed.last.id),
    );
    expect((first.readCount, first.addedIds.length), (1, 1));
    expect(log.entries.single.localTime.month, 9);

    final next = await load();
    expect((next.inLog.length, next.picked.length), (1, 0));
  });

  test('a load broken off ticks the unread dives again', () async {
    reader.dropAfterPackets = 195;
    final broken = await load();
    expect((broken.step, broken.end), (LoadStep.review, ReadingEnd.interrupted));
    await broken.save();
    reader.dropAfterPackets = null;
    final again = await load();
    expect(again.addedIds, hasLength(3 - broken.readCount));
  });

  test('stopping halfway keeps what was read for review', () async {
    final first = await load(onChange: (l) => l.readCount == 1 && l.step == LoadStep.reading ? l.stopReading() : null);
    expect((first.step, first.end), (LoadStep.review, ReadingEnd.stopped));
    await first.save();
    expect(log.entries, hasLength(first.readCount));
  });

  test('a new phone continues from the dives in the log', () async {
    await load();
    await store.delete('computers-anna');
    final next = await load();
    expect((next.inLog.length, next.picked.length), (3, 0));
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
