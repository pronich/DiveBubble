import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';

/// One dive in the home's recent list and in the full list.
class DiveLogRow extends StatelessWidget {
  const DiveLogRow({
    super.key,
    required this.entry,
    required this.diveNumber,
    required this.onTap,
    this.onLongPress,
    this.selected,
  });

  final DiveLogEntry entry;
  final int diveNumber;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  /// Null outside multi-select, where the number tile shows instead of a checkbox.
  final bool? selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final secondary = theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, fontSize: 13);
    final details = [
      if (entry.durationMinutes != null) l10n.minutesShort(entry.durationMinutes!),
      if (entry.minTemperatureC != null) '${entry.minTemperatureC!.round()}°C',
    ].join(' · ');

    return Material(
      color: selected == true ? scheme.primaryContainer : scheme.surface,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: scheme.outlineVariant))),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 60,
                child: selected == null
                    ? _NumberTile(number: diveNumber)
                    : Center(child: Checkbox(value: selected, onChanged: (_) => onTap())),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatDiveDate(entry.localTime, l10n.localeName),
                      style: theme.textTheme.titleSmall?.copyWith(fontSize: 15),
                    ),
                    if (entry.locationText != null) ...[
                      const SizedBox(height: 2),
                      Text(entry.locationText!, maxLines: 1, overflow: TextOverflow.ellipsis, style: secondary),
                    ],
                    if (details.isNotEmpty) ...[const SizedBox(height: 2), Text(details, style: secondary)],
                  ],
                ),
              ),
              if (entry.maxDepthM != null) ...[
                const SizedBox(width: 12),
                Text(
                  l10n.depthExactMeters(entry.maxDepthM!.round()),
                  style: theme.textTheme.titleMedium?.copyWith(fontSize: 17),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NumberTile extends StatelessWidget {
  const _NumberTile({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '$number',
          style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer, fontSize: 15),
        ),
      ),
    );
  }
}
