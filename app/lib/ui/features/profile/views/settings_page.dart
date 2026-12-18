import 'package:flutter/material.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../data/repositories/push_repository.dart';
import '../../../../data/services/error_codes.dart';
import '../../../../data/services/locale_controller.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/dashed_divider.dart';
import 'about_page.dart';
import 'blocked_users_page.dart';
import 'language_settings_page.dart';
import 'legal_page.dart';
import 'notifications_settings_page.dart';
import 'storage_settings_page.dart';

/// Language, notifications, storage, legal and the account itself.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.pushRepository,
    required this.profileRepository,
    required this.localeController,
    required this.onDiveOut,
    required this.onDeleteAccount,
  });

  final PushRepository pushRepository;
  final ProfileRepository profileRepository;
  final LocaleController localeController;
  final Future<void> Function() onDiveOut;
  final Future<void> Function() onDeleteAccount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          SettingsRow(
            icon: Icons.language,
            label: l10n.languageSettingsTitle,
            page: LanguageSettingsPage(localeController: localeController),
          ),
          SettingsRow(
            icon: Icons.notifications_outlined,
            label: l10n.notificationsTitle,
            page: NotificationsSettingsPage(pushRepository: pushRepository),
          ),
          SettingsRow(icon: Icons.block, label: l10n.blockedUsersTitle, page: BlockedUsersPage(profileRepository: profileRepository)),
          SettingsRow(icon: Icons.storage_outlined, label: l10n.storageTitle, page: const StorageSettingsPage()),
          SettingsRow(icon: Icons.info_outline, label: l10n.about, page: const AboutPage()),
          SettingsRow(icon: Icons.description_outlined, label: l10n.legalTitle, page: const LegalPage()),
          const Divider(height: 32),
          // Back to the profile first: it turns into the guest view once signed out.
          DiveOutRow(onDiveOut: () async {
            navigator.pop();
            await onDiveOut();
          }),
          DeleteAccountRow(onDeleteAccount: () async {
            await onDeleteAccount();
            if (navigator.mounted && navigator.canPop()) navigator.pop();
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Wider gap plus a full-width divider, rather than just another spaced-out card.
class SettingsDivider extends StatelessWidget {
  const SettingsDivider();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 16),
        DashedDivider(),
        SizedBox(height: 8),
      ],
    );
  }
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({required this.icon, required this.label, required this.page});

  final IconData icon;
  final String label;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.onSurfaceVariant),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => page)),
    );
  }
}

/// Deliberately plain/unobtrusive — signing out isn't a destructive action.
class DiveOutRow extends StatelessWidget {
  const DiveOutRow({required this.onDiveOut});

  final Future<void> Function() onDiveOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(Icons.logout, color: theme.colorScheme.onSurfaceVariant),
      title: Text(AppLocalizations.of(context).diveOut, style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
      onTap: onDiveOut,
    );
  }
}

/// Destructive styling, unlike DiveOutRow: this is permanent and affects trips the diver organized.
class DeleteAccountRow extends StatefulWidget {
  const DeleteAccountRow({required this.onDeleteAccount});

  final Future<void> Function() onDeleteAccount;

  @override
  State<DeleteAccountRow> createState() => _DeleteAccountRowState();
}

class _DeleteAccountRowState extends State<DeleteAccountRow> {
  bool _isDeleting = false;

  Future<void> _confirmAndDelete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteAccountTitle),
        content: Text(l10n.deleteAccountBody),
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

    setState(() => _isDeleting = true);
    try {
      await widget.onDeleteAccount();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.couldNotDeleteAccount(friendlyError(e)))));
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: _isDeleting
          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
          : Icon(Icons.delete_outline, color: theme.colorScheme.error),
      title: Text(AppLocalizations.of(context).deleteAccountRow, style: TextStyle(color: theme.colorScheme.error)),
      onTap: _isDeleting ? null : _confirmAndDelete,
    );
  }
}

