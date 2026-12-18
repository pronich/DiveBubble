import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/certification_level.dart';
import '../../../../domain/dive_links.dart';
import '../../../../l10n/app_localizations.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';
import 'buddy_actions.dart';
import 'qr_widgets.dart';

/// The diver's profile QR and link: the app adds them as a buddy, a browser shows the profile if they allow it.
class ShareProfilePage extends StatelessWidget {
  const ShareProfilePage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  Future<void> _setOpen(BuildContext context, bool open) async {
    final ok = await viewModel.updatePrivacy(profileVisibility: open ? 'link' : 'buddies');
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).couldNotSave)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.45);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.showProfileAction)),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          final p = viewModel.profile;
          final name = p?.displayName ?? '';
          final link = profileLink(viewModel.userId ?? '', viewModel.nameInLinks);
          final open = p?.profileVisibility == 'link';
          final level = p?.certificationLevel;
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
                      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              BuddyAvatar(name: name, url: p?.avatarUrl, radius: 26),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(name, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17)),
                                    Text(
                                      [
                                        l10n.diveCountShort(viewModel.totalDiveCount),
                                        if (level?.isNotEmpty ?? false) certificationLevelAbbreviation(level),
                                      ].join(' · '),
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        fontSize: 13,
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          WhiteQr(data: link, size: 224),
                          const SizedBox(height: 16),
                          Text(l10n.buddyCodeHint, textAlign: TextAlign.center, style: secondary),
                          const SizedBox(height: 8),
                          const Divider(),
                          SwitchListTile.adaptive(
                            contentPadding: EdgeInsets.zero,
                            value: open,
                            onChanged: (v) => _setOpen(context, v),
                            title: Text(l10n.openInBrowserTitle, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(l10n.openInBrowserSubtitle),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(l10n.browserShowsTitle, style: theme.textTheme.titleSmall?.copyWith(fontSize: 15)),
                    const SizedBox(height: 6),
                    Text(open ? l10n.browserShowsProfile : l10n.browserShowsName, style: secondary),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () => launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication),
                        child: Text(l10n.seeHowItLooks),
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
          );
        },
      ),
    );
  }
}
