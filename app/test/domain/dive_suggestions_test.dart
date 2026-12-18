import 'package:divebubble/domain/dive_suggestions.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';

DiveLogEntry dive(String? site, [List<String> buddies = const []]) => DiveLogEntry.manual(
  id: 'x',
  draft: DiveDraft(divedAt: DateTime.utc(2026), siteName: site, country: 'Egypt', buddies: [for (final n in buddies) DiveBuddy(name: n)]),
);

void main() {
  final log = [
    dive('Shark Reef', ['Mark']),
    dive(null, ['Anna', 'Lena']),
    dive('shark reef', ['anna']),
    dive('Jackson Reef'),
    dive('Ras Umm Sid'),
    dive('Yolanda'),
  ];

  test('sites: latest first, no repeats, narrowed by typing', () {
    expect(suggestSites(log, '').map((s) => s.name), ['Shark Reef', 'Jackson Reef', 'Ras Umm Sid']);
    expect(suggestSites(log, 'jack').map((s) => s.name), ['Jackson Reef']);
  });

  test('sites in a country: own ones first, then those other divers logged there', () {
    final elsewhere = DiveLogEntry.manual(id: 'y', draft: DiveDraft(divedAt: DateTime.utc(2026), siteName: 'Gullmarsfjorden', country: 'Sweden'));
    final sites = suggestSites([elsewhere, ...log], '', country: 'egypt', shared: ['Thistlegorm', 'shark reef'], limit: 5);
    expect(sites.map((s) => s.name), ['Shark Reef', 'Jackson Reef', 'Ras Umm Sid', 'Yolanda', 'Thistlegorm']);
    expect(suggestSites([elsewhere], '', country: 'Egypt', shared: ['Thistlegorm']).single.country, 'Egypt');
  });

  test('countries: own first, then shared, matched by the start of a word', () {
    expect(suggestCountries(log, '', shared: ['Sweden', 'egypt', 'South Africa']), ['Egypt', 'Sweden', 'South Africa']);
    expect(suggestCountries(log, 'af', shared: ['South Africa']), ['South Africa']);
  });

  test('buddies: recent trip first, then frequent, then the rest by name', () {
    DiveLogEntry on(int daysAgo, List<String> buddies) => DiveLogEntry.manual(
      id: 'x',
      draft: DiveDraft(divedAt: DateTime.utc(2026, 12, 17).subtract(Duration(days: daysAgo)), buddies: [for (final n in buddies) DiveBuddy(name: n)]),
    );
    final groups = groupBuddies([
      on(1, ['Lena']),
      on(100, ['Mark', 'lena']),
      on(101, ['mark', 'Zoe', 'Anna Petersen']),
    ], DateTime.utc(2026, 12, 17));
    expect(groups.recent, [(name: 'Lena', dives: 2)]);
    expect(groups.frequent, [(name: 'Mark', dives: 2)]);
    expect(groups.others.map((b) => b.name), ['Anna Petersen', 'Zoe']);
    expect(searchBuddies(groups, 'pe').map((b) => b.name), ['Anna Petersen']);
    expect(searchBuddies(groups, 'na'), isEmpty);
  });
}
