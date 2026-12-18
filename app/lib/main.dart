import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:dive_computer/dive_computer.dart' show registerDiveComputerLicense;
import 'package:flutter/material.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import 'data/repositories/dive_buddies_repository.dart';
import 'data/services/dive_buddies_api_service.dart';
import 'domain/dive_links.dart';
import 'ui/features/buddies/dive_inbox.dart';
import 'ui/features/profile/views/dive_log_actions.dart' show isDiveFile;
import 'data/repositories/auth_repository.dart';
import 'data/repositories/buddy_repository.dart';
import 'data/repositories/chat_repository.dart';
import 'data/repositories/dive_center_repository.dart';
import 'data/repositories/dive_computer_repository.dart';
import 'data/repositories/dive_log_repository.dart';
import 'data/repositories/expense_repository.dart';
import 'data/repositories/gear_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/repositories/push_repository.dart';
import 'data/repositories/specialty_repository.dart';
import 'data/repositories/transport_repository.dart';
import 'data/repositories/trip_repository.dart';
import 'data/services/auth_api_service.dart';
import 'data/services/buddy_api_service.dart';
import 'data/services/chat_api_service.dart';
import 'data/services/dive_center_api_service.dart';
import 'data/services/dive_log_api_service.dart';
import 'data/services/expense_api_service.dart';
import 'data/services/gear_api_service.dart';
import 'data/services/local_store.dart';
import 'data/services/locale_controller.dart';
import 'data/services/profile_api_service.dart';
import 'data/services/push_api_service.dart';
import 'data/services/push_preferences.dart';
import 'data/services/realtime_service.dart';
import 'data/services/specialty_api_service.dart';
import 'data/services/token_storage_service.dart';
import 'data/services/transport_api_service.dart';
import 'data/services/trip_api_service.dart';
import 'l10n/app_localizations.dart';
import 'ui/core/auth/ensure_signed_in.dart';
import 'ui/core/navigation/root_shell.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/core/widgets/shared_media_classifier.dart';
import 'ui/features/chats/views/choose_bubble_page.dart';
import 'ui/features/chats/views/trip_conversation_page.dart';
import 'ui/features/onboarding/views/app_entry_gate.dart';
import 'ui/features/trips/view_models/trip_view_model.dart';
import 'ui/features/trips/views/trip_page.dart';

// `flutter run` with no --dart-define falls back to localhost, but a `--release` build falls back to the real production API instead, so a shipped build never silently points at localhost.
const _apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: kReleaseMode
      ? 'https://api.divebubble.io'
      : 'http://localhost:8080',
);
const _centrifugoWsUrl = String.fromEnvironment(
  'CENTRIFUGO_WS_URL',
  defaultValue: kReleaseMode
      ? 'wss://api.divebubble.io/connection/websocket'
      : 'ws://localhost:8000/connection/websocket',
);

// The backend accepts this alongside the older client id from before this migration (GOOGLE_SERVER_CLIENT_IDS) so already-shipped app builds keep working until they update.
const _googleIosClientId =
    '583379001701-1kncasa92pin9ib1laae9obn5t9mum14.apps.googleusercontent.com';
