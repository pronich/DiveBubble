import 'package:flutter/material.dart';

import '../../../../domain/certification_level.dart';
import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_buddies.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';
import 'buddy_actions.dart';
import 'my_buddy_code_page.dart';

/// Everyone the diver dives with: requests first, then people they dived with, then the rest.
class BuddiesPage extends StatefulWidget {
  const BuddiesPage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<BuddiesPage> createState() => _BuddiesPageState();
}

class _BuddiesPageState extends State<BuddiesPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.buddies?.refreshQuietly();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.buddiesPageTitle),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.add),
            label: Text(l10n.addToListAction),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => MyBuddyCodePage(viewModel: widget.viewModel)),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) => RefreshIndicator(
          onRefresh: () async => widget.viewModel.buddies?.refreshQuietly(),
          child: _list(context, l10n),
        ),
      ),
    );
  }

  /// Names typed on dives, with how many dives each, leaving out anyone already in the list by name.
  List<(String, int)> _namedOnly(List<BuddyAccount> accounts) {
    final counts = <String, (String, int)>{};
    for (final e in widget.viewModel.diveLog) {
      for (final b in e.buddies) {
        if (b.userId != null) continue;
        final key = b.name.toLowerCase();
        final (spelling, n) = counts[key] ?? (b.name, 0);
        counts[key] = (spelling, n + 1);
      }
    }
    // "Mark" typed before linking is most likely Mark Holm from the list.
    final known = {
      for (final a in accounts) ...{a.name.toLowerCase(), firstNameOf(a.name).toLowerCase()},
    };
    return counts.entries.where((e) => !known.contains(e.key)).map((e) => e.value).toList()
      ..sort((a, b) => b.$2 != a.$2 ? b.$2 - a.$2 : a.$1.compareTo(b.$1));
  }

  Widget _list(BuildContext context, AppLocalizations l10n) {
    final repo = widget.viewModel.buddies;
    final accounts = repo?.buddies ?? const <BuddyAccount>[];
    final requests = repo?.requests ?? const <BuddyRequestIn>[];
    final together = accounts.where((b) => b.sharedDives > 0).toList();
    final notYet = accounts.where((b) => b.sharedDives == 0).toList();
    final named = _namedOnly(accounts);

    if (requests.isEmpty && accounts.isEmpty && named.isEmpty) {
      if (repo != null && !repo.isLoaded) return const Center(child: CircularProgressIndicator());
      return ListView(
        children: [
          const SizedBox(height: 64),
          EmptyStateView(icon: Icons.people_outline, title: l10n.noBuddiesYet, subtitle: l10n.noBuddiesBody),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        for (final r in requests) _RequestCard(viewModel: widget.viewModel, request: r),
        if (together.isNotEmpty) ...[
          _Section(l10n.divedTogetherSection),
          for (final b in together)
            _PersonRow(
              name: b.name,
              avatarUrl: b.avatarUrl,
              subtitle: l10n.divesTogether(b.sharedDives),
              trailing: b.lastSharedAt == null ? null : formatDiveDate(b.lastSharedAt!.toLocal(), l10n.localeName),
              onTap: () => openBuddy(context, widget.viewModel, userId: b.userId, name: b.name),
            ),
        ],
        if (notYet.isNotEmpty) ...[
          _Section(l10n.notDivedYetSection),
          for (final b in notYet)
            _PersonRow(
              name: b.name,
              avatarUrl: b.avatarUrl,
              subtitle: [
                if (b.certificationLevel != null) certificationLevelAbbreviation(b.certificationLevel),
                l10n.diveCountShort(b.diveCount),
              ].join(' · '),
              onTap: () => openBuddy(context, widget.viewModel, userId: b.userId, name: b.name),
            ),
        ],
        if (named.isNotEmpty) ...[
          _Section(l10n.namedBuddiesSection),
          for (final (name, dives) in named)
            _PersonRow(
              name: name,
              subtitle: l10n.divesTogether(dives),
              action: Builder(
                builder: (context) => TextButton(
                  onPressed: () => shareText(
                    context,
                    l10n.inviteMessage(
                      profileLink(widget.viewModel.userId ?? '', widget.viewModel.profile?.displayName ?? ''),
                    ),
                  ),
                  child: Text(l10n.inviteAction),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Text(
        title,
        style: theme.textTheme.labelLarge?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.name, required this.subtitle, this.avatarUrl, this.trailing, this.action, this.onTap});

  final String name;
  final String subtitle;
  final String? avatarUrl;
  final String? trailing;
  final Widget? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant);
    return Material(
      color: theme.colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: theme.colorScheme.outlineVariant))),
          child: Row(
            children: [
              BuddyAvatar(name: name, url: avatarUrl, radius: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                    Text(subtitle, style: muted),
                  ],
                ),
              ),
              if (trailing != null) Text(trailing!, style: muted),
              ?action,
            ],
          ),
        ),
      ),
    );
  }
}

class _RequestCard extends StatefulWidget {
  const _RequestCard({required this.viewModel, required this.request});

  final ProfileViewModel viewModel;
  final BuddyRequestIn request;

  @override
  State<_RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends State<_RequestCard> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final r = widget.request;
    final repo = widget.viewModel.buddies!;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          Row(
            children: [
              BuddyAvatar(name: r.name, url: r.avatarUrl, radius: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.wantsToBeBuddy(r.name), style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                    Text(
                      l10n.buddyRequestSentOn(formatDiveDate(r.createdAt.toLocal(), l10n.localeName)),
                      style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 46,
                  child: ElevatedButton(
                    onPressed: _busy ? null : () => _run(() => repo.accept(r.userId)),
                    child: Text(l10n.acceptBuddyAction),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 46,
                  child: OutlinedButton(
                    onPressed: _busy ? null : () => _run(() => repo.remove(r.userId)),
                    child: Text(l10n.declineAction),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
