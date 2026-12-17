import 'package:divebubble/domain/dive_suggestions.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';

DiveLogEntry dive(String? site, [List<String> buddies = const []]) => DiveLogEntry.manual(
  id: 'x',
  draft: DiveDraft(divedAt: DateTime.utc(2026), siteName: site, country: 'Egypt', buddies: buddies),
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

  test('buddies: most frequent first, without those already added', () {
    expect(suggestBuddies(log, const []), ['Anna', 'Mark', 'Lena']);
    expect(suggestBuddies(log, const ['ANNA']), ['Mark', 'Lena']);
  });
}
