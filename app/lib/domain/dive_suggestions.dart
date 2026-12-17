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

/// Names from earlier dives, most frequent first, without those in [exclude].
List<String> suggestBuddies(List<DiveLogEntry> newestFirst, List<String> exclude, {int limit = 12}) {
  final skip = {for (final name in exclude) name.toLowerCase()};
  final counts = <String, int>{};
  final spelling = <String, String>{};
  for (final e in newestFirst) {
    for (final name in e.buddies) {
      final key = name.toLowerCase();
      if (skip.contains(key)) continue;
      counts[key] = (counts[key] ?? 0) + 1;
      spelling[key] ??= name;
    }
  }
  final keys = counts.keys.toList();
  // Equal counts keep the latest first, which a plain sort doesn't promise.
  final order = {for (final (i, key) in keys.indexed) key: i};
  keys.sort((a, b) => counts[b] != counts[a] ? counts[b]! - counts[a]! : order[a]! - order[b]!);
  return [for (final key in keys.take(limit)) spelling[key]!];
}
