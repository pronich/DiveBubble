import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';
import '../../profile/views/dive_log_detail_page.dart';

/// A buddy's dive from their QR, link or suggestion: add it to the log, or link it to the diver's own entry.
class SharedDivePage extends StatefulWidget {
  const SharedDivePage({super.key, required this.viewModel, required this.dive, this.proposalId});

  final ProfileViewModel viewModel;
  final SharedDive dive;

  /// Set when a buddy suggested the dive; "not now" then declines it.
  final String? proposalId;

  @override
  State<SharedDivePage> createState() => _SharedDivePageState();
}

class _SharedDivePageState extends State<SharedDivePage> {
  late DiveLogEntry? _match = widget.viewModel.entryMatching(widget.dive);
  bool _busy = false;

  SharedDive get dive => widget.dive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final match = _match;
    final name = dive.name.isEmpty ? '?' : dive.name;
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final privacy = Text(
      l10n.sharedDivePrivacy,
      style: secondary?.copyWith(fontSize: 14, height: 1.5),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.diveFromBuddyTitle)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                Row(
                  children: [
                    BuddyAvatar(name: name, radius: 26),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        match == null ? l10n.sharesDiveWithYou(name) : l10n.looksLikeSameDive,
                        style: theme.textTheme.titleMedium?.copyWith(fontSize: 17, height: 1.35),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _card(context, l10n, match),
                const SizedBox(height: 18),
                if (match == null)
                  Text(l10n.sharedDiveEditHint, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5))
                else
                  Text(l10n.linkDivesBody(name), style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
                const SizedBox(height: 14),
                privacy,
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _busy ? null : () => match == null ? _add(context) : _link(context, match),
                    child: Text(match == null ? l10n.addToMyLogAction : l10n.linkDivesAction),
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(
                    onPressed: _busy
                        ? null
                        : match != null
                        ? () => setState(() => _match = null)
                        : () => _notNow(context),
                    child: Text(
                      match != null
                          ? l10n.differentDiveAction
                          : widget.proposalId != null
                          ? l10n.declineAction
                          : l10n.notNow,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, AppLocalizations l10n, DiveLogEntry? match) {
    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final title = dive.siteName ?? dive.country ?? formatDiveDate(dive.localTime, l10n.localeName);
    final time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(dive.localTime),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    String depth(double? m) => m == null ? '–' : l10n.metersShort(formatDecimal(m, l10n.localeName));
    String minutes(int? m) => m == null ? '–' : l10n.minutesShort(m);
    String clock(DateTime t) => MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(t),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (match == null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                l10n.willBecomeDiveNumber(widget.viewModel.numberForNewDive(dive.divedAt)),
                style: secondary?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          Text(title, style: theme.textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            [
              if (dive.siteName != null && dive.country != null) dive.country!,
              formatDiveDate(dive.localTime, l10n.localeName) + (match == null ? ', $time' : ''),
            ].join(' · '),
            style: secondary,
          ),
          const SizedBox(height: 16),
          if (match == null)
            Row(
              children: [
                if (dive.maxDepthM != null) Expanded(child: DiveMetric(depth(dive.maxDepthM), l10n.maxDepthLabel)),
                if (dive.durationMinutes != null)
                  Expanded(child: DiveMetric(minutes(dive.durationMinutes), l10n.diveTimeLabel)),
              ],
            )
          else
            Table(
              columnWidths: const {0: FlexColumnWidth(1.2), 1: FlexColumnWidth(), 2: FlexColumnWidth()},
              children: [
                _row(context, '', l10n.compareYours, l10n.compareTheirs(dive.name), header: true),
                _row(context, l10n.compareStart, clock(match.localTime), clock(dive.localTime)),
                _row(context, l10n.compareDepth, depth(match.maxDepthM), depth(dive.maxDepthM)),
                _row(context, l10n.compareTime, minutes(match.durationMinutes), minutes(dive.durationMinutes)),
              ],
            ),
        ],
      ),
    );
  }

  TableRow _row(BuildContext context, String label, String mine, String theirs, {bool header = false}) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final value = header ? muted?.copyWith(fontSize: 13) : theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600);
    Widget cell(String text, TextStyle? style) => Padding(
      padding: EdgeInsets.symmetric(vertical: header ? 0 : 13).copyWith(bottom: header ? 10 : 13),
      child: Text(text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    return TableRow(
      decoration: header
          ? null
          : BoxDecoration(border: Border(top: BorderSide(color: theme.colorScheme.outlineVariant))),
      children: [cell(label, muted), cell(mine, value), cell(theirs, value)],
    );
  }

  Future<void> _add(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final id = await widget.viewModel.takeSharedDive(dive, proposalId: widget.proposalId);
      messenger.showSnackBar(SnackBar(content: Text(l10n.diveAddedFromBuddy)));
      navigator.pushReplacement(
        MaterialPageRoute(builder: (_) => DiveLogDetailPage(viewModel: widget.viewModel, entryId: id)),
      );
    } catch (e) {
      setState(() => _busy = false);
      messenger.showSnackBar(SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))));
    }
  }

  Future<void> _link(BuildContext context, DiveLogEntry match) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    setState(() => _busy = true);
    await widget.viewModel.linkToSharedDive(match.id, dive, proposalId: widget.proposalId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.divesLinked)));
    navigator.pushReplacement(
      MaterialPageRoute(builder: (_) => DiveLogDetailPage(viewModel: widget.viewModel, entryId: match.id)),
    );
  }

  Future<void> _notNow(BuildContext context) async {
    final navigator = Navigator.of(context);
    final id = widget.proposalId;
    if (id != null) {
      try {
        await widget.viewModel.buddies?.declineProposal(id);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
        }
        return;
      }
    }
    navigator.pop();
  }
}
