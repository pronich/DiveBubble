import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/profile_view_model.dart';
import 'diver_summary.dart';

/// Who sees the profile and the log, and the name links show. Notes are never shown to anyone.
class PrivacyPage extends StatefulWidget {
  const PrivacyPage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  late final _name = TextEditingController(text: widget.viewModel.profile?.linkName ?? '');
  late final _nameFocus = FocusNode()..addListener(_saveNameOnLeave);

  ProfileViewModel get _vm => widget.viewModel;

  @override
  void dispose() {
    // Leaving the page with the field still focused: save quietly, there is no screen to report on.
    final text = _name.text.trim();
    if (text != (_vm.profile?.linkName ?? '')) _vm.updatePrivacy(linkName: text);
    _nameFocus.dispose();
    _name.dispose();
    super.dispose();
  }

  void _saveNameOnLeave() {
    if (!_nameFocus.hasFocus) _saveName();
  }

  void _saveName() {
    final text = _name.text.trim();
    if (text != (_vm.profile?.linkName ?? '')) _save(linkName: text);
  }

  Future<void> _save({String? profileVisibility, String? logVisibility, String? linkName}) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final failed = AppLocalizations.of(context).couldNotSave;
    final ok = await _vm.updatePrivacy(
      profileVisibility: profileVisibility,
      logVisibility: logVisibility,
      linkName: linkName,
    );
    if (!ok) messenger?.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyTitle)),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          final p = _vm.profile;
          final profileFor = p?.profileVisibility ?? 'buddies';
          final logFor = p?.logVisibility ?? 'private';
          return ListView(
            padding: const EdgeInsets.only(top: 12, bottom: 32),
            children: [
              ProfileSection(
                title: l10n.privacyProfileSection,
                children: [
                  _Choice(
                    title: l10n.privacyBuddiesOption,
                    subtitle: l10n.privacyProfileBuddiesHint,
                    selected: profileFor == 'buddies',
                    onTap: () => _save(profileVisibility: 'buddies'),
                  ),
                  _Choice(
                    title: l10n.privacyAnyoneWithLink,
                    subtitle: l10n.privacyAnyoneWithLinkHint,
                    selected: profileFor == 'link',
                    onTap: () => _save(profileVisibility: 'link'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ProfileSection(
                title: l10n.privacyLogSection,
                children: [
                  _Choice(
                    title: l10n.privacyOnlyMe,
                    subtitle: l10n.privacyOnlyMeHint,
                    selected: logFor == 'private',
                    onTap: () => _save(logVisibility: 'private'),
                  ),
                  _Choice(
                    title: l10n.privacyBuddiesOption,
                    subtitle: l10n.privacyLogBuddiesHint,
                    selected: logFor == 'buddies',
                    onTap: () => _save(logVisibility: 'buddies'),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.linkNameLabel, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _name,
                      focusNode: _nameFocus,
                      maxLength: 40,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _saveName(),
                      decoration: InputDecoration(hintText: _vm.nameInLinks, counterText: ''),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.linkNameHint,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.5),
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

class _Choice extends StatelessWidget {
  const _Choice({required this.title, required this.subtitle, required this.selected, required this.onTap});

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: selected ? theme.colorScheme.primary : theme.colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
