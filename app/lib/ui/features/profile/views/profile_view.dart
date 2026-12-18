import 'package:flutter/material.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../data/repositories/push_repository.dart';
import '../../../../data/services/locale_controller.dart';
import '../../../../data/services/location_service.dart';
import '../../../../domain/entities/profile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/pick_image.dart';
import '../../buddies/views/buddy_actions.dart';
import '../../onboarding/views/login_sheet.dart';
import '../view_models/profile_view_model.dart';
import 'about_page.dart';
import 'certifications_page.dart';
import 'diver_summary.dart';
import 'edit_profile_page.dart';
import 'gear_locker_page.dart';
import 'language_settings_page.dart';
import 'legal_page.dart';
import 'privacy_page.dart';
import 'settings_page.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({
    super.key,
    required this.authRepository,
    required this.profileRepository,
    required this.viewModel,
    required this.pushRepository,
    required this.localeController,
    required this.isActive,
  });

  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  // Shared with the DiveLog tab, not built here, so a dive logged from either tab shows up in both without a second fetch.
  final ProfileViewModel viewModel;
  final PushRepository pushRepository;
  final LocaleController localeController;

  /// RootShell's IndexedStack keeps ProfileView alive when another tab is selected, so this is how it notices tab switches.
  final bool isActive;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  ProfileViewModel get _viewModel => widget.viewModel;
  final _locationService = LocationService();
  bool _signedIn = false;
  String? _guestLocation;

  // Re-checks on app resume too — the session may have expired/been revoked while backgrounded.
  late final _lifecycleListener = AppLifecycleListener(onResume: _refresh);

  @override
  void initState() {
    super.initState();
    widget.authRepository.addListener(_refresh);
    _refresh();
  }

  @override
  void dispose() {
    widget.authRepository.removeListener(_refresh);
    _lifecycleListener.dispose();
    super.dispose();
  }

  Future<void> _deleteAccount() async {
    final userId = await widget.authRepository.currentUserId();
    await widget.authRepository.deleteAccount();
    if (userId != null) await widget.viewModel.eraseLocalData(userId);
  }

  Future<void> _refresh() async {
    final userId = await widget.authRepository.currentUserId();
    if (!mounted) return;
    setState(() => _signedIn = userId != null);
    if (userId != null) {
      _viewModel.load();
    } else if (_guestLocation == null) {
      _locationService.currentCityCountry().then((loc) {
        if (mounted) setState(() => _guestLocation = loc);
      });
    }
  }

  void _openEditProfile(BuildContext context, Profile profile) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EditProfilePage(viewModel: _viewModel, profile: profile)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).profileTabTitle, style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          if (_signedIn)
            ListenableBuilder(
              listenable: _viewModel,
              builder: (context, _) => _viewModel.profile == null
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: AppLocalizations.of(context).editProfileTitle,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _openEditProfile(context, _viewModel.profile!),
                    ),
            ),
        ],
      ),
      body: !_signedIn
          ? _GuestBody(
              viewModel: _viewModel,
              location: _guestLocation,
              localeController: widget.localeController,
              onDiveIn: () async {
                // The authRepository listener's _refresh fires the moment sign-in completes, before LoginSheet's onboarding chain has written anything; awaiting here and reloading once the sheet closes picks up the fully-onboarded profile instead.
                final signedIn = await LoginSheet.show(
                  context,
                  authRepository: widget.authRepository,
                  profileRepository: widget.profileRepository,
                  pushRepository: widget.pushRepository,
                );
                if (signedIn) _refresh();
              },
            )
          : ListenableBuilder(
              listenable: _viewModel,
              builder: (context, _) {
                if (_viewModel.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final error = _viewModel.error;
                if (error != null) {
                  return Center(child: Text(AppLocalizations.of(context).errorWithMessage(error)));
                }

                final profile = _viewModel.profile;
                if (profile == null) {
                  return const SizedBox.shrink();
                }

                return _SignedInBody(
                  profile: profile,
                  viewModel: _viewModel,
                  onDiveOut: widget.authRepository.signOut,
                  onDeleteAccount: _deleteAccount,
                  pushRepository: widget.pushRepository,
                  profileRepository: widget.profileRepository,
                  localeController: widget.localeController,
                );
              },
            ),
    );
  }
}

class _GuestBody extends StatelessWidget {
  const _GuestBody({required this.viewModel, required this.location, required this.localeController, required this.onDiveIn});

  final ProfileViewModel viewModel;
  final String? location;
  final LocaleController localeController;
  final VoidCallback onDiveIn;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Icon(Icons.person, size: 40, color: theme.colorScheme.onSecondaryContainer),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.guest, style: theme.textTheme.titleLarge),
                        if (location != null) ...[
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 16, color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  location!,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: onDiveIn, child: Text(l10n.diveIn)),
              ),
              const SizedBox(height: 16),
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, _) => _GuestAccountNote(diveCount: viewModel.diveLog.length),
              ),
            ],
          ),
        ),
        const SettingsDivider(),
        SettingsRow(
          icon: Icons.language,
          label: l10n.languageSettingsTitle,
          page: LanguageSettingsPage(localeController: localeController),
        ),
        SettingsRow(icon: Icons.info_outline, label: l10n.about, page: const AboutPage()),
        SettingsRow(icon: Icons.description_outlined, label: l10n.legalTitle, page: const LegalPage()),
      ],
    );
  }
}

