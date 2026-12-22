import 'package:flutter/material.dart';

import '../../../../domain/dive_log_stats.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../../domain/entities/dive_buddies.dart';
import '../../../core/formatting/date_format.dart';
import '../../buddies/views/buddy_actions.dart';
import '../../buddies/views/shared_dive_page.dart';
import '../view_models/profile_view_model.dart';
import 'buddy_chip.dart';
import 'certifications_page.dart';
import 'dive_log_actions.dart';
import 'dive_log_row.dart';

/// The app's first tab: totals, quick actions and every dive by month; long-press picks several to delete.
class DiveLogHomePage extends StatefulWidget {
  const DiveLogHomePage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<DiveLogHomePage> createState() => _DiveLogHomePageState();
}

class _DiveLogHomePageState extends State<DiveLogHomePage> {
  bool _multiSelect = false;
  final Set<String> _selectedIds = {};

  ProfileViewModel get viewModel => widget.viewModel;

  void _enterMultiSelect(String id) => setState(() {
    _multiSelect = true;
    _selectedIds.add(id);
  });

  void _toggleSelection(String id) => setState(() {
    if (!_selectedIds.remove(id)) _selectedIds.add(id);
    if (_selectedIds.isEmpty) _multiSelect = false;
  });

  void _exitMultiSelect() => setState(() {
    _multiSelect = false;
    _selectedIds.clear();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: _multiSelect
          ? AppBar(
              leading: IconButton(icon: const Icon(Icons.close), onPressed: _exitMultiSelect),
              title: Text(l10n.selectedCountLabel(_selectedIds.length)),
              actions: [
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _selectedIds.isEmpty ? null : _confirmDeleteSelected,
                ),
              ],
            )
          : AppBar(
              elevation: 0,
              centerTitle: false,
              toolbarHeight: 64,
              title: Text(
                l10n.diveLogTabTitle,
                style: theme.textTheme.titleLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w700),
              ),
            ),
      body: ListenableBuilder(listenable: viewModel, builder: (context, _) => _body(context, l10n, theme)),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l10n, ThemeData theme) {
    // The shared view model keeps the previous diver's data after sign-out, so signed-out state is checked first.
    final guest = viewModel.isGuest;
    final signedIn = !guest && viewModel.userId != null && !viewModel.needsSignIn;
    final loaded = viewModel.profile != null;
    if (signedIn && !loaded) {
      final error = viewModel.error;
      if (error == null) return const Center(child: CircularProgressIndicator());
      return EmptyStateView(
        icon: Icons.cloud_off_outlined,
        title: l10n.errorWithMessage(error),
        subtitle: '',
        ctaLabel: l10n.retry,
        onCtaPressed: viewModel.load,
      );
    }

    final dives = signedIn || guest ? viewModel.diveLog : const <DiveLogEntry>[];
    final total = signedIn || guest ? viewModel.totalDiveCount : 0;
    return RefreshIndicator(
      onRefresh: () async {
        if (signedIn) await viewModel.load();
      },
      child: _list(dives, [
        if (signedIn && viewModel.isOffline) _OfflineNotice(text: l10n.offlineNotice),
        if (guest && dives.isNotEmpty)
          _OfflineNotice(
            icon: Icons.smartphone_outlined,
            text: l10n.storedOnThisPhoneNotice,
            actionLabel: l10n.signIn,
            onAction: () => viewModel.ensureAccount(l10n.signInToKeepReason),
          ),
        if (total > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _StatsCard(
              total: total,
              stats: DiveLogStats.from(viewModel.diveLog),
              onCards: signedIn ? () => openCertifications(context, viewModel) : null,
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: _QuickAction(
                  icon: Icons.watch_outlined,
                  label: l10n.loadDivesAction,
                  primary: true,
                  onTap: () => openLoadDives(context, viewModel),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAction(
                  icon: Icons.edit_outlined,
                  label: l10n.recordDiveAction,
                  onTap: () => openAddDive(context, viewModel),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAction(
                  icon: Icons.qr_code_2,
                  label: l10n.qrAction,
                  onTap: () => openDiveQr(context, viewModel),
                ),
              ),
            ],
          ),
        ),
        if (signedIn) ...[
          for (final p in viewModel.buddies?.proposals ?? const <DiveProposal>[])
            _ProposalCard(viewModel: viewModel, proposal: p),
          if (viewModel.buddies?.requests.isNotEmpty ?? false)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Material(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                child: ListTile(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  leading: const Icon(Icons.person_add_alt_1_outlined),
                  title: Text(l10n.buddyRequestsCount(viewModel.buddies!.requests.length)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => openBuddies(context, viewModel),
                ),
              ),
            ),
        ],
        if (dives.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: EmptyStateView(
              icon: Icons.scuba_diving_outlined,
              title: l10n.noDivesLoggedYet,
              subtitle: l10n.addDiveOrImportBody,
            ),
          ),
      ]),
    );
  }

  /// Rows are built lazily below [top], since a log can run to hundreds of dives.
  Widget _list(List<DiveLogEntry> dives, List<Widget> top) => ListView.builder(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.only(bottom: 24),
    itemCount: top.length + dives.length,
    itemBuilder: (context, i) => i < top.length ? top[i] : _item(context, dives, i - top.length),
  );

  Widget _item(BuildContext context, List<DiveLogEntry> entries, int index) {
    final entry = entries[index];
    final date = entry.localTime;
    final previous = index == 0 ? null : entries[index - 1].localTime;
    final startsMonth = previous == null || previous.year != date.year || previous.month != date.month;
    final theme = Theme.of(context);

    Widget row = DiveLogRow(
      entry: entry,
      diveNumber: viewModel.diveNumberAt(index),
      selected: _multiSelect ? _selectedIds.contains(entry.id) : null,
      onTap: () => _multiSelect ? _toggleSelection(entry.id) : openDive(context, viewModel, entry),
      onLongPress: _multiSelect ? null : () => _enterMultiSelect(entry.id),
    );
    if (!_multiSelect) {
      row = Dismissible(
        key: ValueKey(entry.id),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) => _confirmDeleteOne(context, entry),
        background: Container(
          color: theme.colorScheme.errorContainer,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Icon(Icons.delete_outline, color: theme.colorScheme.onErrorContainer),
        ),
        child: row,
      );
    }

    return Column(
      key: ValueKey(entry.id),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (startsMonth)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              formatDiveMonth(date, AppLocalizations.of(context).localeName),
              style: theme.textTheme.labelLarge?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        row,
      ],
    );
  }

  Future<void> _confirmDeleteSelected() async {
    final l10n = AppLocalizations.of(context);
    final count = _selectedIds.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteDivesConfirmTitle(count)),
        content: Text(l10n.cantBeUndone),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final ids = _selectedIds.toList();
    final deleted = await viewModel.deleteDiveLogEntries(ids);
    if (!mounted) return;
    _exitMultiSelect();
    if (deleted.length < ids.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.couldNotDeleteDivesError(ids.length - deleted.length, viewModel.error ?? l10n.unknownError),
          ),
        ),
      );
    }
  }

  /// Confirms before deleting since a swipe is easy to trigger by accident.
  Future<bool> _confirmDeleteOne(BuildContext context, DiveLogEntry entry) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteThisDiveTitle),
        content: Text(l10n.cantBeUndone),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (confirmed != true) return false;
    final ok = await viewModel.deleteDiveLogEntry(entry.id);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.couldNotDeleteWithError(viewModel.error ?? l10n.unknownError))));
    }
    return ok;
  }
}

