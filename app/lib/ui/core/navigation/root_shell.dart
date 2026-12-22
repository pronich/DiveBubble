import 'dart:async';

import 'package:centrifuge/centrifuge.dart' as centrifuge;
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
import '../../../data/services/realtime_service.dart';
import '../../../data/services/whats_new_store.dart';
import '../../../domain/whats_new.dart';
import '../../../l10n/app_localizations.dart';
import '../../features/buddies/dive_inbox.dart';
import '../../features/buddies/views/shared_dive_page.dart';
import '../../features/profile/views/dive_log_actions.dart';
import '../../features/buddies/views/buddy_actions.dart';
import '../../features/profile/view_models/profile_view_model.dart';
import '../auth/ensure_signed_in.dart';
import '../../features/profile/views/dive_log_home_page.dart';
import '../../features/profile/views/profile_view.dart';
import '../../features/profile/views/whats_new_sheet.dart';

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
    required this.realtimeService,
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
  final RealtimeService realtimeService;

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
    _profileViewModel.addListener(_watchDiver);
    widget.diveLogRepository.addListener(_offerWhatsNew);
    // A link that opened the app arrived before this screen existed.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openInbox());
  }

  @override
  void dispose() {
    widget.diveInbox.removeListener(_openInbox);
    _profileViewModel.removeListener(_watchDiver);
    widget.diveLogRepository.removeListener(_offerWhatsNew);
    unawaited(_unwatchDiver());
    super.dispose();
  }

  String? _watchedDiver;
  centrifuge.Subscription? _diverChannel;
  StreamSubscription<centrifuge.PublicationEvent>? _diverEvents;

  /// A buddy linking a dive, suggesting one or answering a request refreshes this phone straight away.
  Future<void> _watchDiver() async {
    final userId = _profileViewModel.userId;
    if (userId == _watchedDiver) return;
    await _unwatchDiver();
    _watchedDiver = userId;
    if (userId == null) return;
    try {
      final channel = await widget.realtimeService.subscribe('diver:#$userId');
      if (_watchedDiver != userId || !mounted) return widget.realtimeService.unsubscribe(channel);
      _diverChannel = channel;
      _diverEvents = channel.publication.listen((_) {
        _profileViewModel.load(quietly: true);
        widget.diveBuddiesRepository.refreshQuietly();
      });
    } catch (e) {
      // Without it the log still refreshes on pull and on return to the app.
      debugPrint('realtime: could not watch the dive log: $e');
    }
  }

  Future<void> _unwatchDiver() async {
    _watchedDiver = null;
    await _diverEvents?.cancel();
    _diverEvents = null;
    final channel = _diverChannel;
    _diverChannel = null;
    if (channel != null) await widget.realtimeService.unsubscribe(channel);
  }

  bool _offeringWhatsNew = false;

  /// Once per release, and only to divers with dives the update can improve: new installs never see it.
  Future<void> _offerWhatsNew() async {
    final news = whatsNewFor(widget.diveLogRepository.entries);
    if (news == null || _offeringWhatsNew || !mounted) return;
    _offeringWhatsNew = true;
    try {
      if (await WhatsNewStore.isSeen() || !mounted) return;
      // Not over another screen, such as the computer being read.
      if (ModalRoute.of(context)?.isCurrent != true) return;
      await WhatsNewStore.markSeen();
      if (!mounted) return;
      final action = await showWhatsNew(context, news);
      if (!mounted) return;
      setState(() => _index = 0);
      switch (action) {
        case WhatsNewAction.load:
          await openLoadDives(context, _profileViewModel);
        case WhatsNewAction.import:
          await openImport(context, _profileViewModel);
        case null:
          break;
      }
    } finally {
      _offeringWhatsNew = false;
    }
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
      case OpenProposals(:final entryId):
        setState(() => _index = 0);
        await widget.diveBuddiesRepository.refreshQuietly();
        final proposal = widget.diveBuddiesRepository.proposals.where((p) => p.dive.id == entryId).firstOrNull;
        if (proposal == null || !mounted) return;
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => SharedDivePage(viewModel: _profileViewModel, dive: proposal.dive, proposalId: proposal.id),
          ),
        );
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