const _googleServerClientId =
    '583379001701-i0nsfpnl2l4c7cis0t1cbhl7i6kupk3s.apps.googleusercontent.com';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerDiveComputerLicense();
  await Firebase.initializeApp();
  await TokenStorageService().forgetPreviousInstall();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Lets a push notification tap push a route from outside any particular widget's BuildContext, since main.dart is the one place that already holds every repository.
  final _navigatorKey = GlobalKey<NavigatorState>();

  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  StreamSubscription<List<SharedMediaFile>>? _shareSubscription;

  late final _authRepository = AuthRepository(
    googleIosClientId: _googleIosClientId,
    googleServerClientId: _googleServerClientId,
    apiService: AuthApiService(baseUrl: _apiBaseUrl),
    tokenStorage: TokenStorageService(),
  );
  final _localStore = LocalStore();
  late final _tripRepository = TripRepository(
    service: TripApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _chatRepository = ChatRepository(
    service: ChatApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _transportRepository = TransportRepository(
    service: TransportApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _buddyRepository = BuddyRepository(
    service: BuddyApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _expenseRepository = ExpenseRepository(
    service: ExpenseApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _diveLogRepository = DiveLogRepository(
    service: DiveLogApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
    store: _localStore,
    currentUserId: _authRepository.currentUserId,
  );
  late final _diveBuddiesRepository = DiveBuddiesRepository(
    service: DiveBuddiesApiService(baseUrl: _apiBaseUrl, getAccessToken: _authRepository.getValidAccessToken),
  );
  final _diveInbox = DiveInbox();
  late final _diveComputerRepository = DiveComputerRepository(store: _localStore, diveLog: _diveLogRepository);
  late final _realtimeService = RealtimeService(
    wsUrl: _centrifugoWsUrl,
    getToken: _chatRepository.getRealtimeToken,
  );
  late final _profileRepository = ProfileRepository(
    store: _localStore,
    service: ProfileApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _specialtyRepository = SpecialtyRepository(
    service: SpecialtyApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _gearRepository = GearRepository(
    service: GearApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _diveCenterRepository = DiveCenterRepository(
    service: DiveCenterApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  late final _pushRepository = PushRepository(
    service: PushApiService(
      baseUrl: _apiBaseUrl,
      getAccessToken: _authRepository.getValidAccessToken,
    ),
  );
  final _localeController = LocaleController();

  @override
  void initState() {
    super.initState();
    _authRepository.addListener(_onAuthChanged);
    _setUpPushNotifications();
    _setUpDeepLinks();
    _setUpShareToApp();
    _localeController.load();
  }

  @override
  void dispose() {
    _authRepository.removeListener(_onAuthChanged);
    _linkSubscription?.cancel();
    _shareSubscription?.cancel();
    _localeController.dispose();
    super.dispose();
  }

  // uriLinkStream alone covers both cold start and warm launch (app_links' own documented pattern) — pairing it with getInitialLink too would double-handle the cold-start link.
  Future<void> _setUpDeepLinks() async {
    _linkSubscription = _appLinks.uriLinkStream.listen(
      _handleIncomingLink,
      onError: (e) => debugPrint('deep link: stream error: $e'),
    );
  }

  void _handleIncomingLink(Uri uri) {
    final code = DiveBubbleCode.parse(uri.toString());
    if (code != null) return _diveInbox.post(OpenCode(code));
    final segments = uri.pathSegments;
    if (segments.length == 2 && segments[0] == 'join') {
      _openTripFromInviteLink(segments[1]);
    }
  }

  Future<void> _openTripFromInviteLink(String code) async {
    try {
      final trip = await _tripRepository.resolveTripByCode(code);
      final currentUserId = await _authRepository.currentUserId() ?? '';
      await _navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => TripPage(
            viewModel: TripViewModel(
              repository: _tripRepository,
              authRepository: _authRepository,
              profileRepository: _profileRepository,
              pushRepository: _pushRepository,
              diveCenterRepository: _diveCenterRepository,
              tripId: trip.id,
              currentUserId: currentUserId,
            ),
            tripRepository: _tripRepository,
            chatRepository: _chatRepository,
            transportRepository: _transportRepository,
            buddyRepository: _buddyRepository,
            realtimeService: _realtimeService,
            diveCenterRepository: _diveCenterRepository,
            expenseRepository: _expenseRepository,
            entryCode: code,
          ),
        ),
      );
    } catch (e) {
      // Invalid/expired code, or offline — no trip to show, nothing useful to recover into.
      debugPrint('deep link: could not resolve invite code: $e');
    }
  }

  // Unlike app_links' single-stream pattern, this package needs getMediaStream (warm) plus getInitialMedia (cold start), paired with reset() so the cold-start share isn't redelivered through the stream too.
  Future<void> _setUpShareToApp() async {
    _shareSubscription = ReceiveSharingIntent.instance.getMediaStream().listen(
      _handleSharedMedia,
      onError: (e) => debugPrint('share: stream error: $e'),
    );
    try {
      final initial = await ReceiveSharingIntent.instance.getInitialMedia();
      if (initial.isNotEmpty) await _handleSharedMedia(initial);
      ReceiveSharingIntent.instance.reset();
    } catch (e) {
      debugPrint('share: could not read initial media: $e');
    }
  }

  Future<void> _handleSharedMedia(List<SharedMediaFile> files) async {
    if (files.isEmpty) return;
    // A dive log file goes to the log, not to a trip chat.
    final dive = files.where((f) => f.type == SharedMediaType.file && isDiveFile(f.path)).firstOrNull;
    if (dive != null) {
      _diveInbox.post(ImportDiveFile(dive.path));
      return;
    }
    final attachments = await classifySharedMedia(files);
    if (attachments.isEmpty) return;

    final context = _navigatorKey.currentContext;
    if (context == null) return;
    // Gated here rather than letting ChooseBubblePage's own trip fetch fail with an auth error, since picking a Bubble to share into requires an account.
    final userId = await ensureSignedIn(
      context,
      _authRepository,
      _profileRepository,
      _pushRepository,
    );
    if (userId == null || !context.mounted) return;

    await _navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (_) => ChooseBubblePage(
          attachments: attachments,
          tripRepository: _tripRepository,
          chatRepository: _chatRepository,
          transportRepository: _transportRepository,
          buddyRepository: _buddyRepository,
          realtimeService: _realtimeService,
          authRepository: _authRepository,
          profileRepository: _profileRepository,
          pushRepository: _pushRepository,
          diveCenterRepository: _diveCenterRepository,
          expenseRepository: _expenseRepository,
          currentUserId: userId,
        ),
      ),
    );
  }

  void _onAuthChanged() {
    _syncPushTokenIfAuthorized();
    _followSignedInDiver();
  }

  Future<void> _followSignedInDiver() async {
    final previous = _diveLogRepository.userId;
    await _diveLogRepository.open();
    if (_diveLogRepository.userId != previous) _diveBuddiesRepository.forget();
    if (previous != null && _diveLogRepository.userId != previous) await _profileRepository.forgetCached(previous);
  }

  Future<void> _setUpPushNotifications() async {
    // iOS shows a system banner for a foreground notification-payload message only if asked, otherwise it's silently swallowed.
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    FirebaseMessaging.instance.onTokenRefresh.listen(_registerToken);
    FirebaseMessaging.onMessageOpenedApp.listen(_openTripFromPush);
    // A push that launched the app from fully terminated doesn't fire onMessageOpenedApp — this is the cold-start equivalent of that same tap.
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) _openTripFromPush(initialMessage);

    // Covers a returning already-signed-in user, since no auth-change event fires on a silent token restore, only on an explicit sign-in.
    _syncPushTokenIfAuthorized();
  }

  // Deliberately passive — never calls requestPermission() (that only happens from LoginSheet's PushPermissionPage step); this just re-syncs the token for an already-decided diver.
  Future<void> _syncPushTokenIfAuthorized() async {
    if (await _authRepository.currentUserId() == null) return;
    // A sign-in/token-refresh event must never silently undo an explicit opt-out from NotificationsSettingsPage.
    if (!await PushPreferences.isEnabled()) return;

    try {
      final settings = await FirebaseMessaging.instance
          .getNotificationSettings();
      if (settings.authorizationStatus != AuthorizationStatus.authorized)
        return;

      // iOS-only: the APNS device token arrives from Apple asynchronously, so calling getToken() too early throws apns-token-not-set even when already authorized; poll briefly instead.
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        var apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        var attempts = 0;
        while (apnsToken == null && attempts < 10) {
          await Future.delayed(const Duration(milliseconds: 500));
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          attempts++;
        }
        if (apnsToken == null)
          return; // gave up — next app resume/token-refresh retries
      }

      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) await _registerToken(token);
    } catch (e) {
      // Best-effort — push setup must never crash the app it's supposed to be a nicety for.
      debugPrint('push: could not sync push token: $e');
    }
  }

  Future<void> _registerToken(String token) async {
    // A token-refresh event fires regardless of preference — must not silently re-enable push after an explicit opt-out.
    if (!await PushPreferences.isEnabled()) return;
    try {
      await _pushRepository.registerToken(
        token: token,
        platform: defaultTargetPlatform == TargetPlatform.android
            ? 'android'
            : 'ios',
      );
    } catch (e) {
      // Best-effort — a failed registration just means this device misses pushes until the next retry, not worth surfacing to the diver.
      debugPrint('push: token registration failed: $e');
    }
  }

  Future<void> _openTripFromPush(RemoteMessage message) async {
    switch (message.data['type']) {
      case 'dive_proposal':
        return _diveInbox.post(OpenProposals(entryId: message.data['entryId']));
      case 'dive_buddy_request':
        return _diveInbox.post(const OpenBuddies());
    }
    final tripId = message.data['tripId'];
    if (tripId == null) return;

    try {
      final trip = await _tripRepository.getTrip(tripId);
      final currentUserId = await _authRepository.currentUserId() ?? '';
      _tripRepository.markRead(trip.id).catchError((_) {});
      await _navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => TripConversationPage.forTrip(
            trip: trip,
            currentUserId: currentUserId,
            tripRepository: _tripRepository,
            chatRepository: _chatRepository,
            transportRepository: _transportRepository,
            buddyRepository: _buddyRepository,
            realtimeService: _realtimeService,
            authRepository: _authRepository,
            profileRepository: _profileRepository,
            pushRepository: _pushRepository,
            diveCenterRepository: _diveCenterRepository,
            expenseRepository: _expenseRepository,
            initialTabIndex: _tabIndexForChatScope(message.data['chatScope']),
          ),
        ),
      );
    } catch (e) {
      // Best-effort — a failed deep-link means the tap does nothing rather than crashing; the diver can still find the trip from Bubbles directly.
      debugPrint('push: could not open trip from notification: $e');
    }
  }

  // Matches the "chatScope" data field set backend-side; an absent or unrecognized value falls back to the main Chat tab.
  int _tabIndexForChatScope(String? scope) {
    switch (scope) {
      case 'transport':
        return 1;
      case 'buddy':
        return 2;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _localeController,
      builder: (context, _) => MaterialApp(
        navigatorKey: _navigatorKey,
        title: 'DiveBubble',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        debugShowCheckedModeBanner: false,
        locale: _localeController.value,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AppEntryGate(
          authRepository: _authRepository,
          profileRepository: _profileRepository,
          pushRepository: _pushRepository,
          localeController: _localeController,
          rootShellBuilder: (context, currentUserId) => RootShell(
            authRepository: _authRepository,
            profileRepository: _profileRepository,
            specialtyRepository: _specialtyRepository,
            gearRepository: _gearRepository,
            diveLogRepository: _diveLogRepository,
            diveComputerRepository: _diveComputerRepository,
            diveBuddiesRepository: _diveBuddiesRepository,
            diveInbox: _diveInbox,
            pushRepository: _pushRepository,
            localeController: _localeController,
            currentUserId: currentUserId,
            realtimeService: _realtimeService,
          ),
        ),
      ),
    );
  }
}