class _OfflineNotice extends StatelessWidget {
  const _OfflineNotice({required this.text, this.icon = Icons.cloud_off_outlined, this.actionLabel, this.onAction});

  final String text;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        spacing: 8,
        children: [
          Icon(icon, size: 18, color: color),
          Expanded(
            child: Text(text, style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: color)),
          ),
          if (actionLabel != null)
            TextButton(
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.total, required this.stats, this.onCards});

  final int total;
  final DiveLogStats stats;

  /// Opens the diver's cards, for showing them at a dive center.
  final VoidCallback? onCards;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final ink = theme.colorScheme.onInverseSurface;
    final hours = (stats.totalMinutes / 60).round();
    final items = [
      if (stats.totalMinutes > 0)
        (hours > 0 ? l10n.hoursShort(hours) : l10n.minutesShort(stats.totalMinutes), l10n.underWaterLabel),
      if (stats.maxDepthM != null) (l10n.depthExactMeters(stats.maxDepthM!.round()), l10n.deepestLabel),
      if (stats.countryCount > 0) ('${stats.countryCount}', l10n.countryWordPlural(stats.countryCount)),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: theme.colorScheme.inverseSurface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('$total', style: theme.textTheme.displayLarge?.copyWith(fontSize: 58, height: 1, color: ink)),
                    const SizedBox(width: 10),
                    Text(
                      l10n.diveWordPlural(total),
                      style: theme.textTheme.bodyLarge?.copyWith(fontSize: 17, color: ink),
                    ),
                  ],
                ),
              ),
              if (onCards != null)
                IconButton(
                  tooltip: l10n.certificationsSectionTitle,
                  onPressed: onCards,
                  icon: Icon(Icons.badge_outlined, color: ink),
                  style: IconButton.styleFrom(backgroundColor: ink.withValues(alpha: 0.12)),
                ),
            ],
          ),
          if (items.isNotEmpty) ...[
            const SizedBox(height: 18),
            Row(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (value, label) in items)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Fraunces has no Cyrillic, so "ч" and "м" fall back to a taller font; the strut keeps the labels on one line.
                        Text(
                          value,
                          strutStyle: const StrutStyle(fontSize: 24, height: 1.15, forceStrutHeight: true),
                          style: theme.textTheme.headlineSmall?.copyWith(color: ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          label,
                          style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: ink.withValues(alpha: 0.85)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label, required this.onTap, this.primary = false});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fab = theme.floatingActionButtonTheme;
    final ink = primary ? fab.foregroundColor! : theme.colorScheme.primary;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: primary ? BorderSide.none : BorderSide(color: theme.colorScheme.outline),
    );
    return Material(
      color: primary ? fab.backgroundColor : theme.colorScheme.surface,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 76),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: ink),
                const SizedBox(height: 7),
                Text(label, style: theme.textTheme.labelLarge?.copyWith(color: ink, fontSize: 13)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A dive a buddy tagged the diver on, waiting for them to take it or not.
class _ProposalCard extends StatelessWidget {
  const _ProposalCard({required this.viewModel, required this.proposal});

  final ProfileViewModel viewModel;
  final DiveProposal proposal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dive = proposal.dive;
    final where = [
      if (dive.siteName != null) dive.siteName!,
      formatDiveDate(dive.localTime, l10n.localeName),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            BuddyAvatar(name: dive.name, radius: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.buddyTaggedYou(dive.name),
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    where,
                    style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SharedDivePage(viewModel: viewModel, dive: dive, proposalId: proposal.id),
                ),
              ),
              child: Text(l10n.viewAction),
            ),
          ],
        ),
      ),
    );
  }
}