/// What a guest keeps only on this phone, and what an account adds.
class _GuestAccountNote extends StatelessWidget {
  const _GuestAccountNote({required this.diveCount});

  final int diveCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Icon(Icons.smartphone_outlined, color: muted),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  diveCount > 0 ? l10n.guestDivesOnPhone(diveCount) : l10n.guestLogOnPhone,
                  style: theme.textTheme.titleSmall,
                ),
                Text(l10n.guestAccountBody, style: theme.textTheme.bodyMedium?.copyWith(color: muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SignedInBody extends StatelessWidget {
  const _SignedInBody({
    required this.profile,
    required this.viewModel,
    required this.onDiveOut,
    required this.onDeleteAccount,
    required this.pushRepository,
    required this.profileRepository,
    required this.localeController,
  });

  final Profile profile;
  final ProfileViewModel viewModel;
  final Future<void> Function() onDiveOut;
  final Future<void> Function() onDeleteAccount;
  final PushRepository pushRepository;
  final ProfileRepository profileRepository;
  final LocaleController localeController;

  void _push(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));

  Future<void> _pickAndUploadAvatar(BuildContext context) async {
    final filePath = await pickImage(context);
    if (filePath == null || !context.mounted) return;
    final ok = await viewModel.uploadAvatar(filePath);
    if (!context.mounted || ok) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(viewModel.error ?? AppLocalizations.of(context).couldNotUploadPhoto)));
  }

  Future<void> _removeAvatar(BuildContext context) async {
    final ok = await viewModel.removeAvatar();
    if (!context.mounted || ok) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(viewModel.error ?? AppLocalizations.of(context).couldNotRemovePhoto)));
  }

  // "Look at it vs change it" separation, rather than jumping straight into the image picker on tap.
  Future<void> _showAvatarOptions(BuildContext context) async {
    final hasAvatar = profile.avatarUrl?.isNotEmpty ?? false;
    final l10n = AppLocalizations.of(context);
    await showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.changePhoto),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _pickAndUploadAvatar(context);
              },
            ),
            if (hasAvatar)
              ListTile(
                leading: Icon(Icons.delete_outline, color: Theme.of(sheetContext).colorScheme.error),
                title: Text(l10n.removePhoto, style: TextStyle(color: Theme.of(sheetContext).colorScheme.error)),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  _removeAvatar(context);
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final level = profile.certificationLevel;
    final hasLevel = level?.isNotEmpty ?? false;
    final buddies = viewModel.buddies;
    final certifications = CertificationsPage(viewModel: viewModel);

    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        DiverHeader(
          name: profile.displayName ?? '',
          profile: profile,
          onAvatarTap: () => _showAvatarOptions(context),
          uploading: viewModel.isUploadingPhoto,
        ),
        DiverSummaryCard(
          profile: profile,
          diveCount: viewModel.totalDiveCount,
          onAddLevel: () => openUpdateLevel(context, viewModel),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_2),
              label: Text(l10n.showProfileAction),
              style: ElevatedButton.styleFrom(textStyle: theme.textTheme.titleMedium?.copyWith(fontSize: 16)),
              onPressed: () => openMyBuddyCode(context, viewModel),
            ),
          ),
        ),
        ProfileSection(
          title: l10n.certificationsSectionTitle,
          action: TextButton(
            onPressed: () => hasLevel ? openAddSpecialty(context, viewModel) : openUpdateLevel(context, viewModel),
            child: Text(l10n.add),
          ),
          children: [
            if (hasLevel)
              ProfileRow(
                title: level!,
                subtitle: profile.certificationAgency,
                onTap: () => _push(context, certifications),
              )
            else
              ProfileRow(title: l10n.addLevelRow, onTap: () => openUpdateLevel(context, viewModel)),
            for (final s in viewModel.specialties)
              ProfileRow(title: specialtyName(s), subtitle: s.agency, onTap: () => _push(context, certifications)),
          ],
        ),
        const SizedBox(height: 20),
        ProfileSection(
          children: [
            ProfileRow(
              icon: Icons.people_outline,
              title: l10n.buddiesPageTitle,
              subtitle: [
                l10n.peopleCount(buddies?.buddies.length ?? 0),
                if (buddies?.requests.isNotEmpty ?? false) l10n.requestsCount(buddies!.requests.length),
              ].join(' · '),
              onTap: () => openBuddies(context, viewModel),
            ),
            ProfileRow(
              icon: Icons.scuba_diving_outlined,
              title: l10n.gearSectionTitle,
              subtitle: l10n.gearItemsCount(viewModel.gear.length),
              onTap: () => _push(context, GearLockerPage(viewModel: viewModel)),
            ),
            ProfileRow(
              icon: Icons.visibility_outlined,
              title: l10n.privacyTitle,
              subtitle: l10n.privacyRowSubtitle,
              onTap: () => _push(context, PrivacyPage(viewModel: viewModel)),
            ),
            ProfileRow(
              icon: Icons.tune,
              title: l10n.settingsTitle,
              subtitle: l10n.settingsRowSubtitle,
              onTap: () => _push(
                context,
                SettingsPage(
                  pushRepository: pushRepository,
                  profileRepository: profileRepository,
                  localeController: localeController,
                  onDiveOut: onDiveOut,
                  onDeleteAccount: onDeleteAccount,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
