import 'package:flutter/material.dart';

import '../../../../domain/dive_links.dart';
import '../../../../l10n/app_localizations.dart';
import '../../profile/view_models/profile_view_model.dart';
import 'buddy_actions.dart';
import 'qr_widgets.dart';

/// The diver's own buddy code: whoever scans it can ask to be their buddy.
class MyBuddyCodePage extends StatelessWidget {
  const MyBuddyCodePage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = viewModel.profile?.displayName ?? '';
    final link = profileLink(viewModel.userId ?? '', name);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myBuddyCodeTitle)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
                  child: Column(
                    children: [
                      Text(name, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 16),
                      WhiteQr(data: link, size: 240),
                      const SizedBox(height: 16),
                      Text(
                        l10n.buddyCodeHint,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Builder(
                  builder: (context) => SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.ios_share),
                      label: Text(l10n.sendLinkAction),
                      onPressed: () => shareText(context, l10n.buddyCodeShareText(link)),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(
                    onPressed: () => openDiveQr(context, viewModel, scan: true),
                    child: Text(l10n.scanBuddyQrAction),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
