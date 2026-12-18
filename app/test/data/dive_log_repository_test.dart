import 'dart:convert';
import 'dart:io';

import 'package:divebubble/data/repositories/dive_log_repository.dart';
import 'package:divebubble/data/services/dive_log_api_service.dart';
import 'package:divebubble/data/services/local_store.dart';
import 'package:divebubble/domain/entities/dive_buddies.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// A tiny server: remembers dives by id and can be made to fail.
class FakeServer {
  final dives = <String, Map<String, dynamic>>{};
  final log = <String>[];
  bool online = true;
  bool loseReplies = false;
  int? refuseWith;
  Future<void> Function()? beforeReply;

  Future<http.Response> handle(http.Request r) async {
    if (!online) throw const SocketException('no connection');
    final path = r.url.pathSegments;
    log.add('${r.method} ${path.length > 2 ? path.last : 'dive'}');
    if (refuseWith != null && r.method != 'GET') return http.Response('{"error":"dive_time_taken"}', refuseWith!);
    http.Response reply;
    if (r.method == 'GET') {
      reply = http.Response(jsonEncode(dives.values.toList()), 200);
    } else if (r.method == 'POST' && path.length == 1) {
      final body = jsonDecode(r.body) as Map<String, dynamic>;
      dives[body['id'] as String] = body;
      reply = http.Response(jsonEncode(body), 201);
    } else {
      final id = path[1];
      if (!dives.containsKey(id)) return http.Response('{"error":"dive_log_entry_not_found"}', 404);
      if (r.method == 'DELETE' && path.length == 2) {
        dives.remove(id);
        reply = http.Response('', 204);
      } else {
        if (r.method == 'PUT') dives[id] = {...jsonDecode(r.body) as Map<String, dynamic>};
        if (r.method == 'DELETE') dives[id]!.remove('photoUrl');
        if (r.method == 'POST') dives[id]!['photoUrl'] = 'http://server/photo.jpg';
        reply = http.Response(jsonEncode(dives[id]), 200);
      }
    }
    await beforeReply?.call();
    if (loseReplies) throw const SocketException('lost');
    return reply;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeServer server;
  late Directory dir;
  String? user;

  DiveLogRepository repository() => DiveLogRepository(
    service: DiveLogApiService(
      baseUrl: 'http://server',
      getAccessToken: () async => 'token',
      client: MockClient(server.handle),
    ),
    store: LocalStore(root: () async => dir),
    currentUserId: () async => user,
    cachePhoto: (_, _) async {},
  );

  DiveDraft draft(int day, {String? site}) => DiveDraft(divedAt: DateTime.utc(2026, 12, day, 9), siteName: site);

  setUp(() async {
    server = FakeServer();
    user = 'anna';
    dir = await Directory.systemTemp.createTemp('dive_log_test');
  });
  tearDown(() => dir.delete(recursive: true));

  test('a dive recorded offline survives a restart and is sent once there is a connection', () async {
    server.online = false;
    final before = repository();
    await before.open();
    await before.create(draft(1, site: 'Shark Reef'));
    await before.sync();
    expect(before.entries.single.isPending, isTrue);
    before.dispose();

    final after = repository();
    await after.open();
    expect(after.entries.single.siteName, 'Shark Reef');
    expect(after.entries.single.isPending, isTrue);

    server.online = true;
    await after.refresh();
    expect(server.dives, hasLength(1));
    expect(after.entries.single.isPending, isFalse);
    after.dispose();
  });

  test('a lost reply does not create the dive twice', () async {
    final repo = repository();
    await repo.open();
    server.loseReplies = true;
    await repo.create(draft(1));
    await repo.sync();
    expect(repo.entries.single.isPending, isTrue);
    server.loseReplies = false;
    await repo.refresh();
    expect(server.dives, hasLength(1));
    expect(repo.entries, hasLength(1));
    expect(repo.entries.single.isPending, isFalse);
    repo.dispose();
  });

  test('an edit made while the dive is being sent is sent too', () async {
    final repo = repository();
    await repo.open();
    server.beforeReply = () async {
      server.beforeReply = null;
      await repo.update(repo.entries.single.id, draft(1, site: 'New name'));
    };
    await repo.create(draft(1, site: 'Old name'));
    await repo.refresh();
    expect(repo.entries.single.siteName, 'New name');
    expect(server.dives.values.single['siteName'], 'New name');
    expect(repo.entries.single.isPending, isFalse);
    repo.dispose();
  });

  test('a dive deleted offline stays deleted after the next refresh', () async {
    final repo = repository();
    await repo.open();
    await repo.create(draft(1));
    await repo.refresh();
    server.online = false;
    await repo.delete(repo.entries.single.id);
    expect(repo.entries, isEmpty);
    await repo.sync();
    server.online = true;
    await repo.refresh();
    expect(server.dives, isEmpty);
    expect(repo.entries, isEmpty);
    repo.dispose();
  });

  test('a refused dive keeps its reason and does not hold up the others', () async {
    final repo = repository();
    await repo.open();
    server.refuseWith = 409;
    await repo.create(draft(1));
    await repo.sync();
    expect(repo.entries.single.syncError, contains('already have a dive'));
    server.refuseWith = null;
    await repo.create(draft(2));
    await repo.sync();
    expect(server.dives, hasLength(1));
    expect(repo.entries.map((e) => e.isPending), [false, true]);
    repo.dispose();
  });

  test('the same start time is refused on the phone, before anything is saved', () async {
    server.online = false;
    final repo = repository();
    await repo.open();
    await repo.create(draft(1));
    await expectLater(repo.create(draft(1)), throwsException);
    expect(repo.entries, hasLength(1));
    repo.dispose();
  });

  test('a photo is kept on the phone, uploaded after its dive, then cleaned up', () async {
    final photo = File('${dir.path}/picked.jpg')..writeAsBytesSync([1, 2, 3]);
    server.online = false;
    final repo = repository();
    await repo.open();
    await repo.create(draft(1), photoPath: photo.path);
    photo.deleteSync(); // the picker's temporary file goes away
    final local = File(repo.entries.single.localPhotoPath!);
    expect(local.existsSync(), isTrue);
    server.online = true;
    await repo.refresh();
    expect(server.log.where((l) => l.startsWith('POST')), ['POST dive', 'POST photo']);
    expect(repo.entries.single.photoUrl, 'http://server/photo.jpg');
    expect(repo.entries.single.localPhotoPath, isNull);
    expect(local.existsSync(), isFalse);

    await repo.setPhoto(repo.entries.single.id, null);
    expect(repo.entries.single.hasPhoto, isFalse);
    await repo.refresh();
    expect(server.dives.values.single.containsKey('photoUrl'), isFalse);
    repo.dispose();
  });

  test('unsent dives wait for their own diver and never reach another account', () async {
    server.online = false;
    final repo = repository();
    await repo.open();
    await repo.create(draft(1, site: "Anna's"));
    await repo.sync();

    user = 'mark';
    server.online = true;
    await repo.sync(); // the account changed, but the repository hasn't been told yet
    expect(server.dives, isEmpty);
    await repo.open();
    expect(repo.entries, isEmpty);
    await repo.refresh();
    expect(server.dives, isEmpty);

    user = 'anna';
    await repo.open();
    expect(repo.entries.single.siteName, "Anna's");
    repo.dispose();
  });

  test('signing out with everything sent leaves nothing on the phone', () async {
    final repo = repository();
    await repo.open();
    await repo.create(draft(1));
    await repo.refresh();
    expect(File('${dir.path}/dive_log/dives-anna.json').existsSync(), isTrue);
    user = null;
    await repo.open();
    expect(repo.entries, isEmpty);
    expect(File('${dir.path}/dive_log/dives-anna.json').existsSync(), isFalse);
    repo.dispose();
  });

  test('a guest keeps dives on the phone and sends nothing', () async {
    user = null;
    final repo = repository();
    await repo.open();
    expect(repo.isGuest, isTrue);
    await repo.create(draft(1, site: 'Shark Reef'));
    await repo.sync();
    expect(server.log, isEmpty);
    repo.dispose();

    final after = repository();
    await after.open();
    expect(after.entries.single.siteName, 'Shark Reef');
    await after.delete(after.entries.single.id);
    expect(after.entries, isEmpty);
    expect(server.log, isEmpty);
    after.dispose();
  });

  test("signing in moves a guest's dives into the account, except ones it already has", () async {
    server.dives['old'] = DiveLogEntry.manual(id: 'old', draft: draft(1, site: 'Already there')).toJson();
    user = null;
    final repo = repository();
    await repo.open();
    await repo.create(draft(1, site: 'Same start time'));
    await repo.create(draft(2, site: 'New one'));

    user = 'anna';
    await repo.open();
    await repo.refresh();
    expect(server.dives.values.map((d) => d['siteName']), unorderedEquals(['Already there', 'New one']));
    expect(repo.entries, hasLength(2));
    expect(repo.entries.every((e) => !e.isPending), isTrue);
    expect(File('${dir.path}/dive_log/dives-guest.json').existsSync(), isFalse);

    user = null;
    await repo.open();
    expect(repo.entries, isEmpty);
    repo.dispose();
  });

  SharedDive markDive(DateTime at, {String group = 'group-1'}) => SharedDive(
    id: 'mark-entry',
    groupId: group,
    userId: 'mark',
    name: 'Mark Holm',
    divedAt: at,
    siteName: 'Abu Nuhas',
    maxDepthM: 26.4,
    durationMinutes: 46,
  );

  test('a QR shown offline gets its group on the phone, and the group reaches the server later', () async {
    server.online = false;
    final repo = repository();
    await repo.open();
    await repo.create(draft(1));
    final id = repo.entries.single.id;
    final group = await repo.shareGroup(id);
    expect(await repo.shareGroup(id), group, reason: 'the same code every time');
    server.online = true;
    await repo.refresh();
    expect(server.dives[id]!['groupId'], group);
    repo.dispose();
  });

  test("a buddy's dive is taken as the diver's own, or linked to the one they already have", () async {
    final repo = repository();
    await repo.open();
    await repo.create(draft(1));
    final mine = repo.entries.single;

    final near = markDive(mine.divedAt.add(const Duration(minutes: 3)));
    expect(repo.entryMatching(near)?.id, mine.id);
    await repo.linkToSharedDive(mine.id, near);
    await repo.sync();
    expect(server.dives[mine.id]!['groupId'], 'group-1');
    expect(server.dives[mine.id]!['sharedByUserId'], isNull, reason: "it stays the diver's own dive");

    final other = markDive(DateTime.utc(2026, 12, 5, 9), group: 'group-2');
    expect(repo.entryMatching(other), isNull);
    final id = await repo.takeSharedDive(other);
    await repo.sync();
    expect(server.dives[id], containsPair('sharedByUserId', 'mark'));
    expect(server.dives[id], containsPair('siteName', 'Abu Nuhas'));

    await repo.leaveGroup(mine.id);
    await repo.sync();
    expect(server.dives[mine.id]!.containsKey('groupId') && server.dives[mine.id]!['groupId'] == null, isTrue);
    repo.dispose();
  });
}
