import '../../../domain/entities/dive_log_entry.dart';
import '../../../l10n/app_localizations.dart';

/// "Air", "EAN32" or "Tx 18/45".
String formatGas(DiveGas gas, AppLocalizations l10n) =>
    gas.isAir ? l10n.gasAir : gas.he > 0 ? 'Tx ${gas.o2}/${gas.he}' : 'EAN${gas.o2}';
