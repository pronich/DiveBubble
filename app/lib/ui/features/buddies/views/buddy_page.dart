import 'package:flutter/material.dart';

import '../../../../domain/entities/dive_buddies.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';
import '../../profile/views/dive_log_actions.dart';
import '../../profile/views/dive_log_detail_page.dart';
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

  @override
  void initState() {
    super.initState();
    widget.viewModel.publicProfile(widget.userId).then((p) {
      if (mounted) setState(() => _profile = p);
    }, onError: (_) {});
    widget.viewModel.buddies?.divesWith(widget.userId).then((d) {
      if (mounted) setState(() => _dives = d);
    }, onError: (_) {
      if (mounted) setState(() => _dives = const []);
    });
  }

  bool get _isBuddy => widget.viewModel.buddies?.buddies.any((b) => b.userId == widget.userId) ?? false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final p = _profile;
    final name = p?.displayName ?? widget.name;
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final place = [
      if (p?.location?.isNotEmpty ?? false) p!.location!,
      if (p?.languages.isNotEmpty ?? false) p!.languages,
    ].join(' · ');

    return Scaffold(
      appBar: AppBar(
        actions: [
          if (_isBuddy)
            PopupMenuButton<void>(
              itemBuilder: (_) => [
                PopupMenuItem(onTap: () => _remove(context, name), child: Text(l10n.removeBuddyAction)),
              ],
            ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  BuddyAvatar(name: name, url: p?.avatarUrl, radius: 38),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 26, fontWeight: FontWeight.w700)),
                        if (place.isNotEmpty) ...[const SizedBox(height: 4), Text(place, style: secondary)],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (p != null)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: DiveMetric('${p.diveCount}', l10n.divesLabel)),
                        if (p.certificationLevel != null)
                          Expanded(flex: 2, child: DiveMetric(p.certificationLevel!, l10n.level)),
                      ],
                    ),
                    if (p.bio?.trim().isNotEmpty ?? false) ...[
                      const SizedBox(height: 16),
                      Text(p.bio!.trim(), style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
                    ],
                  ],
                ),
              ),
            ..._together(context, l10n),
          ],
        ),
      ),
    );
  }

  List<Widget> _together(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final dives = _dives;
    if (dives == null) return const [Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()))];
    // Shown as the diver's own entries, so a tap opens their own dive.
    final log = widget.viewModel.diveLog;
    final mine = [
      for (final d in dives)
        if (log.indexWhere((e) => e.id == d.myEntryId) case final i when i >= 0) (i, log[i]),
    ];
    if (mine.isEmpty) return const [];
    final minutes = dives.fold<int>(0, (sum, d) => sum + (d.dive.durationMinutes ?? 0));
    final shown = _showAll ? mine : mine.take(_shownAtFirst).toList();
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(child: Text(l10n.divedTogetherSection, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17))),
            Text(
              l10n.buddyHoursTogether(l10n.diveCountShort(mine.length), formatDecimal(minutes / 60, l10n.localeName)),
              style: theme.textTheme.bodySmall?.copyWith(fontSize: 14, color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
      for (final (i, e) in shown)
        DiveLogRow(entry: e, diveNumber: widget.viewModel.diveNumberAt(i), onTap: () => openDive(context, widget.viewModel, e)),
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
