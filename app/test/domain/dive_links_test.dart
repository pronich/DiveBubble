import 'package:divebubble/domain/dive_links.dart';
import 'package:divebubble/domain/entities/dive_buddies.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const entry = '0b3d9100-0000-4000-8000-000000000001';
  final dive = SharedDive(
    id: entry,
    groupId: '0b3d9100-0000-4000-8000-0000000000aa',
    userId: '0b3d9100-0000-4000-8000-0000000000bb',
    name: 'Anna Larsen',
    divedAt: DateTime.utc(2026, 11, 14, 7, 40),
    utcOffsetMinutes: 120,
    siteName: 'SS Thistlegorm',
    country: 'Egypt',
    maxDepthM: 32.4,
    durationMinutes: 52,
  );

  test('a dive QR carries the dive, so it opens with no connection', () {
    final link = diveLink(dive);
    expect(link, startsWith('https://divebubble.io/d/$entry#'));
    final code = DiveBubbleCode.parse(link) as DiveCode;
    final read = code.dive!;
    expect(read.groupId, dive.groupId);
    expect(read.userId, dive.userId);
    expect(read.name, 'Anna', reason: 'no surname in a link');
    expect(read.divedAt, dive.divedAt);
    expect(read.localTime.hour, 9);
    expect((read.siteName, read.country, read.maxDepthM, read.durationMinutes), ('SS Thistlegorm', 'Egypt', 32.4, 52));
  });

  test('a link without its data still names the dive, and others are not ours', () {
    final bare = DiveBubbleCode.parse('https://divebubble.io/d/$entry') as DiveCode;
    expect((bare.entryId, bare.dive), (entry, null));
    final profile = DiveBubbleCode.parse(profileLink(dive.userId, 'Anna Larsen')) as ProfileCode;
    expect((profile.userId, profile.name), (dive.userId, 'Anna'));
    expect(DiveBubbleCode.parse('https://example.com/d/$entry'), isNull);
    expect(DiveBubbleCode.parse('https://divebubble.io/join/ABC123'), isNull);
    expect(DiveBubbleCode.parse('hello'), isNull);
  });
}
