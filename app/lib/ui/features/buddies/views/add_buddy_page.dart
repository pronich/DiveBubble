import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';

/// A diver's profile code was scanned: ask them to be buddies. They confirm on their side.
class AddBuddyPage extends StatefulWidget {
  const AddBuddyPage({super.key, required this.viewModel, required this.userId, this.name});

  final ProfileViewModel viewModel;
  final String userId;

  /// From the code; null when the link came without it.
  final String? name;

  @override
  State<AddBuddyPage> createState() => _AddBuddyPageState();
}

class _AddBuddyPageState extends State<AddBuddyPage> {
  late String _name = widget.name ?? '';
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (_name.isEmpty) {
      widget.viewModel.publicProfile(widget.userId).then((p) {
        if (mounted) setState(() => _name = p.displayName ?? '');
      }, onError: (_) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = _name.isEmpty ? '…' : _name;
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.diverProfileTitle)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              children: [
                Center(child: BuddyAvatar(name: name, radius: 54)),
                const SizedBox(height: 20),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(l10n.notDivedTogetherYet, textAlign: TextAlign.center, style: secondary),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
                  child: Column(
                    children: [
                      _Step(1, l10n.addBuddyStep1Title, l10n.addBuddyStep1Body(name)),
                      _Step(2, l10n.addBuddyStep2Title(name), l10n.addBuddyStep2Body),
                      _Step(3, l10n.addBuddyStep3Title, l10n.addBuddyStep3Body, last: true),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(l10n.logStaysClosed, style: secondary?.copyWith(fontSize: 14, height: 1.5)),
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
                    onPressed: _busy ? null : () => _request(context),
                    child: Text(l10n.addToBuddiesAction),
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.notNow)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _request(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final accepted = await widget.viewModel.buddies!.request(widget.userId);
      messenger.showSnackBar(SnackBar(content: Text(accepted ? l10n.buddyAdded(_name) : l10n.buddyRequestSent)));
      navigator.pop();
    } catch (e) {
      setState(() => _busy = false);
      messenger.showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

class _Step extends StatelessWidget {
  const _Step(this.number, this.title, this.body, {this.last = false});

  final int number;
  final String title;
  final String body;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: theme.colorScheme.outlineVariant)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: theme.colorScheme.secondaryContainer,
            child: Text('$number', style: TextStyle(fontWeight: FontWeight.w700, color: theme.colorScheme.primary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
