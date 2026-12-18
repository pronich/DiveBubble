import 'package:flutter/material.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/dive_buddies_repository.dart';
import '../../../data/repositories/dive_computer_repository.dart';
import '../../../data/repositories/dive_log_repository.dart';
import '../../../data/repositories/gear_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/push_repository.dart';
import '../../../data/repositories/specialty_repository.dart';
import '../../../data/services/locale_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../features/buddies/dive_inbox.dart';
import '../../features/profile/views/dive_log_actions.dart';
import '../../features/buddies/views/buddy_actions.dart';
import '../../features/profile/view_models/profile_view_model.dart';
import '../auth/ensure_signed_in.dart';
import '../../features/profile/views/dive_log_home_page.dart';
import '../../features/profile/views/profile_view.dart';

// Explore and Bubbles are deliberately not wired in here since the dive log pivot; their code stays, and invite links, pushes and shares still open a trip directly.
class RootShell extends StatefulWidget {
  const RootShell({
    super.key,
    required this.authRepository,
    required this.profileRepository,
    required this.specialtyRepository,
    required this.gearRepository,
    required this.diveLogRepository,
    required this.diveComputerRepository,
    required this.diveBuddiesRepository,
    required this.diveInbox,
    required this.pushRepository,
    required this.localeController,
    required this.currentUserId,
  });

  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final SpecialtyRepository specialtyRepository;
  final GearRepository gearRepository;
  final DiveLogRepository diveLogRepository;
  final DiveComputerRepository diveComputerRepository;
  final DiveBuddiesRepository diveBuddiesRepository;

  /// Links and pushes main.dart received for the dive log.
  final DiveInbox diveInbox;
  final PushRepository pushRepository;
  final LocaleController localeController;
  final String currentUserId;

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  // Shared between the Profile tab and the DiveLog tab, so a dive logged from one shows up in the other's deck teaser without a second fetch or stale state.
  late final _profileViewModel = ProfileViewModel(
    repository: widget.profileRepository,
    specialtyRepository: widget.specialtyRepository,
    gearRepository: widget.gearRepository,
    diveLogRepository: widget.diveLogRepository,
    diveComputers: widget.diveComputerRepository,
    buddies: widget.diveBuddiesRepository,
  );

  @override
  void initState() {
    super.initState();
    _profileViewModel.signInPrompt = _signIn;
    // A guest's dives are on the phone from the start; a signed-in diver's open again when the profile loads.
    widget.diveLogRepository.open();
    widget.diveInbox.addListener(_openInbox);
    // A link that opened the app arrived before this screen existed.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openInbox());
  }

  @override
  void dispose() {
    widget.diveInbox.removeListener(_openInbox);
    super.dispose();
  }

  Future<bool> _signIn(String reason) async {
    final userId = await ensureSignedIn(
      context,
      widget.authRepository,
      widget.profileRepository,
      widget.pushRepository,
      reason: reason,
    );
    if (userId == null || !mounted) return false;
    await _profileViewModel.load(quietly: true);
    return true;
  }

  Future<void> _openInbox() async {
    final waiting = widget.diveInbox.value;
    if (!mounted || waiting == null) return;
    final l10n = AppLocalizations.of(context);
    final userId = await ensureSignedIn(
      context,
      widget.authRepository,
      widget.profileRepository,
      widget.pushRepository,
      reason: waiting is ImportDiveFile ? l10n.signInToImportReason : l10n.signInToLinkReason,
    );
    if (userId == null || !mounted) return;
    if (_profileViewModel.userId != userId) await _profileViewModel.load(quietly: true);
    if (!mounted) return;
    switch (widget.diveInbox.take()) {
      case OpenCode(:final code):
        await openCode(context, _profileViewModel, code);
      case OpenBuddies():
        await openBuddies(context, _profileViewModel);
      case ImportDiveFile(:final path):
        setState(() => _index = 0);
        await importDiveFile(context, _profileViewModel, path);
      case OpenProposals():
        setState(() => _index = 0);
        await widget.diveBuddiesRepository.refreshQuietly();
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          DiveLogHomePage(viewModel: _profileViewModel),
          ProfileView(
            authRepository: widget.authRepository,
            profileRepository: widget.profileRepository,
            viewModel: _profileViewModel,
            pushRepository: widget.pushRepository,
            localeController: widget.localeController,
            isActive: _index == 1,
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant))),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: l10n.diveLogTabTitle,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: l10n.profileTabTitle,
            ),
          ],
        ),
      ),
    );
  }
}
