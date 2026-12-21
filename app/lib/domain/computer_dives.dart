import 'dart:math';

import 'package:dive_computer/dive_computer.dart';

import 'entities/dive_log_entry.dart';

/// A dive on the computer that the log doesn't have, or has without a chart.
class NewComputerDive {
  const NewComputerDive({required this.dive, required this.computerDiveId, this.existingId, this.refresh = false});

  final ComputerDive dive;
  final String computerDiveId;

  /// The entry typed in by hand that this dive completes; null for a new dive.
  final String? existingId;

  /// The entry [existingId] already has this chart, read before the app kept everything it keeps now.
  final bool refresh;
}

String _prefix(int serial) => 'shearwater:$serial:';

// The same dive loaded from a file can differ by seconds or a rounded minute.
const _sameDive = Duration(minutes: 3);

// Two computers on one dive can disagree on the time by this much; length and depth must match then.
const _otherComputer = Duration(minutes: 20);

// People round the time they type in from memory; the next dive rarely starts this soon.
const _typedIn = Duration(minutes: 60);

/// Leaves out dives the log already has and pairs the others with entries typed in by hand.
List<NewComputerDive> newComputerDives(List<ComputerDive> dives, int serial, List<DiveLogEntry> log) {
  final ids = {for (final e in log) ?e.computerDiveId};
  final outdated = {
    for (final e in log)
      if (e.computerDiveId != null && e.hasOutdatedChart) e.computerDiveId!: e.id,
  };
  final charts = [
    for (final e in log)
      if (e.profileSamples.isNotEmpty) e,
  ];
  final fresh = [
    for (final d in dives)
      if (!ids.contains('${_prefix(serial)}${d.id}') && !charts.any((e) => isSameDive(d, e))) d,
  ];

  // Closest pairs first, so two dives can't both claim the entry between them.
  final pairs = [
    for (final d in fresh)
      for (final e in log)
        if (e.profileSamples.isEmpty && _apart(d.start, e) <= _typedIn) (dive: d, entry: e, apart: _apart(d.start, e)),
  ]..sort((a, b) => a.apart.compareTo(b.apart));
  final entryFor = <ComputerDive, String>{};
  for (final p in pairs) {
    if (!entryFor.containsKey(p.dive) && !entryFor.containsValue(p.entry.id)) entryFor[p.dive] = p.entry.id;
  }
  return [
    for (final d in fresh)
      NewComputerDive(dive: d, computerDiveId: '${_prefix(serial)}${d.id}', existingId: entryFor[d]),
    for (final d in dives)
      if (outdated['${_prefix(serial)}${d.id}'] case final id?)
        NewComputerDive(dive: d, computerDiveId: '${_prefix(serial)}${d.id}', existingId: id, refresh: true),
  ];
}

/// A dive the log already has with a chart, from this or another computer; mirrors the server's SameDive.
bool isSameDive(ComputerDive dive, DiveLogEntry entry) => _same(dive.start, dive.seconds, dive.maxDepth, entry);

/// A dive this computer loaded before 2.1, whose chart can be read again for the values kept since.
bool hasOutdatedChart(ListedDive dive, int serial, List<DiveLogEntry> log) =>
    log.any((e) => e.computerDiveId == '${_prefix(serial)}${dive.id}' && e.hasOutdatedChart);

/// A dive in the computer's list that the log already has, so it isn't offered for loading.
bool isListedInLog(ListedDive dive, int serial, List<DiveLogEntry> log) => log.any(
  (e) =>
      e.computerDiveId == '${_prefix(serial)}${dive.id}' ||
      (e.profileSamples.isNotEmpty && _same(dive.start, dive.seconds, null, e)),
);

bool _same(DateTime start, int? seconds, double? depth, DiveLogEntry entry) {
  final gap = _apart(start, entry);
  if (gap <= _sameDive) return true;
  final minutes = entry.durationMinutes;
  if (gap > _otherComputer || minutes == null || seconds == null) return false;
  if (gap >= Duration(seconds: min(seconds, minutes * 60))) return false;
  bool near(double a, double b, double absolute, double share) => (a - b).abs() <= max(absolute, share * max(a, b));
  if (!near(seconds / 60, minutes.toDouble(), 5, 0.15)) return false;
  final logged = entry.maxDepthM;
  return depth == null || logged == null || near(depth, logged, 2, 0.10);
}

/// Compares wall clocks, since the computer knows no time zone.
Duration _apart(DateTime start, DiveLogEntry entry) {
  DateTime plain(DateTime t) => DateTime.utc(t.year, t.month, t.day, t.hour, t.minute, t.second);
  return plain(start).difference(plain(entry.localTime)).abs();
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
