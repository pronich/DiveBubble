import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../view_models/profile_view_model.dart';
import 'add_edit_dive_log_entry_page.dart';
import 'dive_profile_chart.dart';

/// One dive, top to bottom: where and when, up to six metrics, the chart, notes.
class DiveLogDetailPage extends StatelessWidget {
  const DiveLogDetailPage({super.key, required this.viewModel, required this.entryId});

  final ProfileViewModel viewModel;

  /// An id rather than the entry itself, so an edit shows up here straight away.
  final String entryId;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final index = viewModel.diveLog.indexWhere((e) => e.id == entryId);
        if (index < 0) return const Scaffold(); // deleted from the edit page; _edit closes this one
        final entry = viewModel.diveLog[index];
        final l10n = AppLocalizations.of(context);
        final theme = Theme.of(context);
        return Scaffold(
          appBar: AppBar(
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: l10n.editDiveTitle,
                onPressed: () => _edit(context, entry),
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            children: [
              _Header(entry: entry, number: viewModel.diveNumberAt(index)),
              const SizedBox(height: 24),
              _Metrics(entry: entry),
              if (entry.profileSamples.length >= 2) ...[
                const SizedBox(height: 24),
                DiveProfileChart(samples: entry.profileSamples, maxDepthM: entry.maxDepthM),
              ],
              if (entry.notes?.trim().isNotEmpty ?? false) ...[
                const SizedBox(height: 24),
                Text(l10n.notesLabel, style: theme.textTheme.titleSmall?.copyWith(fontSize: 15)),
                const SizedBox(height: 6),
                Text(entry.notes!.trim(), style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.5)),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _edit(BuildContext context, DiveLogEntry entry) async {
    final navigator = Navigator.of(context);
    await navigator.push(
      MaterialPageRoute(builder: (_) => AddEditDiveLogEntryPage(viewModel: viewModel, existing: entry)),
    );
    if (navigator.mounted && !viewModel.diveLog.any((e) => e.id == entryId)) navigator.pop();
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.entry, required this.number});

  final DiveLogEntry entry;
  final int number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 15);
    final numberText = l10n.diveNumberTitle(number);
    // The number is the title only when there is no place to name the dive by.
    final site = entry.siteName?.trim() ?? '';
    final country = entry.country?.trim() ?? '';
    final title = site.isNotEmpty ? site : country;
    final when = '${formatDiveDate(entry.localTime, l10n.localeName)}, '
        '${MaterialLocalizations.of(context).formatTimeOfDay(
          TimeOfDay.fromDateTime(entry.localTime),
          alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
        )}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Text(numberText, style: secondary?.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
        ],
        Text(
          title.isNotEmpty ? title : numberText,
          style: theme.textTheme.titleLarge?.copyWith(fontSize: 28, height: 1.2, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(site.isNotEmpty && country.isNotEmpty ? '$country · $when' : when, style: secondary),
      ],
    );
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({required this.entry});

  final DiveLogEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String number(double v) => formatDecimal(v, l10n.localeName);
    // Anything the diver or the computer didn't give is left out rather than shown as a dash.
    final items = [
      if (entry.maxDepthM != null) (l10n.metersShort(number(entry.maxDepthM!)), l10n.maxDepthLabel),
      if (entry.avgDepthM != null) (l10n.metersShort(number(entry.avgDepthM!)), l10n.avgDepthShort),
      if (entry.durationMinutes != null) (l10n.minutesShort(entry.durationMinutes!), l10n.diveTimeLabel),
      if (entry.minTemperatureC != null) ('${number(entry.minTemperatureC!)}°C', l10n.minTempLabel),
      (_gasText(l10n), l10n.gasLabel),
      if (entry.hasDecoData) (_decoText(l10n), l10n.decoLabel),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 12.0;
        final width = (constraints.maxWidth - gap * 2) / 3;
        return Wrap(
          spacing: gap,
          runSpacing: 16,
          children: [for (final (value, label) in items) SizedBox(width: width, child: _Metric(value, label))],
        );
      },
    );
  }

  String _gasText(AppLocalizations l10n) {
    if (entry.gases.isEmpty) return l10n.gasAir;
    return entry.gases
        .map((g) => g.isAir ? l10n.gasAir : g.he > 0 ? 'Tx ${g.o2}/${g.he}' : 'EAN${g.o2}')
        .join(', ');
  }

  String _decoText(AppLocalizations l10n) {
    final stops = entry.decoStops;
    if (stops.isEmpty) return l10n.decoNone;
    // A long deco has a stop every 3 m, so past two only the range fits.
    if (stops.length > 2) return l10n.metersShort('${stops.first}–${stops.last}');
    return stops.map((s) => l10n.metersShort('$s')).join(', ');
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            maxLines: 1,
            // Fraunces has no Cyrillic; the strut keeps values with a fallback font on the same line.
            strutStyle: const StrutStyle(fontSize: 22, height: 1.25, forceStrutHeight: true),
            style: theme.textTheme.headlineSmall?.copyWith(fontSize: 22),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
