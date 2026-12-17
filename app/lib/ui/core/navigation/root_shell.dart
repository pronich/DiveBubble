import 'package:flutter/material.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../data/repositories/dive_log_repository.dart';
import '../../../data/repositories/gear_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/push_repository.dart';
import '../../../data/repositories/specialty_repository.dart';
import '../../../data/repositories/trip_repository.dart';
import '../../../data/services/locale_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../features/profile/view_models/profile_view_model.dart';
import '../../features/profile/views/dive_log_home_page.dart';
import '../../features/profile/views/profile_view.dart';

// Explore and Bubbles are deliberately not wired in here since the dive log pivot; their code stays, and invite links, pushes and shares still open a trip directly.
class RootShell extends StatefulWidget {
  const RootShell({
    super.key,
    required this.tripRepository,
    required this.chatRepository,
    required this.authRepository,
    required this.profileRepository,
    required this.specialtyRepository,
    required this.gearRepository,
    required this.diveLogRepository,
    required this.pushRepository,
    required this.localeController,
    required this.currentUserId,
  });

  final TripRepository tripRepository;
  final ChatRepository chatRepository;
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final SpecialtyRepository specialtyRepository;
  final GearRepository gearRepository;
  final DiveLogRepository diveLogRepository;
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
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          DiveLogHomePage(
            viewModel: _profileViewModel,
            isSignedIn: widget.currentUserId.isNotEmpty,
            authRepository: widget.authRepository,
            profileRepository: widget.profileRepository,
            pushRepository: widget.pushRepository,
            tripRepository: widget.tripRepository,
            chatRepository: widget.chatRepository,
          ),
          ProfileView(
            authRepository: widget.authRepository,
            profileRepository: widget.profileRepository,
            viewModel: _profileViewModel,
            tripRepository: widget.tripRepository,
            chatRepository: widget.chatRepository,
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
