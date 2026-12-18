import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../../data/services/error_codes.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../../../domain/dive_links.dart';
import '../../profile/views/dive_log_actions.dart';
import '../../profile/views/diver_summary.dart';
import '../../profile/views/dive_log_row.dart';

/// A buddy's profile and the dives the two logged together.
class BuddyPage extends StatefulWidget {
  const BuddyPage({super.key, required this.viewModel, required this.userId, required this.name});

  final ProfileViewModel viewModel;
  final String userId;
  final String name;

  @override
  State<BuddyPage> createState() => _BuddyPageState();
}

class _BuddyPageState extends State<BuddyPage> {
  static const _shownAtFirst = 4;

  Profile? _profile;
  List<DiveWithBuddy>? _dives;
  bool _showAll = false;
  bool _showAllTheirs = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.publicProfile(widget.userId).then((p) {
      if (mounted) setState(() => _profile = p);
    }, onError: (_) {});
    widget.viewModel.buddies
        ?.divesWith(widget.userId)
        .then(
          (d) {
            if (mounted) setState(() => _dives = d);
          },
          onError: (_) {
            if (mounted) setState(() => _dives = const []);
          },
        );
  }

  bool get _isBuddy => widget.viewModel.buddies?.buddies.any((b) => b.userId == widget.userId) ?? false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = _profile;
    final name = p?.displayName ?? widget.name;

    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<void>(
            itemBuilder: (_) => [
              if (_isBuddy) PopupMenuItem(onTap: () => _remove(context, name), child: Text(l10n.removeBuddyAction)),
              PopupMenuItem(onTap: () => _block(context, name), child: Text(l10n.block)),
            ],
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            DiverHeader(name: name, profile: p),
            if (p != null) DiverSummaryCard(profile: p, diveCount: p.diveCount),
            ..._together(context, l10n),
            ..._theirLog(context, l10n, name),
          ],
        ),
      ),
    );
  }

  List<Widget> _together(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final dives = _dives;
    if (dives == null)
      return const [
        Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    // Shown as the diver's own entries, so a tap opens their own dive.
    final log = widget.viewModel.diveLog;
    final mine = [
      for (final d in dives)
        if (log.indexWhere((e) => e.id == d.myEntryId) case final i when i >= 0) (i, log[i]),
    ];
    if (mine.isEmpty) return const [];
    final minutes = dives
        .where((d) => d.myEntryId != null)
        .fold<int>(0, (sum, d) => sum + (d.dive.durationMinutes ?? 0));
    final shown = _showAll ? mine : mine.take(_shownAtFirst).toList();
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(l10n.divedTogetherSection, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17)),
            ),
            Text(
              l10n.buddyHoursTogether(l10n.diveCountShort(mine.length), formatDecimal(minutes / 60, l10n.localeName)),
              style: theme.textTheme.bodySmall?.copyWith(fontSize: 14, color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
      for (final (i, e) in shown)
        DiveLogRow(
          entry: e,
          diveNumber: widget.viewModel.diveNumberAt(i),
          onTap: () => openDive(context, widget.viewModel, e),
        ),
      if (!_showAll && mine.length > _shownAtFirst)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => setState(() => _showAll = true),
              child: Text(l10n.showAllCount(mine.length)),
            ),
          ),
        ),
    ];
  }

  /// Dives from the buddy's log they opened to buddies, minus the ones the two shared.
  List<Widget> _theirLog(BuildContext context, AppLocalizations l10n, String name) {
    final theirs = [
      for (final d in _dives ?? const <DiveWithBuddy>[])
        if (d.myEntryId == null) d.dive,
    ];
    if (theirs.isEmpty) return const [];
    final shown = _showAllTheirs ? theirs : theirs.take(_shownAtFirst).toList();
    final theme = Theme.of(context);
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Text(
          l10n.buddyLogSection(firstNameOf(name)),
          style: theme.textTheme.titleMedium?.copyWith(fontSize: 17),
        ),
      ),
      for (final e in shown) DiveLogRow(entry: e, diveNumber: null, onTap: null),
      if (!_showAllTheirs && theirs.length > _shownAtFirst)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => setState(() => _showAllTheirs = true),
              child: Text(l10n.showAllCount(theirs.length)),
            ),
          ),
        ),
    ];
  }

  Future<void> _block(BuildContext context, String name) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.blockThisUserTitle),
        content: Text(l10n.blockBuddyBody(name)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.block, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await widget.viewModel.blockUser(widget.userId);
      navigator.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.blockedManageBody)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.couldNotBlockUser(friendlyError(e)))));
    }
  }

  Future<void> _remove(BuildContext context, String name) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.removeBuddyConfirm(name)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.removeBuddyAction)),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await widget.viewModel.buddies?.remove(widget.userId);
      navigator.pop();
    } catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
