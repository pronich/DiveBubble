// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'A simple dive log. Load dives from your computer and link them with your buddies.';

  @override
  String get diveIn => 'Dive in';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get signIn => 'Sign in';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get enterCodeSentToYou => 'Enter the code we sent you';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithEmail => 'Continue with email';

  @override
  String enterCodeSentTo(String email) {
    return 'Enter the code we sent to $email';
  }

  @override
  String get verify => 'Verify';

  @override
  String get useADifferentEmail => 'Use a different email';

  @override
  String get email => 'Email';

  @override
  String get sendCode => 'Send code';

  @override
  String get useADifferentSignInMethod => 'Use a different sign-in method';

  @override
  String get stayInTheLoop => 'Stay in the loop';

  @override
  String get pushPermissionBody =>
      'Get notified about new messages, trip changes, and who\'s joining your rides. You can turn this off anytime in Profile settings.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get notNow => 'Not now';

  @override
  String get addYourCertifications => 'Add your certifications';

  @override
  String get certificationsOnboardingBody =>
      'Your level shows other divers you\'re ready for a trip, and some trips require a minimum level to join. You can add or change this anytime from your profile.';

  @override
  String get level => 'Level';

  @override
  String get pleaseSelectALevel => 'Please select a level';

  @override
  String get selectLevel => 'Select level';

  @override
  String get agencyOptional => 'Agency (optional)';

  @override
  String get notSet => 'Not set';

  @override
  String get certificationNumberOptional => 'Certification number (optional)';

  @override
  String get saveAndContinue => 'Save and continue';

  @override
  String errorWithMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get you => 'You';

  @override
  String get diver => 'Diver';

  @override
  String get searchBubbles => 'Search Bubbles';

  @override
  String get noMatches => 'No matches.';

  @override
  String get share => 'Share';

  @override
  String get documentFallbackName => 'Document.pdf';

  @override
  String get copiedToClipboard => 'Copied';

  @override
  String get deleteThisMessageTitle => 'Delete this message?';

  @override
  String get deleteThisMessageBody =>
      'This cannot be undone — it will be removed for everyone in this Bubble.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'Could not delete message: $error';
  }

  @override
  String couldNotReact(String error) {
    return 'Could not react: $error';
  }

  @override
  String get reply => 'Reply';

  @override
  String get copyText => 'Copy text';

  @override
  String get report => 'Report';

  @override
  String get removeDocumentFirst => 'Remove the document first to add photos.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'Only $max attachments allowed per message.';
  }

  @override
  String get documentOnlyOnItsOwn => 'A document can only be sent on its own.';

  @override
  String get someFilesTooLarge => 'Some files are too large.';

  @override
  String couldNotSendAttachment(String error) {
    return 'Could not send attachment: $error';
  }

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get tripCancelledReadOnly =>
      'This trip has been cancelled — the chat is read-only.';

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get captionOptional => 'Caption (optional)';

  @override
  String get messageHint => 'Message';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count attachments';
  }

  @override
  String get photoLabel => '📷 Photo';

  @override
  String get videoLabel => '🎬 Video';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'New messages';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Report message';

  @override
  String get detailsOptional => 'Details (optional)';

  @override
  String get sendReport => 'Send report';

  @override
  String get reportSentThankYou => 'Report sent — thank you.';

  @override
  String couldNotSendReport(String error) {
    return 'Could not send report: $error';
  }

  @override
  String get thankYou => 'Thank you!';

  @override
  String get giveFeedback => 'Give feedback';

  @override
  String get howUsefulQuestion => 'How useful was DiveBubble for this trip?';

  @override
  String get whatDidHelpQuestion => 'What did DiveBubble help you with?';

  @override
  String get whatShouldImproveQuestion => 'What should we improve?';

  @override
  String get optionalHintText => 'Optional';

  @override
  String get canContactAboutFeedback =>
      'Can we contact you about your feedback?';

  @override
  String get submitFeedback => 'Submit feedback';

  @override
  String couldNotSendFeedback(String error) {
    return 'Could not send feedback: $error';
  }

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Harassment';

  @override
  String get reportReasonInappropriateContent => 'Inappropriate content';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get helpedWithTripInformation => 'Trip information';

  @override
  String get helpedWithChattingWithParticipants => 'Chatting with participants';

  @override
  String get helpedWithFindingTransport => 'Finding transport';

  @override
  String get helpedWithFindingBuddy => 'Finding Buddy';

  @override
  String get helpedWithNothingYet => 'Nothing yet';

  @override
  String couldNotSharePhoto(String error) {
    return 'Could not share photo: $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Could not share video: $error';
  }

  @override
  String get couldNotLoadVideo => 'Could not load video';

  @override
  String couldNotLoadMedia(String error) {
    return 'Could not load media: $error';
  }

  @override
  String get noPhotosOrVideosSharedYet => 'No photos or videos shared yet';

  @override
  String couldNotLoadFiles(String error) {
    return 'Could not load files: $error';
  }

  @override
  String get noFilesSharedYet => 'No files shared yet';

  @override
  String couldNotLoadLinks(String error) {
    return 'Could not load links: $error';
  }

  @override
  String get noLinksSharedYet => 'No links shared yet';

  @override
  String get shareToABubble => 'Share to a Bubble';

  @override
  String get noBubblesYet => 'No Bubbles yet';

  @override
  String get joinATripToShareInto =>
      'Join a trip to get a Bubble you can share into.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Dive Log';

  @override
  String get profileTabTitle => 'Profile';

  @override
  String get signInToSeeYourTrips => 'Sign in to see your trips';

  @override
  String get logInToViewTripsBody =>
      'Log in to view the trips you\'ve joined and their group chats.';

  @override
  String get startYourFirstBubble => 'Start your first Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Create a trip or join one with a code — chat, transport, and trip details all in one place.';

  @override
  String get createTrip => 'Create trip';

  @override
  String get joinTrip => 'Join trip';

  @override
  String get chatTabLabel => 'Chat';

  @override
  String get transportTabLabel => 'Transport';

  @override
  String get buddyTabLabel => 'Buddy';

  @override
  String get expensesTabLabel => 'Expenses';

  @override
  String get archive => 'Archive';

  @override
  String get unarchive => 'Unarchive';

  @override
  String get cancelTrip => 'Cancel trip';

  @override
  String get leave => 'Leave';

  @override
  String couldNotArchive(String error) {
    return 'Could not archive: $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'Could not unarchive: $error';
  }

  @override
  String get leaveBubbleTitle => 'Leave this Bubble?';

  @override
  String get leaveBubbleBody =>
      'You\'ll lose your spot and can rejoin later if there\'s room.';

  @override
  String couldNotLeave(String error) {
    return 'Could not leave: $error';
  }

  @override
  String get cancelTripTitle => 'Cancel this trip?';

  @override
  String get cancelTripBody =>
      'Every participant keeps the Bubble to see the chat history, but no one — including you — can send messages, join, or arrange transport anymore. This can\'t be undone.';

  @override
  String get neverMind => 'Never mind';

  @override
  String couldNotCancel(String error) {
    return 'Could not cancel: $error';
  }

  @override
  String get cancelledStatus => 'Cancelled';

  @override
  String get pastStatus => 'Past';

  @override
  String get activeStatus => 'Active';

  @override
  String get archivedChats => 'Archived Chats';

  @override
  String get noArchivedChats => 'No archived chats';

  @override
  String get archivedChatsEmptyBody =>
      'Bubbles you archive show up here — swipe or unarchive to bring one back.';

  @override
  String get typeOfferRide => 'Offering a ride';

  @override
  String get typeShareRental => 'Sharing a rental';

  @override
  String get carCancelledByOrganizer =>
      'This car was cancelled by the organizer.';

  @override
  String get noTransportWasArranged => 'No transport was arranged';

  @override
  String get beFirstToShareTransport => 'Be the first to share transport';

  @override
  String get tripCancelledSimple => 'This trip has been cancelled.';

  @override
  String get offerRideOrShareRental =>
      'Offer a ride or share a rental so others can join you.';

  @override
  String get addTransportInfo => 'Add transport info';

  @override
  String seatsTakenLabel(int joined, int total) {
    return '$joined of $total seats taken';
  }

  @override
  String get joinedStatus => 'Joined';

  @override
  String get fullStatus => 'Full';

  @override
  String get organizerLabel => 'Organizer';

  @override
  String get organizerYou => 'Organizer · You';

  @override
  String get joinedDivers => 'Joined divers';

  @override
  String get noOneHasJoinedYet => 'No one has joined yet';

  @override
  String get cancelCarOffer => 'Cancel car offer';

  @override
  String get leaveCar => 'Leave car';

  @override
  String get join => 'Join';

  @override
  String get seatsOptional => 'Seats (optional)';

  @override
  String get detailsTimePickupOptional =>
      'Details — time, pickup point (optional)';

  @override
  String get add => 'Add';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'This buddy group was cancelled by the organizer.';

  @override
  String get noBuddyRequestsWereMade => 'No buddy requests were made';

  @override
  String get beFirstToLookForBuddy => 'Be the first to look for a buddy';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Request a buddy so others can join you for this dive.';

  @override
  String get requestABuddy => 'Request a buddy';

  @override
  String get buddyRequestTitle => 'Buddy request';

  @override
  String divesCountLabel(int count) {
    return '$count dives';
  }

  @override
  String get creatorLabel => 'Creator';

  @override
  String get creatorYou => 'Creator · You';

  @override
  String get groupLabel => 'Group';

  @override
  String get cancelBuddyRequest => 'Cancel buddy request';

  @override
  String get leaveBuddyGroup => 'Leave buddy group';

  @override
  String get otherDiversWillSeeRequest =>
      'Other divers on this trip will see your request and can join you.';

  @override
  String get request => 'Request';

  @override
  String get about => 'About';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get gearLockerTitle => 'Gear locker';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total in Locker';
  }

  @override
  String get clearCacheTitle => 'Clear cache?';

  @override
  String get clearCacheBody =>
      'This removes downloaded photos and files from this device. Nothing is deleted from the trip chats themselves — files are simply re-downloaded next time you open them.';

  @override
  String get clear => 'Clear';

  @override
  String get cacheCleared => 'Cache cleared.';

  @override
  String couldNotClearCache(String error) {
    return 'Could not clear cache: $error';
  }

  @override
  String get storageTitle => 'Storage';

  @override
  String get clearCacheRow => 'Clear cache';

  @override
  String get clearCacheSubtitle =>
      'Removes downloaded chat photos and files from this device';

  @override
  String couldNotUnblock(String error) {
    return 'Could not unblock: $error';
  }

  @override
  String get blockedUsersTitle => 'Blocked users';

  @override
  String get noBlockedUsers => 'No blocked users.';

  @override
  String get unblock => 'Unblock';

  @override
  String get copyEmailAddress => 'Copy email address';

  @override
  String get emailAddressCopied => 'Email address copied';

  @override
  String get legalTitle => 'Legal';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get contactSupport => 'Contact support';

  @override
  String get addADive => 'Add a dive';

  @override
  String get updateLevelTitle => 'Update level';

  @override
  String get save => 'Save';

  @override
  String get addSpeciality => 'Add speciality';

  @override
  String get specialityName => 'Speciality name';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get pushNotificationsLabel => 'Push notifications';

  @override
  String get pushDisabledInSystemSettings =>
      'Disabled in system settings — enable DiveBubble notifications there first';

  @override
  String get tapToEnableNotifications => 'Tap to enable notifications';

  @override
  String get newMessagesTripUpdatesEtc => 'New messages, trip updates and more';

  @override
  String get verified => 'Verified';

  @override
  String get addCertificate => 'Add certificate';

  @override
  String get blockThisUserTitle => 'Block this user?';

  @override
  String get blockUserBody =>
      'You won\'t see their messages in shared trip chats anymore. You can undo this from Profile → Blocked users.';

  @override
  String get block => 'Block';

  @override
  String get blockUserTooltip => 'Block user';

  @override
  String get blockedManageBody => 'Blocked. Manage in Profile → Blocked users.';

  @override
  String couldNotBlockUser(String error) {
    return 'Could not block user: $error';
  }

  @override
  String get bioLabel => 'Bio';

  @override
  String get divesLabel => 'Dives';

  @override
  String get languagesLabel => 'Languages';

  @override
  String get memberSinceLabel => 'Member since';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get displayNameHelper =>
      'Shown to other divers instead of your real name';

  @override
  String get pleaseEnterDisplayName => 'Please enter a display name';

  @override
  String get locationLabel => 'Location';

  @override
  String get useCurrentLocationTooltip => 'Use current location';

  @override
  String get unloggedDivesLabel => 'Unlogged dives';

  @override
  String get unloggedDivesHelper =>
      'Dives you haven\'t added to your Dive Log — shown together with it as your total';

  @override
  String get allDivesAreLogged => 'All my dives are logged';

  @override
  String get selectLanguages => 'Select languages';

  @override
  String get zeroOutUnloggedDivesTitle => 'Zero out unlogged dives?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'This clears the number above to 0. Your Dive Log entries are untouched — this only affects the manually-entered count.';

  @override
  String get zeroOut => 'Zero out';

  @override
  String get editDiveTitle => 'Edit Dive';

  @override
  String get addDiveTitle => 'Add Dive';

  @override
  String get computerDataLockedNotice =>
      'Depth, time and temperature came from your dive computer and can\'t be changed here.';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get maxDepthLabel => 'Max depth';

  @override
  String get avgDepthLabel => 'Avg depth';

  @override
  String get durationLabel => 'Duration';

  @override
  String get minTemperatureLabel => 'Min temperature';

  @override
  String get minTempLabel => 'Min temp';

  @override
  String get maxTempLabel => 'Max temp';

  @override
  String get countryLabel => 'Country';

  @override
  String get diveSiteLabel => 'Dive site';

  @override
  String get notesLabel => 'Notes';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get deleteThisDiveTitle => 'Delete this dive?';

  @override
  String get cantBeUndone => 'This can\'t be undone.';

  @override
  String get gearEssentialSection => 'ESSENTIAL';

  @override
  String get gearAdditionalSection => 'ADDITIONAL';

  @override
  String get addItem => 'Add item';

  @override
  String get gearOwned => 'Owned';

  @override
  String get gearMissing => 'Missing';

  @override
  String get gearUsuallyRent => 'Usually rent';

  @override
  String get addItemSheetBody =>
      'For anything beyond the essentials — torch, action camera, buoy...';

  @override
  String get itemNameLabel => 'Item name';

  @override
  String get gearItemBoots => 'Boots';

  @override
  String get gearItemFins => 'Fins';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Wetsuit shorty 5mm';

  @override
  String get gearItemWetsuit5mm => 'Wetsuit 5mm';

  @override
  String get gearItemWetsuit7mm => 'Wetsuit 7mm';

  @override
  String get gearItemWetsuit9mm => 'Wetsuit 9mm';

  @override
  String get gearItemSemidrySuit => 'Semidry suit';

  @override
  String get gearItemDrySuit => 'Dry suit';

  @override
  String get gearItemHelmet => 'Helmet';

  @override
  String get gearItemGloves => 'Gloves';

  @override
  String get gearItemRegulator => 'Regulator';

  @override
  String get gearItemComputer => 'Computer';

  @override
  String get gearItemMask => 'Mask';

  @override
  String get shareToBubble => 'Share to Bubble';

  @override
  String get sourceLabel => 'Source';

  @override
  String get importedValue => 'Imported';

  @override
  String get manualValue => 'Manual';

  @override
  String diveOnDate(String date) {
    return 'Dive on $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get sharedToBubble => 'Shared to Bubble';

  @override
  String couldNotShare(String error) {
    return 'Could not share: $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'You haven\'t joined any Bubbles yet.';

  @override
  String selectedCountLabel(int count) {
    return '$count selected';
  }

  @override
  String get noDivesLoggedYet => 'No dives logged yet';

  @override
  String get addDiveOrImportBody =>
      'Add a dive by hand, or import a dive log file.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count dives?',
      one: 'Delete $count dive?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Could not delete $count dives: $error',
      one: 'Could not delete $count dive: $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'Could not delete: $error';
  }

  @override
  String get addADiveManually => 'Add a dive manually';

  @override
  String get importADiveLogFile => 'Import a dive log file';

  @override
  String get importFormatsSubtitle =>
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV or a Diving Log 6 export';

  @override
  String get csvColumnFormatTitle => 'CSV column format';

  @override
  String get csvColumnFormatBody =>
      'First row must be a header with these column names (any order, only \"date\" is required):\n\ndate (YYYY-MM-DD)\ntime (HH:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Got it';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives imported',
      one: '$count dive imported',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new dives imported, $skipped already logged',
      one: '$count new dive imported, $skipped already logged',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'Could not import: $error';
  }

  @override
  String get unknownError => 'unknown error';

  @override
  String get updateUnloggedCountPromptBody =>
      'If some of these were already counted in your profile, update it in Edit Profile.';

  @override
  String get editProfileAction => 'Edit Profile';

  @override
  String get depthLabel => 'Depth';

  @override
  String get temperatureLabel => 'Temperature';

  @override
  String get dragToInspectHint => 'Drag over the chart';

  @override
  String get analyzeChartAction => 'Analyze';

  @override
  String get depthAxisLegend => 'Depth, m';

  @override
  String get decoStopLegend => 'Deco stop';

  @override
  String get chartGridToggle => 'Grid';

  @override
  String get chartZoomHint =>
      'Pinch to zoom, move with two fingers, double-tap to reset';

  @override
  String get done => 'Done';

  @override
  String get searchLanguages => 'Search languages';

  @override
  String get languageSettingsTitle => 'Language';

  @override
  String get guest => 'Guest';

  @override
  String get certificationsSectionTitle => 'Certifications';

  @override
  String get update => 'Update';

  @override
  String get specialtiesSectionTitle => 'Specialties';

  @override
  String get gearSectionTitle => 'Gear';

  @override
  String get couldNotUploadPhoto => 'Could not upload photo';

  @override
  String get couldNotRemovePhoto => 'Could not remove photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get diveOut => 'Dive out';

  @override
  String get deleteAccountTitle => 'Delete account?';

  @override
  String get deleteAccountBody =>
      'This permanently anonymizes your account and cancels any trips you organize. This can\'t be undone.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'Could not delete account: $error';
  }

  @override
  String get deleteAccountRow => 'Delete account';

  @override
  String get noExpensesYet => 'No expenses yet';

  @override
  String get logSharedCostBody =>
      'Log a shared cost so everyone knows what they owe.';

  @override
  String get addExpenseCta => 'Add expense';

  @override
  String get addExpenseTitle => 'Add Expense';

  @override
  String get editExpenseTitle => 'Edit Expense';

  @override
  String get allSettledUp => 'All settled up';

  @override
  String get allSettledUpPeriod => 'All settled up.';

  @override
  String youAreOwedAmount(String amount) {
    return 'You are owed $amount';
  }

  @override
  String youOweAmount(String amount) {
    return 'You owe $amount';
  }

  @override
  String youOweName(String name) {
    return 'You owe $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name owes you';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Paid by $name · $date';
  }

  @override
  String get balanceTitle => 'Balance';

  @override
  String get markSettled => 'Mark settled';

  @override
  String couldNotSettle(String error) {
    return 'Could not settle: $error';
  }

  @override
  String get titleFieldLabel => 'Title';

  @override
  String get amountLabel => 'Amount';

  @override
  String get paidByLabel => 'Paid by';

  @override
  String get splitEqual => 'Equal';

  @override
  String get splitShares => 'Shares';

  @override
  String get splitExact => 'Exact';

  @override
  String get splitBetweenLabel => 'Split between';

  @override
  String get fullyAssigned => 'Fully assigned';

  @override
  String remainingToAssign(String amount) {
    return 'Remaining to assign: $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Fill in a title, an amount, and at least one participant.';

  @override
  String get enterExactAmountForEveryone =>
      'Enter an exact amount for everyone selected.';

  @override
  String get exactAmountsMustAddUp => 'Exact amounts must add up to the total.';

  @override
  String get deleteExpenseTitle => 'Delete this expense?';

  @override
  String get deleteExpenseBody =>
      'This removes it from the balance for everyone. This can\'t be undone.';

  @override
  String get editTripTitle => 'Edit trip';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Upload up to $max photos.';
  }

  @override
  String get titleIsRequired => 'Title is required';

  @override
  String get locationIsRequired => 'Location is required';

  @override
  String get dateIsRequired => 'Date is required';

  @override
  String get meetingTimeLabel => 'Meeting time';

  @override
  String get meetingTimeIsRequired => 'Meeting time is required';

  @override
  String get endDateOptionalLabel => 'End date (optional, multi-day trips)';

  @override
  String get meetingPointOptionalLabel => 'Meeting point (optional)';

  @override
  String get descriptionOptionalLabel => 'Description (optional)';

  @override
  String get requiredLevelLabel => 'Required level';

  @override
  String get openToAll => 'Open to all';

  @override
  String get minDepthMLabel => 'Min depth (m)';

  @override
  String get maxDepthMLabel => 'Max depth (m)';

  @override
  String get minDivesLabel => 'Min dives';

  @override
  String get maxDivesLabel => 'Max dives';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Only $max photos allowed per trip';
  }

  @override
  String get selectADate => 'Select a date';

  @override
  String get selectATime => 'Select a time';

  @override
  String get enterBookingCodeTitle => 'Enter booking code';

  @override
  String get bookingCodeDialogBody =>
      'Booked a dive-center trip on their own site? Enter the code they gave you to join its Bubble here.';

  @override
  String get bookingCodeLabel => 'Booking code';

  @override
  String get bookingCodeHint => 'e.g. 8XK2NPQ4';

  @override
  String get managePhotos => 'Manage photos';

  @override
  String get editButtonLabel => 'Edit';

  @override
  String get peopleTabLabel => 'People';

  @override
  String get mediaTabLabel => 'Media';

  @override
  String get filesTabLabel => 'Files';

  @override
  String get linksTabLabel => 'Links';

  @override
  String get meetingPointSectionLabel => 'MEETING POINT';

  @override
  String get aboutThisDive => 'About this dive';

  @override
  String get levelSectionLabel => 'LEVEL';

  @override
  String get depthSectionLabel => 'DEPTH';

  @override
  String get divesSectionLabel => 'DIVES';

  @override
  String get durationSectionLabel => 'DURATION';

  @override
  String depthExactMeters(int value) {
    return '$value m';
  }

  @override
  String depthRangeMeters(int min, int max) {
    return '$min–$max m';
  }

  @override
  String depthUpToMeters(int max) {
    return 'Up to $max m';
  }

  @override
  String depthMinPlusMeters(int min) {
    return '$min+ m';
  }

  @override
  String diveCountExactPlural(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dives',
      one: '$n dive',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max dives';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'Up to $max dives';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return '$min+ dives';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Dive center';

  @override
  String get bookNowLabel => 'Book now';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Book now — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'I have a booking code';

  @override
  String get privateTripAskOrganizer =>
      'This is a private trip — ask the organizer for an invite code or link.';

  @override
  String get iHaveAnInviteCode => 'I have an invite code';

  @override
  String get inviteCodeSectionLabel => 'INVITE CODE';

  @override
  String get shareInviteTooltip => 'Share invite';

  @override
  String get shareInviteLink => 'Share invite link';

  @override
  String get copyInviteLink => 'Copy invite link';

  @override
  String get copyBookingCode => 'Copy booking code';

  @override
  String get unmute => 'Unmute';

  @override
  String get mute => 'Mute';

  @override
  String get tripCancelledSnackbar => 'Trip cancelled';

  @override
  String get diveInToBubble => 'Dive in to Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people joined',
      one: '$count person joined',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people out of $max joined',
      one: '$count person out of $max joined',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Agency';

  @override
  String get websiteLabel => 'Website';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get emailLabel => 'Email';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (System default)';
  }

  @override
  String get chooseYourLanguageTitle => 'Choose your language';

  @override
  String get chooseYourLanguageBody =>
      'You can always change this later in Profile settings.';

  @override
  String get loadDivesAction => 'Load';

  @override
  String get recordDiveAction => 'Record';

  @override
  String get recentDivesTitle => 'Recent dives';

  @override
  String get seeAllAction => 'All';

  @override
  String get allDivesTitle => 'All dives';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dives',
      one: 'dive',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'countries',
      one: 'country',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'under water';

  @override
  String get deepestLabel => 'max depth';

  @override
  String hoursShort(int count) {
    return '$count h';
  }

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get retry => 'Try again';

  @override
  String diveNumberTitle(int number) {
    return 'Dive #$number';
  }

  @override
  String metersShort(String value) {
    return '$value m';
  }

  @override
  String metersPerMinute(String value) {
    return '$value m/min';
  }

  @override
  String get avgDepthShort => 'Average';

  @override
  String get diveTimeLabel => 'Time';

  @override
  String get gasLabel => 'Gas';

  @override
  String get gasAir => 'Air';

  @override
  String get decoLabel => 'Deco';

  @override
  String get decoNone => 'No';

  @override
  String get ndlDecoTab => 'NDL / Deco';

  @override
  String ndlReadout(int minutes) {
    return 'NDL $minutes min';
  }

  @override
  String decoReadout(String depth) {
    return 'deco $depth';
  }

  @override
  String newDiveTitle(int number) {
    return 'New dive #$number';
  }

  @override
  String get startTimeLabel => 'Start';

  @override
  String get siteLabel => 'Site';

  @override
  String get recentSitesLabel => 'Recent sites';

  @override
  String get depthMetersLabel => 'Depth, m';

  @override
  String get diveTimeMinutesLabel => 'Time, min';

  @override
  String get minTempFieldLabel => 'Min. temp, °C';

  @override
  String get gasOther => 'Other';

  @override
  String get addPhotoAction => 'Photo';

  @override
  String get addBuddyAction => 'Buddy';

  @override
  String get buddiesTitle => 'Buddies';

  @override
  String get checkNumberError => 'Check this number';

  @override
  String get waitingToUpload => 'Saved on this phone, waiting to upload';

  @override
  String diveNotUploaded(String reason) {
    return 'Not uploaded: $reason';
  }

  @override
  String get offlineNotice =>
      'You\'re offline. New dives are saved on this phone.';

  @override
  String get chooseFromLibrary => 'Choose from library';

  @override
  String get takeAPhoto => 'Take a photo';

  @override
  String get recentBuddiesLabel => 'Recent dives';

  @override
  String get frequentBuddiesLabel => 'Most often';

  @override
  String get otherBuddiesLabel => 'Everyone else';

  @override
  String get searchOrAddBuddyHint => 'Search or add a name';

  @override
  String addBuddyNamed(String name) {
    return 'Add \"$name\"';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives',
      one: '$count dive',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Load dives';

  @override
  String get searchingComputerTitle => 'Looking for your computer';

  @override
  String get searchingComputerBody =>
      'Turn on Bluetooth on your Shearwater and keep it next to the phone';

  @override
  String get foundNearbyLabel => 'Found nearby';

  @override
  String get tapToLoad => 'Tap to load dives';

  @override
  String lastLoadedOn(String date) {
    return 'Last loaded $date';
  }

  @override
  String get anotherComputerTitle => 'Another computer';

  @override
  String get importFileAction => 'Import a file';

  @override
  String get computerNotFoundAction => 'It doesn\'t find my Shearwater';

  @override
  String get whatToCheck => 'What to check';

  @override
  String get cantSeeComputerTitle => 'Can\'t see your Shearwater';

  @override
  String get couldNotConnectComputerTitle => 'Couldn\'t connect';

  @override
  String get computerConnectionLostTitle => 'The connection was lost';

  @override
  String get bluetoothOffTitle => 'Bluetooth is off on this phone';

  @override
  String get bluetoothNotAllowedTitle => 'Bluetooth is not allowed';

  @override
  String get bluetoothNotSupportedTitle =>
      'This phone has no Bluetooth for dive computers';

  @override
  String get oneOfThreeHelps => 'One of these three usually helps';

  @override
  String get tipTurnOnTitle => 'Turn on Bluetooth in the computer\'s menu';

  @override
  String get tipTurnOnBody => 'It switches off by itself after a while';

  @override
  String get tipCloseAppsTitle => 'Close other dive apps';

  @override
  String get tipCloseAppsBody => 'The computer talks to one app at a time';

  @override
  String get tipAllowTitle => 'Check Bluetooth on the phone';

  @override
  String get tipAllowBody =>
      'It should be on and allowed for DiveBubble in the phone settings';

  @override
  String get openSettingsAction => 'Open settings';

  @override
  String get stillStuckTitle => 'Didn\'t work?';

  @override
  String get fromComputersAppBody => 'From your computer\'s own app';

  @override
  String get recordByHandAction => 'Record by hand';

  @override
  String get computerDataLaterBody => 'The computer\'s data can be added later';

  @override
  String get searchAgainAction => 'Search again';

  @override
  String connectingTo(String name) {
    return 'Connecting to $name';
  }

  @override
  String get readingDivesTitle => 'Reading dives';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives read',
      one: '$count dive read',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Keep the computer next to the phone. It takes about 10 seconds per dive.';

  @override
  String get firstLoadHint =>
      'Newest dives come first, so you can stop at any time.';

  @override
  String get stopReadingAction => 'Stop';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new dives',
      one: '$count new dive',
      zero: 'No new dives',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives to complete',
      one: '$count dive to complete',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog =>
      'The rest are already in your log, so we skip them';

  @override
  String get allDivesInLog =>
      'Everything on this computer is already in your log';

  @override
  String get readingStoppedNotice =>
      'You stopped before the end. This is what was read.';

  @override
  String get connectionLostNotice =>
      'The connection was lost. This is what was read, load again to get the rest.';

  @override
  String get inLogWithoutChart => 'In your log, but without a chart';

  @override
  String completesYourDive(int number) {
    return 'Adds to your dive No. $number';
  }

  @override
  String get completeDiveNote =>
      'We\'ll add the chart and the computer\'s data. Place, photo, buddies and notes stay yours.';

  @override
  String saveCount(int count) {
    return 'Save: $count';
  }

  @override
  String get checkAllDivesAction => 'Check all dives on the computer';

  @override
  String get divesSavedTitle => 'Dives saved';

  @override
  String get whereDidYouDive =>
      'Where did you dive? You can also fill this in later.';

  @override
  String get siteNameHint => 'Name';

  @override
  String get qrPageTitle => 'Dived together';

  @override
  String get qrShowTab => 'Show QR';

  @override
  String get qrScanTab => 'Scan';

  @override
  String get qrOtherDive => 'Other';

  @override
  String get qrHint =>
      'One code for the whole group.\nWorks without internet too.';

  @override
  String get qrAlreadyInDive => 'Already in this dive';

  @override
  String get sendLinkAction => 'Send link';

  @override
  String get qrNoDivesYet =>
      'Log a dive first, then show its QR to your buddies.';

  @override
  String get qrScanPrompt => 'Point the camera at your buddy\'s QR';

  @override
  String get qrScanSubtitle => 'A dive or a profile QR works';

  @override
  String get qrNotOurs => 'This QR isn\'t from DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Allow camera access in Settings to scan a QR.';

  @override
  String get chooseDiveTitle => 'Choose a dive';

  @override
  String get diveFromBuddyTitle => 'Dive from a buddy';

  @override
  String sharesDiveWithYou(String name) {
    return '$name shares a dive with you';
  }

  @override
  String get looksLikeSameDive => 'Looks like the same dive';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Will become your dive #$number';
  }

  @override
  String get sharedDiveEditHint =>
      'You can adjust depth and time later: every diver has their own.';

  @override
  String get sharedDivePrivacy =>
      'People on the dive will see your profile and this dive: place, date, depth, time, chart and photo. Only you see your notes.';

  @override
  String linkDivesBody(String name) {
    return 'Your data won\'t change. $name gets a buddy request, and once it\'s accepted you appear in each other\'s buddies.';
  }

  @override
  String get compareYours => 'Yours';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Start';

  @override
  String get compareDepth => 'Depth';

  @override
  String get compareTime => 'Time';

  @override
  String get linkDivesAction => 'Link dives';

  @override
  String get differentDiveAction => 'It\'s a different dive';

  @override
  String get addToMyLogAction => 'Add to my log';

  @override
  String get declineAction => 'Decline';

  @override
  String get ownDiveScanned => 'That\'s your own dive.';

  @override
  String get ownProfileScanned => 'That\'s your own code.';

  @override
  String get diveAlreadyInLog => 'This dive is already linked in your log.';

  @override
  String couldNotOpenDive(String error) {
    return 'Couldn\'t open the dive: $error';
  }

  @override
  String get diveAddedFromBuddy => 'Dive added to your log';

  @override
  String get divesLinked => 'Dives linked';

  @override
  String buddyTaggedYou(String name) {
    return '$name tagged you on a dive';
  }

  @override
  String get viewAction => 'View';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buddy requests',
      one: '1 buddy request',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Buddies';

  @override
  String get addToListAction => 'Add';

  @override
  String wantsToBeBuddy(String name) {
    return '$name wants to add you as a buddy';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Request from $date';
  }

  @override
  String get acceptBuddyAction => 'Add';

  @override
  String get divedTogetherSection => 'Dived together';

  @override
  String get notDivedYetSection => 'Haven\'t dived together yet';

  @override
  String get namedBuddiesSection => 'Added by name';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives together',
      one: '1 dive together',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Invite';

  @override
  String inviteMessage(String link) {
    return 'Let\'s keep our dive logs in DiveBubble and link our dives. Add me as a buddy: $link';
  }

  @override
  String get noBuddiesYet => 'No buddies yet';

  @override
  String get noBuddiesBody =>
      'After a dive, show its QR to your buddies, or share your buddy code.';

  @override
  String get diverProfileTitle => 'Diver profile';

  @override
  String get notDivedTogetherYet => 'You haven\'t dived together yet';

  @override
  String get addBuddyStep1Title => 'You send a request';

  @override
  String addBuddyStep1Body(String name) {
    return '$name gets a notification';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name confirms';
  }

  @override
  String get addBuddyStep2Body => 'Then you see each other\'s profiles';

  @override
  String get addBuddyStep3Title => 'Dive and tag each other';

  @override
  String get addBuddyStep3Body => 'Pick from your list, no QR needed';

  @override
  String get logStaysClosed =>
      'Your log stays closed until each of you opens it.';

  @override
  String get addToBuddiesAction => 'Add to buddies';

  @override
  String get buddyRequestSent => 'Request sent';

  @override
  String buddyAdded(String name) {
    return '$name is in your buddies';
  }

  @override
  String get buddyCodeHint =>
      'Buddies add you with this QR.\nYou confirm every request.';

  @override
  String get scanBuddyQrAction => 'Scan a buddy\'s QR';

  @override
  String buddyCodeShareText(String link) {
    return 'Add me as a buddy on DiveBubble: $link';
  }

  @override
  String diveShareText(String link) {
    return 'Our dive in DiveBubble: $link';
  }

  @override
  String get removeBuddyAction => 'Remove from buddies';

  @override
  String removeBuddyConfirm(String name) {
    return 'Remove $name from your buddies? Dives you linked stay linked.';
  }

  @override
  String get leaveDiveAction => 'Leave this dive';

  @override
  String get leaveDiveConfirm =>
      'The dive stays in your log, but it won\'t be linked to your buddies\' entries any more.';

  @override
  String get yourBuddiesLabel => 'Your buddies';

  @override
  String get getsDiveSuggested => 'Gets the dive suggested';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
      zero: 'Nobody yet',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours h';
  }

  @override
  String showAllCount(int count) {
    return 'Show all $count';
  }

  @override
  String get suggestedLabel => 'Suggested';

  @override
  String get showProfileAction => 'Show profile';

  @override
  String get addLevelRow => 'Add your level';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'Nothing added yet',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Who sees what';

  @override
  String get privacyRowSubtitle => 'Profile, log and name in links';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsRowSubtitle => 'Language, notifications, account';

  @override
  String get privacyProfileSection => 'My profile by link';

  @override
  String get privacyBuddiesOption => 'Buddies';

  @override
  String get privacyProfileBuddiesHint =>
      'The page shows only your name; buddies see your profile in the app';

  @override
  String get privacyAnyoneWithLink => 'Anyone with the link';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Your profile and dive stats on the page. Handy for showing a dive center';

  @override
  String get privacyLogSection => 'My log';

  @override
  String get privacyOnlyMe => 'Only me';

  @override
  String get privacyOnlyMeHint => 'Buddies see only the dives you did together';

  @override
  String get privacyLogBuddiesHint => 'All my dives, without notes';

  @override
  String get linkNameLabel => 'Name in links';

  @override
  String get linkNameHint =>
      'People you give a link or a QR see it in a browser. A nickname works too.';

  @override
  String get couldNotSave =>
      'Couldn\'t save. Check the connection and try again.';

  @override
  String get openInBrowserTitle => 'Open in a browser';

  @override
  String get openInBrowserSubtitle => 'To show your profile to a dive center';

  @override
  String get browserShowsTitle => 'What a browser shows';

  @override
  String get browserShowsProfile =>
      'Name from links, city, languages, level, certifications, dive count, max depth and last dive date. Your log and certificate numbers stay hidden.';

  @override
  String get browserShowsName =>
      'Only the name from links and an invitation to install the app.';

  @override
  String get seeHowItLooks => 'See how it looks';

  @override
  String buddyLogSection(String name) {
    return '$name\'s log';
  }

  @override
  String get shareDiveTitle => 'Share dive';

  @override
  String get shareCardPhoto => 'Photo';

  @override
  String get shareCardChart => 'Chart';

  @override
  String get buddyNamesOnCard => 'Buddy names on the card';

  @override
  String get hiddenByDefault => 'Hidden by default';

  @override
  String get shareImageAction => 'Share image';

  @override
  String get divedTogetherShowQr => 'Dived together? Show QR';

  @override
  String get cardDepthLabel => 'depth';

  @override
  String get cardTimeLabel => 'time';

  @override
  String get cardWaterLabel => 'water';

  @override
  String cardTogether(String names) {
    return 'Together: $names';
  }

  @override
  String get garminImportTitle => 'Dives from a Garmin watch';

  @override
  String get garminImportBody =>
      'Open the dive on connect.garmin.com in a browser, click the gear icon and choose Export Original. Then import the downloaded file here, or share it to DiveBubble from your phone.';

  @override
  String get openSourceLicenses => 'Open source licenses';

  @override
  String get storedOnThisPhoneNotice => 'Stored only on this phone';

  @override
  String get signInToKeepReason =>
      'It\'s free. Dives on this phone move into your account.';

  @override
  String get signInToLinkReason =>
      'Linking dives with buddies needs an account. It\'s free, and dives on this phone move into it.';

  @override
  String get signInToImportReason =>
      'Importing a file needs an account. It\'s free, and dives on this phone move into it.';

  @override
  String get savedOnThisPhoneTitle => 'Saved on this phone';

  @override
  String get savedOnThisPhoneBody =>
      'Without an account your dives stay only here: they won\'t move to a new phone and are gone if you delete the app. Sign in to keep them in your account, it\'s free.';

  @override
  String get continueWithoutAccount => 'Continue without an account';

  @override
  String get anotherComputerBody =>
      'Bluetooth works with Shearwater for now. Tell us yours, so we know which to add next';

  @override
  String get tellComputerTitle => 'Which computer do you have?';

  @override
  String get tellComputerHint => 'e.g. Suunto D5';

  @override
  String get tellComputerThanks =>
      'Thanks! It helps us choose which computers to add next.';

  @override
  String get sendAction => 'Send';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives are only on this phone',
      one: '1 dive is only on this phone',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Your log stays on this phone';

  @override
  String get guestAccountBody =>
      'A free account keeps them safe when you change phones, and lets you link dives with buddies, show your QR and share your profile.';

  @override
  String get importNeedsConnection =>
      'No connection. Files are read on our server, so import needs the internet. Try again when you\'re online.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Sites in $country';
  }

  @override
  String get chooseDivesToLoadTitle => 'Which dives to load?';

  @override
  String get chooseDivesToLoadBody =>
      'New dives since the last load are ticked. Dives already in your log are marked.';

  @override
  String get inLogLabel => 'In log';

  @override
  String get updateChartLabel => 'Update chart';

  @override
  String get pickAllAction => 'Select all';

  @override
  String get pickNoneAction => 'Clear';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Load $count dives',
      one: 'Load $count dive',
      zero: 'Choose dives',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Other nitrox…';

  @override
  String get trimixAction => 'Trimix…';

  @override
  String get nitroxTitle => 'Nitrox';

  @override
  String get trimixTitle => 'Trimix';

  @override
  String get oxygenLabel => 'Oxygen';

  @override
  String get heliumLabel => 'Helium';

  @override
  String get nitroxRule => 'From 21 to 100%';

  @override
  String get trimixRule =>
      'Oxygen from 5%, helium from 1%, together up to 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Charts were added to $count dives already in your log',
      one: 'A chart was added to $count dive already in your log',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name leaves your buddies and can\'t send you requests or suggest dives. You can undo this in Blocked users.';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count specialties',
      one: '$count specialty',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'What\'s new';

  @override
  String get whatsNewBody =>
      'A new dive chart with more data from your computer. To get it for dives loaded earlier:';

  @override
  String get whatsNewLoadAgain => 'Load dives from your computer';

  @override
  String get whatsNewImportAgain => 'Import the file again';

  @override
  String get whatsNewNoDuplicates =>
      'Your dives won\'t be duplicated, their data will be updated.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dives updated',
      one: '$count dive updated',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Hide keyboard';
}
