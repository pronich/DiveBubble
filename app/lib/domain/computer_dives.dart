import 'package:dive_computer/dive_computer.dart';

import 'entities/dive_log_entry.dart';

/// A dive on the computer that the log doesn't have, or has without a chart.
class NewComputerDive {
  const NewComputerDive({required this.dive, required this.computerDiveId, this.existingId});

  final ComputerDive dive;
  final String computerDiveId;

  /// The entry typed in by hand that this dive completes; null for a new dive.
  final String? existingId;
}

String _prefix(int serial) => 'shearwater:$serial:';

// The same dive loaded from a file can differ by seconds or a rounded minute.
const _sameDive = Duration(minutes: 3);

// People round the time they type in from memory; the next dive rarely starts this soon.
const _typedIn = Duration(minutes: 60);

/// Leaves out dives the log already has and pairs the others with entries typed in by hand.
List<NewComputerDive> newComputerDives(List<ComputerDive> dives, int serial, List<DiveLogEntry> log) {
  final ids = {for (final e in log) ?e.computerDiveId};
  final charts = [for (final e in log) if (e.profileSamples.isNotEmpty) e];
  final fresh = [
    for (final d in dives)
      if (!ids.contains('${_prefix(serial)}${d.id}') && !charts.any((e) => _apart(d, e) <= _sameDive)) d,
  ];

  // Closest pairs first, so two dives can't both claim the entry between them.
  final pairs = [
    for (final d in fresh)
      for (final e in log)
        if (e.profileSamples.isEmpty && _apart(d, e) <= _typedIn) (dive: d, entry: e, apart: _apart(d, e)),
  ]..sort((a, b) => a.apart.compareTo(b.apart));
  final entryFor = <ComputerDive, String>{};
  for (final p in pairs) {
    if (!entryFor.containsKey(p.dive) && !entryFor.containsValue(p.entry.id)) entryFor[p.dive] = p.entry.id;
  }
  return [
    for (final d in fresh)
      NewComputerDive(dive: d, computerDiveId: '${_prefix(serial)}${d.id}', existingId: entryFor[d]),
  ];
}

/// Compares wall clocks, since the computer knows no time zone.
Duration _apart(ComputerDive dive, DiveLogEntry entry) {
  DateTime plain(DateTime t) => DateTime.utc(t.year, t.month, t.day, t.hour, t.minute, t.second);
  return plain(dive.start).difference(plain(entry.localTime)).abs();
}

/// The newest logged dive of every computer, by serial number: on a new phone this is all there is to go by.
Map<int, String> newestLoaded(List<DiveLogEntry> newestFirst) {
  final newest = <int, String>{};
  for (final e in newestFirst) {
    final parts = e.computerDiveId?.split(':') ?? const [];
    final serial = parts.length == 3 ? int.tryParse(parts[1]) : null;
    if (serial != null) newest.putIfAbsent(serial, () => parts[2]);
  }
  return newest;
}
