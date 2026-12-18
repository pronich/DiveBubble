import 'entities/dive_log_entry.dart';

typedef DiveSite = ({String name, String? country});

/// Sites from the diver's own log, latest first; [query] narrows them while typing.
List<DiveSite> suggestSites(List<DiveLogEntry> newestFirst, String query, {int limit = 3}) {
  final typed = query.trim().toLowerCase();
  final seen = <String>{};
  final sites = <DiveSite>[];
  for (final e in newestFirst) {
    final name = e.siteName?.trim() ?? '';
    if (name.isEmpty || !name.toLowerCase().contains(typed) || !seen.add(name.toLowerCase())) continue;
    sites.add((name: name, country: e.country));
    if (sites.length == limit) break;
  }
  return sites;
}

typedef KnownBuddy = ({String name, int dives});

/// Everyone from earlier dives, split so that the likely ones are on top. Nobody appears twice.
typedef BuddyGroups = ({List<KnownBuddy> recent, List<KnownBuddy> frequent, List<KnownBuddy> others});

const _recentDays = 14;
const _frequentCount = 5;

/// [around] is the start of the dive being filled in: on a trip it's nearly always the same few people.
BuddyGroups groupBuddies(List<DiveLogEntry> newestFirst, DateTime around) {
  final counts = <String, int>{};
  final spelling = <String, String>{};
  final recent = <String>{};
  for (final e in newestFirst) {
    final isNear = e.divedAt.difference(around).inHours.abs() <= _recentDays * 24;
    // People from the buddy list are offered from the list itself.
    for (final name in [for (final b in e.buddies) if (b.userId == null) b.name]) {
      final key = name.toLowerCase();
      counts[key] = (counts[key] ?? 0) + 1;
      spelling[key] ??= name;
      if (isNear) recent.add(key);
    }
  }
  KnownBuddy known(String key) => (name: spelling[key]!, dives: counts[key]!);
  int byName(String a, String b) => a.compareTo(b);

  final rest = counts.keys.where((k) => !recent.contains(k)).toList()
    ..sort((a, b) => counts[b] != counts[a] ? counts[b]! - counts[a]! : byName(a, b));
  // Someone met once isn't "often", however short the list is.
  final frequent = rest.take(_frequentCount).where((k) => counts[k]! > 1).toList();
  final others = rest.where((k) => !frequent.contains(k)).toList()..sort(byName);
  return (
    recent: [for (final k in recent) known(k)],
    frequent: [for (final k in frequent) known(k)],
    others: [for (final k in others) known(k)],
  );
}

/// Matches the beginning of any word in the name, so "pe" finds both "Petra" and "Anna Petersen".
List<KnownBuddy> searchBuddies(BuddyGroups groups, String query) {
  final typed = query.trim().toLowerCase();
  return [
    for (final b in [...groups.recent, ...groups.frequent, ...groups.others])
      if (' ${b.name.toLowerCase()}'.contains(' $typed')) b,
  ];
}
