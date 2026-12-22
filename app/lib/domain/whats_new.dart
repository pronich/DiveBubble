import 'entities/dive_log_entry.dart';

/// Which steps bring the new chart to dives loaded before it; null when there is nothing to update.
typedef WhatsNew = ({bool loadAgain, bool importAgain});

WhatsNew? whatsNewFor(List<DiveLogEntry> log) {
  final outdated = log.where((e) => e.hasOutdatedChart);
  final loadAgain = outdated.any(_fromBluetooth);
  final importAgain = outdated.any((e) => !_fromBluetooth(e));
  return loadAgain || importAgain ? (loadAgain: loadAgain, importAgain: importAgain) : null;
}

bool _fromBluetooth(DiveLogEntry e) => e.computerDiveId?.startsWith('shearwater:') ?? false;
