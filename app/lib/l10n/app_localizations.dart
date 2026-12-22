import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ru'),
    Locale('sv'),
  ];

  /// The application's name, shown as the OS task-switcher/home-screen label. Not user-visible in-app UI — kept here mainly to prove the gen-l10n pipeline end to end before the real string-extraction pass (see the translations plan).
  ///
  /// In en, this message translates to:
  /// **'DiveBubble'**
  String get appTitle;

  /// Tagline on the intro screen and the About page.
  ///
  /// In en, this message translates to:
  /// **'A simple dive log. Load dives from your computer and link them with your buddies.'**
  String get introSubtitle;

  /// Primary CTA button that opens the sign-in sheet — used on the intro screen and the guest Profile tab.
  ///
  /// In en, this message translates to:
  /// **'Dive in'**
  String get diveIn;

  /// Secondary button to skip an optional onboarding step (intro screen, certifications onboarding).
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// Title of the sign-in bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// Validation error shown when the diver taps 'Send code' with an empty email field.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// Validation error shown when the diver taps 'Verify' with an empty code field.
  ///
  /// In en, this message translates to:
  /// **'Enter the code we sent you'**
  String get enterCodeSentToYou;

  /// Sign-in button.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Sign-in button, iOS only.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// Sign-in button that reveals the email/OTP form.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get continueWithEmail;

  /// Prompt shown above the OTP code field, naming the address the code was sent to.
  ///
  /// In en, this message translates to:
  /// **'Enter the code we sent to {email}'**
  String enterCodeSentTo(String email);

  /// Button that submits the email OTP code.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// Button that backs out of the OTP-code step to re-enter the email address.
  ///
  /// In en, this message translates to:
  /// **'Use a different email'**
  String get useADifferentEmail;

  /// Label of the email text field in the sign-in sheet.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Button that requests an email OTP code.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// Button that backs out of the email form to the Google/Apple/email choice.
  ///
  /// In en, this message translates to:
  /// **'Use a different sign-in method'**
  String get useADifferentSignInMethod;

  /// Headline on the push-notification permission onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Stay in the loop'**
  String get stayInTheLoop;

  /// Body copy on the push-notification permission onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Get notified about new messages, trip changes, and who\'s joining your rides. You can turn this off anytime in Profile settings.'**
  String get pushPermissionBody;

  /// Generic 'Continue' button, e.g. on the push-permission onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Button to decline an optional permission request during onboarding (push notifications).
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// Headline on the certifications onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Add your certifications'**
  String get addYourCertifications;

  /// Body copy on the certifications onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Your level shows other divers you\'re ready for a trip, and some trips require a minimum level to join. You can add or change this anytime from your profile.'**
  String get certificationsOnboardingBody;

  /// Label of the certification level dropdown.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// Validation error shown when saving certifications without picking a level.
  ///
  /// In en, this message translates to:
  /// **'Please select a level'**
  String get pleaseSelectALevel;

  /// Placeholder hint text in the certification level dropdown.
  ///
  /// In en, this message translates to:
  /// **'Select level'**
  String get selectLevel;

  /// Label of the certification agency dropdown.
  ///
  /// In en, this message translates to:
  /// **'Agency (optional)'**
  String get agencyOptional;

  /// Placeholder value meaning no certification agency was chosen.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// Label of the certification number text field.
  ///
  /// In en, this message translates to:
  /// **'Certification number (optional)'**
  String get certificationNumberOptional;

  /// Button that saves the certifications onboarding step.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get saveAndContinue;

  /// Generic inline error display, reused across many screens.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithMessage(String error);

  /// Generic Cancel button/action, reused across confirmation dialogs.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Generic Delete action, reused for the message context-menu item and its confirmation dialog button.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Fallback sender name used when referring to the current user themselves (e.g. 'Replying to You').
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// Fallback display name for a participant with no profile name set.
  ///
  /// In en, this message translates to:
  /// **'Diver'**
  String get diver;

  /// Search field hint text on My Trips and Choose Bubble screens.
  ///
  /// In en, this message translates to:
  /// **'Search Bubbles'**
  String get searchBubbles;

  /// Shown when a Bubbles search query has no results.
  ///
  /// In en, this message translates to:
  /// **'No matches.'**
  String get noMatches;

  /// Tooltip on the share button in the photo/video attachment preview screens.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// Placeholder filename shown when a PDF attachment has no filename of its own.
  ///
  /// In en, this message translates to:
  /// **'Document.pdf'**
  String get documentFallbackName;

  /// Snackbar shown after copying a message's text.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copiedToClipboard;

  /// Title of the delete-message confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete this message?'**
  String get deleteThisMessageTitle;

  /// Body of the delete-message confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone — it will be removed for everyone in this Bubble.'**
  String get deleteThisMessageBody;

  /// Snackbar shown when deleting a message fails.
  ///
  /// In en, this message translates to:
  /// **'Could not delete message: {error}'**
  String couldNotDeleteMessage(String error);

  /// Snackbar shown when adding/removing a reaction fails.
  ///
  /// In en, this message translates to:
  /// **'Could not react: {error}'**
  String couldNotReact(String error);

  /// Message context-menu action.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// Message context-menu action.
  ///
  /// In en, this message translates to:
  /// **'Copy text'**
  String get copyText;

  /// Message context-menu action that opens the report sheet.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// Snackbar shown when trying to add a photo while a PDF is already staged in the composer.
  ///
  /// In en, this message translates to:
  /// **'Remove the document first to add photos.'**
  String get removeDocumentFirst;

  /// Snackbar shown when trying to attach more than the per-message attachment limit.
  ///
  /// In en, this message translates to:
  /// **'Only {max} attachments allowed per message.'**
  String onlyNAttachmentsAllowed(int max);

  /// Snackbar shown when trying to add a PDF alongside other pending attachments.
  ///
  /// In en, this message translates to:
  /// **'A document can only be sent on its own.'**
  String get documentOnlyOnItsOwn;

  /// Snackbar shown when one or more picked attachments exceed the size cap.
  ///
  /// In en, this message translates to:
  /// **'Some files are too large.'**
  String get someFilesTooLarge;

  /// Snackbar shown when uploading/sending an attachment fails.
  ///
  /// In en, this message translates to:
  /// **'Could not send attachment: {error}'**
  String couldNotSendAttachment(String error);

  /// Empty state for a Bubble's chat with no messages yet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// Banner shown above a disabled composer once the trip is cancelled.
  ///
  /// In en, this message translates to:
  /// **'This trip has been cancelled — the chat is read-only.'**
  String get tripCancelledReadOnly;

  /// Label above the composer's reply preview chip, naming who's being replied to.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String replyingTo(String name);

  /// Composer hint text when attachments are staged (the text field becomes a caption).
  ///
  /// In en, this message translates to:
  /// **'Caption (optional)'**
  String get captionOptional;

  /// Composer hint text for a plain text message (no attachments staged).
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageHint;

  /// Shown in place of a deleted message's body, and as its reply-preview text.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get messageDeleted;

  /// Reply-preview text for a message with multiple attachments and no text body.
  ///
  /// In en, this message translates to:
  /// **'📎 {count} attachments'**
  String attachmentsCountLabel(int count);

  /// Reply-preview text for a message that's a single photo with no text body.
  ///
  /// In en, this message translates to:
  /// **'📷 Photo'**
  String get photoLabel;

  /// Reply-preview text for a message that's a single video with no text body.
  ///
  /// In en, this message translates to:
  /// **'🎬 Video'**
  String get videoLabel;

  /// Reply-preview text for a message that's a single PDF with no text body.
  ///
  /// In en, this message translates to:
  /// **'📄 PDF'**
  String get pdfLabel;

  /// Pill button that appears when new messages arrived below the current scroll position.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get newMessages;

  /// Suffix appended to a sender's name when they're a product observer (e.g. 'Nikolai | Product Observer').
  ///
  /// In en, this message translates to:
  /// **'Product Observer'**
  String get productObserver;

  /// Title of the report-message sheet.
  ///
  /// In en, this message translates to:
  /// **'Report message'**
  String get reportMessageTitle;

  /// Label of the free-text details field on the report-message sheet.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get detailsOptional;

  /// Button that submits the report-message sheet.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get sendReport;

  /// Snackbar shown after successfully reporting a message.
  ///
  /// In en, this message translates to:
  /// **'Report sent — thank you.'**
  String get reportSentThankYou;

  /// Snackbar shown when reporting a message fails.
  ///
  /// In en, this message translates to:
  /// **'Could not send report: {error}'**
  String couldNotSendReport(String error);

  /// Shown after feedback is submitted, both as a chip on the prompt and a snackbar.
  ///
  /// In en, this message translates to:
  /// **'Thank you!'**
  String get thankYou;

  /// Button on a trip-feedback prompt system message.
  ///
  /// In en, this message translates to:
  /// **'Give feedback'**
  String get giveFeedback;

  /// Star-rating question on the feedback sheet.
  ///
  /// In en, this message translates to:
  /// **'How useful was DiveBubble for this trip?'**
  String get howUsefulQuestion;

  /// Checklist question on the feedback sheet.
  ///
  /// In en, this message translates to:
  /// **'What did DiveBubble help you with?'**
  String get whatDidHelpQuestion;

  /// Free-text question on the feedback sheet.
  ///
  /// In en, this message translates to:
  /// **'What should we improve?'**
  String get whatShouldImproveQuestion;

  /// Hint text of the feedback sheet's free-text comment field.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalHintText;

  /// Checkbox label on the feedback sheet.
  ///
  /// In en, this message translates to:
  /// **'Can we contact you about your feedback?'**
  String get canContactAboutFeedback;

  /// Button that submits the feedback sheet.
  ///
  /// In en, this message translates to:
  /// **'Submit feedback'**
  String get submitFeedback;

  /// Snackbar shown when submitting feedback fails.
  ///
  /// In en, this message translates to:
  /// **'Could not send feedback: {error}'**
  String couldNotSendFeedback(String error);

  /// Report-message reason choice label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// Report-message reason choice label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get reportReasonHarassment;

  /// Report-message reason choice label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get reportReasonInappropriateContent;

  /// Report-message reason choice label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportReasonOther;

  /// Feedback 'what helped' checklist option label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Trip information'**
  String get helpedWithTripInformation;

  /// Feedback 'what helped' checklist option label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Chatting with participants'**
  String get helpedWithChattingWithParticipants;

  /// Feedback 'what helped' checklist option label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Finding transport'**
  String get helpedWithFindingTransport;

  /// Feedback 'what helped' checklist option label (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Finding Buddy'**
  String get helpedWithFindingBuddy;

  /// Feedback 'what helped' checklist option label, exclusive with the others (the value sent to the backend stays the fixed English canonical string).
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get helpedWithNothingYet;

  /// Snackbar shown when sharing a photo attachment fails.
  ///
  /// In en, this message translates to:
  /// **'Could not share photo: {error}'**
  String couldNotSharePhoto(String error);

  /// Snackbar shown when sharing a video attachment fails.
  ///
  /// In en, this message translates to:
  /// **'Could not share video: {error}'**
  String couldNotShareVideo(String error);

  /// Shown in place of a video attachment that failed to load.
  ///
  /// In en, this message translates to:
  /// **'Could not load video'**
  String get couldNotLoadVideo;

  /// Shown when Bubble Info's Media tab fails to load.
  ///
  /// In en, this message translates to:
  /// **'Could not load media: {error}'**
  String couldNotLoadMedia(String error);

  /// Empty state for Bubble Info's Media tab.
  ///
  /// In en, this message translates to:
  /// **'No photos or videos shared yet'**
  String get noPhotosOrVideosSharedYet;

  /// Shown when Bubble Info's Files tab fails to load.
  ///
  /// In en, this message translates to:
  /// **'Could not load files: {error}'**
  String couldNotLoadFiles(String error);

  /// Empty state for Bubble Info's Files tab.
  ///
  /// In en, this message translates to:
  /// **'No files shared yet'**
  String get noFilesSharedYet;

  /// Shown when Bubble Info's Links tab fails to load.
  ///
  /// In en, this message translates to:
  /// **'Could not load links: {error}'**
  String couldNotLoadLinks(String error);

  /// Empty state for Bubble Info's Links tab.
  ///
  /// In en, this message translates to:
  /// **'No links shared yet'**
  String get noLinksSharedYet;

  /// Title of the Share-to-DiveBubble Bubble picker screen.
  ///
  /// In en, this message translates to:
  /// **'Share to a Bubble'**
  String get shareToABubble;

  /// Empty state on the Bubble picker when the diver has no joined trips.
  ///
  /// In en, this message translates to:
  /// **'No Bubbles yet'**
  String get noBubblesYet;

  /// Empty state subtitle on the Bubble picker.
  ///
  /// In en, this message translates to:
  /// **'Join a trip to get a Bubble you can share into.'**
  String get joinATripToShareInto;

  /// Bubbles bottom-nav tab label and My Trips screen title.
  ///
  /// In en, this message translates to:
  /// **'Bubbles'**
  String get bubblesTabTitle;

  /// Dive Log bottom-nav tab label.
  ///
  /// In en, this message translates to:
  /// **'Dive Log'**
  String get diveLogTabTitle;

  /// Profile bottom-nav tab label.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTabTitle;

  /// Empty-state title on My Trips when signed out.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your trips'**
  String get signInToSeeYourTrips;

  /// Empty-state subtitle on My Trips when signed out.
  ///
  /// In en, this message translates to:
  /// **'Log in to view the trips you\'ve joined and their group chats.'**
  String get logInToViewTripsBody;

  /// Empty-state title on My Trips when signed in with no trips yet.
  ///
  /// In en, this message translates to:
  /// **'Start your first Bubble'**
  String get startYourFirstBubble;

  /// Empty-state subtitle on My Trips when signed in with no trips yet.
  ///
  /// In en, this message translates to:
  /// **'Create a trip or join one with a code — chat, transport, and trip details all in one place.'**
  String get startYourFirstBubbleBody;

  /// Button on the My Trips header that opens trip creation.
  ///
  /// In en, this message translates to:
  /// **'Create trip'**
  String get createTrip;

  /// Button on the My Trips header that opens the join-by-code dialog.
  ///
  /// In en, this message translates to:
  /// **'Join trip'**
  String get joinTrip;

  /// Pill tab label inside a Bubble.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatTabLabel;

  /// Pill tab label inside a Bubble.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transportTabLabel;

  /// Pill tab label inside a Bubble.
  ///
  /// In en, this message translates to:
  /// **'Buddy'**
  String get buddyTabLabel;

  /// Pill tab label inside a Bubble.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesTabLabel;

  /// Long-press menu action on a Bubbles-list row.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// Long-press menu action on an archived Bubbles-list row.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get unarchive;

  /// Long-press menu action and confirmation-dialog button for cancelling a trip.
  ///
  /// In en, this message translates to:
  /// **'Cancel trip'**
  String get cancelTrip;

  /// Long-press menu action and confirmation-dialog button for leaving a trip.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// Snackbar shown when archiving a trip fails.
  ///
  /// In en, this message translates to:
  /// **'Could not archive: {error}'**
  String couldNotArchive(String error);

  /// Snackbar shown when unarchiving a trip fails.
  ///
  /// In en, this message translates to:
  /// **'Could not unarchive: {error}'**
  String couldNotUnarchive(String error);

  /// Title of the leave-trip confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Leave this Bubble?'**
  String get leaveBubbleTitle;

  /// Body of the leave-trip confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'You\'ll lose your spot and can rejoin later if there\'s room.'**
  String get leaveBubbleBody;

  /// Snackbar shown when leaving a trip fails.
  ///
  /// In en, this message translates to:
  /// **'Could not leave: {error}'**
  String couldNotLeave(String error);

  /// Title of the cancel-trip confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel this trip?'**
  String get cancelTripTitle;

  /// Body of the cancel-trip confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Every participant keeps the Bubble to see the chat history, but no one — including you — can send messages, join, or arrange transport anymore. This can\'t be undone.'**
  String get cancelTripBody;

  /// Dismiss button on the cancel-trip confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Never mind'**
  String get neverMind;

  /// Snackbar shown when cancelling a trip fails.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel: {error}'**
  String couldNotCancel(String error);

  /// Trip-row status pill.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelledStatus;

  /// Trip-row status pill.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get pastStatus;

  /// Trip-row status pill.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatus;

  /// Title of the Archived Chats screen, also shown on its pinned/reveal row in My Trips.
  ///
  /// In en, this message translates to:
  /// **'Archived Chats'**
  String get archivedChats;

  /// Empty-state title on the Archived Chats screen.
  ///
  /// In en, this message translates to:
  /// **'No archived chats'**
  String get noArchivedChats;

  /// Empty-state subtitle on the Archived Chats screen.
  ///
  /// In en, this message translates to:
  /// **'Bubbles you archive show up here — swipe or unarchive to bring one back.'**
  String get archivedChatsEmptyBody;

  /// Transport offer type label/choice-chip.
  ///
  /// In en, this message translates to:
  /// **'Offering a ride'**
  String get typeOfferRide;

  /// Transport offer type label/choice-chip.
  ///
  /// In en, this message translates to:
  /// **'Sharing a rental'**
  String get typeShareRental;

  /// Snackbar shown when the car you were viewing/in gets dissolved by its organizer.
  ///
  /// In en, this message translates to:
  /// **'This car was cancelled by the organizer.'**
  String get carCancelledByOrganizer;

  /// Empty-state title on the Transport tab of a cancelled trip.
  ///
  /// In en, this message translates to:
  /// **'No transport was arranged'**
  String get noTransportWasArranged;

  /// Empty-state title on the Transport tab with no offers yet.
  ///
  /// In en, this message translates to:
  /// **'Be the first to share transport'**
  String get beFirstToShareTransport;

  /// Empty-state subtitle on the Transport/Buddy tabs of a cancelled trip.
  ///
  /// In en, this message translates to:
  /// **'This trip has been cancelled.'**
  String get tripCancelledSimple;

  /// Empty-state subtitle on the Transport tab with no offers yet.
  ///
  /// In en, this message translates to:
  /// **'Offer a ride or share a rental so others can join you.'**
  String get offerRideOrShareRental;

  /// CTA button and add-offer sheet title on the Transport tab.
  ///
  /// In en, this message translates to:
  /// **'Add transport info'**
  String get addTransportInfo;

  /// Shown on a transport offer row when it specifies a seat count.
  ///
  /// In en, this message translates to:
  /// **'{joined} of {total} seats taken'**
  String seatsTakenLabel(int joined, int total);

  /// Status pill on a transport offer/buddy request row once the diver has joined it.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joinedStatus;

  /// Status pill on a transport offer/buddy request row once it has no room left.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get fullStatus;

  /// Fallback name and role label for a transport offer's creator.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get organizerLabel;

  /// Role label for a transport offer's creator when it's the current user.
  ///
  /// In en, this message translates to:
  /// **'Organizer · You'**
  String get organizerYou;

  /// Heading above the list of divers who joined a transport offer.
  ///
  /// In en, this message translates to:
  /// **'Joined divers'**
  String get joinedDivers;

  /// Empty state under a transport offer's or buddy request's joined-divers list.
  ///
  /// In en, this message translates to:
  /// **'No one has joined yet'**
  String get noOneHasJoinedYet;

  /// Button an organizer uses to dissolve their own transport offer.
  ///
  /// In en, this message translates to:
  /// **'Cancel car offer'**
  String get cancelCarOffer;

  /// Button a joiner uses to leave a transport offer.
  ///
  /// In en, this message translates to:
  /// **'Leave car'**
  String get leaveCar;

  /// Short join button on a transport offer/buddy request tile and detail sheet.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// Label of the seat-count field when adding a transport offer.
  ///
  /// In en, this message translates to:
  /// **'Seats (optional)'**
  String get seatsOptional;

  /// Label of the free-text details field when adding a transport offer.
  ///
  /// In en, this message translates to:
  /// **'Details — time, pickup point (optional)'**
  String get detailsTimePickupOptional;

  /// Submit button when adding a transport offer.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Snackbar shown when the buddy group you were viewing/in gets dissolved by its organizer.
  ///
  /// In en, this message translates to:
  /// **'This buddy group was cancelled by the organizer.'**
  String get buddyGroupCancelledByOrganizer;

  /// Empty-state title on the Buddy tab of a cancelled trip.
  ///
  /// In en, this message translates to:
  /// **'No buddy requests were made'**
  String get noBuddyRequestsWereMade;

  /// Empty-state title on the Buddy tab with no requests yet.
  ///
  /// In en, this message translates to:
  /// **'Be the first to look for a buddy'**
  String get beFirstToLookForBuddy;

  /// Empty-state subtitle on the Buddy tab with no requests yet.
  ///
  /// In en, this message translates to:
  /// **'Request a buddy so others can join you for this dive.'**
  String get requestBuddySoOthersCanJoin;

  /// CTA button and add-request sheet title on the Buddy tab.
  ///
  /// In en, this message translates to:
  /// **'Request a buddy'**
  String get requestABuddy;

  /// Header text on the buddy-request detail sheet.
  ///
  /// In en, this message translates to:
  /// **'Buddy request'**
  String get buddyRequestTitle;

  /// Shown next to a buddy request creator's certification level.
  ///
  /// In en, this message translates to:
  /// **'{count} dives'**
  String divesCountLabel(int count);

  /// Role label for a buddy request's creator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get creatorLabel;

  /// Role label for a buddy request's creator when it's the current user.
  ///
  /// In en, this message translates to:
  /// **'Creator · You'**
  String get creatorYou;

  /// Heading above the list of divers who joined a buddy request.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get groupLabel;

  /// Button a creator uses to dissolve their own buddy request.
  ///
  /// In en, this message translates to:
  /// **'Cancel buddy request'**
  String get cancelBuddyRequest;

  /// Button a joiner uses to leave a buddy group.
  ///
  /// In en, this message translates to:
  /// **'Leave buddy group'**
  String get leaveBuddyGroup;

  /// Body text on the add-buddy-request confirmation sheet.
  ///
  /// In en, this message translates to:
  /// **'Other divers on this trip will see your request and can join you.'**
  String get otherDiversWillSeeRequest;

  /// Submit button when creating a buddy request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// About page title and Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// App version shown at the bottom of the About page.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// Gear Locker page title, and the summary card's own label on Profile.
  ///
  /// In en, this message translates to:
  /// **'Gear locker'**
  String get gearLockerTitle;

  /// Gear summary card subtitle.
  ///
  /// In en, this message translates to:
  /// **'{owned}/{total} in Locker'**
  String ownedOfTotalInLocker(int owned, int total);

  /// Storage settings confirmation dialog title.
  ///
  /// In en, this message translates to:
  /// **'Clear cache?'**
  String get clearCacheTitle;

  /// Storage settings confirmation dialog body.
  ///
  /// In en, this message translates to:
  /// **'This removes downloaded photos and files from this device. Nothing is deleted from the trip chats themselves — files are simply re-downloaded next time you open them.'**
  String get clearCacheBody;

  /// Confirm button on the clear-cache dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Snackbar shown after successfully clearing the attachment cache.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared.'**
  String get cacheCleared;

  /// Snackbar shown when clearing the attachment cache fails.
  ///
  /// In en, this message translates to:
  /// **'Could not clear cache: {error}'**
  String couldNotClearCache(String error);

  /// Storage settings page title and Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storageTitle;

  /// Storage settings list tile title.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get clearCacheRow;

  /// Storage settings list tile subtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes downloaded chat photos and files from this device'**
  String get clearCacheSubtitle;

  /// Snackbar shown when unblocking a user fails.
  ///
  /// In en, this message translates to:
  /// **'Could not unblock: {error}'**
  String couldNotUnblock(String error);

  /// Blocked Users page title and Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get blockedUsersTitle;

  /// Empty state on the Blocked Users page.
  ///
  /// In en, this message translates to:
  /// **'No blocked users.'**
  String get noBlockedUsers;

  /// Button next to a blocked user's name.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// Option in the contact-support picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Copy email address'**
  String get copyEmailAddress;

  /// Snackbar after copying the support email address.
  ///
  /// In en, this message translates to:
  /// **'Email address copied'**
  String get emailAddressCopied;

  /// Legal page title and Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalTitle;

  /// Legal page list item.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// Legal page list item.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Legal page list item.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// CTA on the empty Dive Log deck teaser and the Dive Log list's empty state.
  ///
  /// In en, this message translates to:
  /// **'Add a dive'**
  String get addADive;

  /// Title of the sheet for changing certification level.
  ///
  /// In en, this message translates to:
  /// **'Update level'**
  String get updateLevelTitle;

  /// Generic Save button, e.g. on the update-level sheet.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Empty-state tile label and add-specialty sheet title.
  ///
  /// In en, this message translates to:
  /// **'Add speciality'**
  String get addSpeciality;

  /// Free-text field label shown when adding an 'Other' specialty.
  ///
  /// In en, this message translates to:
  /// **'Speciality name'**
  String get specialityName;

  /// Notifications settings page title and Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// Switch label on the notifications settings page.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotificationsLabel;

  /// Subtitle shown when push was denied at the OS level.
  ///
  /// In en, this message translates to:
  /// **'Disabled in system settings — enable DiveBubble notifications there first'**
  String get pushDisabledInSystemSettings;

  /// Subtitle shown when push permission hasn't been decided yet.
  ///
  /// In en, this message translates to:
  /// **'Tap to enable notifications'**
  String get tapToEnableNotifications;

  /// Default subtitle on the push-notifications switch.
  ///
  /// In en, this message translates to:
  /// **'New messages, trip updates and more'**
  String get newMessagesTripUpdatesEtc;

  /// Badge on a verified certification level or specialty card.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// Empty-state tile label, and the Level stat's own fallback CTA on Profile Overview.
  ///
  /// In en, this message translates to:
  /// **'Add certificate'**
  String get addCertificate;

  /// Confirmation dialog title on the diver ID card sheet.
  ///
  /// In en, this message translates to:
  /// **'Block this user?'**
  String get blockThisUserTitle;

  /// Confirmation dialog body on the diver ID card sheet.
  ///
  /// In en, this message translates to:
  /// **'You won\'t see their messages in shared trip chats anymore. You can undo this from Profile → Blocked users.'**
  String get blockUserBody;

  /// Destructive confirm button on the block-user dialog.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// Tooltip on the block icon button on the diver ID card sheet.
  ///
  /// In en, this message translates to:
  /// **'Block user'**
  String get blockUserTooltip;

  /// Snackbar shown after successfully blocking a user.
  ///
  /// In en, this message translates to:
  /// **'Blocked. Manage in Profile → Blocked users.'**
  String get blockedManageBody;

  /// Snackbar shown when blocking a user fails.
  ///
  /// In en, this message translates to:
  /// **'Could not block user: {error}'**
  String couldNotBlockUser(String error);

  /// Bio field label/section title, both on Edit Profile and Profile Overview.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bioLabel;

  /// Dive-count stat tile label on Profile Overview.
  ///
  /// In en, this message translates to:
  /// **'Dives'**
  String get divesLabel;

  /// Spoken-languages field label — profile info row, language picker page title, and edit-profile field.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languagesLabel;

  /// Profile info row label.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSinceLabel;

  /// Edit Profile page title and the button that opens it from Profile Overview.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileTitle;

  /// Edit Profile field label.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayNameLabel;

  /// Edit Profile field helper text.
  ///
  /// In en, this message translates to:
  /// **'Shown to other divers instead of your real name'**
  String get displayNameHelper;

  /// Edit Profile validation error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a display name'**
  String get pleaseEnterDisplayName;

  /// Location field/row label — Edit Profile field and Dive Log detail info row.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationLabel;

  /// Tooltip on the location auto-detect button on Edit Profile.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get useCurrentLocationTooltip;

  /// Edit Profile field label.
  ///
  /// In en, this message translates to:
  /// **'Unlogged dives'**
  String get unloggedDivesLabel;

  /// Edit Profile field helper text.
  ///
  /// In en, this message translates to:
  /// **'Dives you haven\'t added to your Dive Log — shown together with it as your total'**
  String get unloggedDivesHelper;

  /// Edit Profile switch label.
  ///
  /// In en, this message translates to:
  /// **'All my dives are logged'**
  String get allDivesAreLogged;

  /// Placeholder shown on Edit Profile's language field when none are picked.
  ///
  /// In en, this message translates to:
  /// **'Select languages'**
  String get selectLanguages;

  /// Confirmation dialog title on Edit Profile.
  ///
  /// In en, this message translates to:
  /// **'Zero out unlogged dives?'**
  String get zeroOutUnloggedDivesTitle;

  /// Confirmation dialog body on Edit Profile.
  ///
  /// In en, this message translates to:
  /// **'This clears the number above to 0. Your Dive Log entries are untouched — this only affects the manually-entered count.'**
  String get zeroOutUnloggedDivesBody;

  /// Confirm button on the zero-out-unlogged-dives dialog.
  ///
  /// In en, this message translates to:
  /// **'Zero out'**
  String get zeroOut;

  /// Page title when editing an existing dive log entry.
  ///
  /// In en, this message translates to:
  /// **'Edit Dive'**
  String get editDiveTitle;

  /// Page title and submit button when adding a new dive log entry.
  ///
  /// In en, this message translates to:
  /// **'Add Dive'**
  String get addDiveTitle;

  /// Note on top of the edit screen of an imported dive.
  ///
  /// In en, this message translates to:
  /// **'Depth, time and temperature came from your dive computer and can\'t be changed here.'**
  String get computerDataLockedNotice;

  /// Dive log entry field label.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// Dive log entry field label.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// Dive log entry field label and detail-page stat label.
  ///
  /// In en, this message translates to:
  /// **'Max depth'**
  String get maxDepthLabel;

  /// Dive log detail-page stat label.
  ///
  /// In en, this message translates to:
  /// **'Avg depth'**
  String get avgDepthLabel;

  /// Dive log entry field label and detail-page stat label.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// Dive log entry field label (full word, unlike the detail page's shorter 'Min temp').
  ///
  /// In en, this message translates to:
  /// **'Min temperature'**
  String get minTemperatureLabel;

  /// Dive log detail-page stat label (shortened form).
  ///
  /// In en, this message translates to:
  /// **'Min temp'**
  String get minTempLabel;

  /// Dive log detail-page stat label.
  ///
  /// In en, this message translates to:
  /// **'Max temp'**
  String get maxTempLabel;

  /// Dive log entry field label.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// Dive log entry field label.
  ///
  /// In en, this message translates to:
  /// **'Dive site'**
  String get diveSiteLabel;

  /// Dive log entry field label and detail-page section heading.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// Submit button when editing an existing dive log entry.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// Confirmation dialog title for deleting one dive log entry.
  ///
  /// In en, this message translates to:
  /// **'Delete this dive?'**
  String get deleteThisDiveTitle;

  /// Generic confirmation dialog body for an irreversible delete.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get cantBeUndone;

  /// Gear Locker section header.
  ///
  /// In en, this message translates to:
  /// **'ESSENTIAL'**
  String get gearEssentialSection;

  /// Gear Locker section header.
  ///
  /// In en, this message translates to:
  /// **'ADDITIONAL'**
  String get gearAdditionalSection;

  /// Gear Locker add-item button and sheet title.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// Gear status pill.
  ///
  /// In en, this message translates to:
  /// **'Owned'**
  String get gearOwned;

  /// Gear status pill.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get gearMissing;

  /// Gear status pill.
  ///
  /// In en, this message translates to:
  /// **'Usually rent'**
  String get gearUsuallyRent;

  /// Add-gear-item sheet body copy.
  ///
  /// In en, this message translates to:
  /// **'For anything beyond the essentials — torch, action camera, buoy...'**
  String get addItemSheetBody;

  /// Add-gear-item sheet field label.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get itemNameLabel;

  /// Essential gear item display label (matched by a stable English key server-side, safe to translate).
  ///
  /// In en, this message translates to:
  /// **'Boots'**
  String get gearItemBoots;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Fins'**
  String get gearItemFins;

  /// Essential gear item display label — a universal dive-industry acronym, kept as-is.
  ///
  /// In en, this message translates to:
  /// **'BCD'**
  String get gearItemBcd;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Wetsuit shorty 5mm'**
  String get gearItemWetsuitShorty5mm;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Wetsuit 5mm'**
  String get gearItemWetsuit5mm;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Wetsuit 7mm'**
  String get gearItemWetsuit7mm;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Wetsuit 9mm'**
  String get gearItemWetsuit9mm;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Semidry suit'**
  String get gearItemSemidrySuit;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Dry suit'**
  String get gearItemDrySuit;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Helmet'**
  String get gearItemHelmet;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Gloves'**
  String get gearItemGloves;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Regulator'**
  String get gearItemRegulator;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Computer'**
  String get gearItemComputer;

  /// Essential gear item display label.
  ///
  /// In en, this message translates to:
  /// **'Mask'**
  String get gearItemMask;

  /// Tooltip and sheet title for sharing a dive log entry into a Bubble chat.
  ///
  /// In en, this message translates to:
  /// **'Share to Bubble'**
  String get shareToBubble;

  /// Dive log detail info row label.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// Dive log detail 'Source' row value for an imported entry.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get importedValue;

  /// Dive log detail 'Source' row value for a manually-entered entry.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manualValue;

  /// First line of the dive-log-entry text shared into a Bubble chat.
  ///
  /// In en, this message translates to:
  /// **'Dive on {date}'**
  String diveOnDate(String date);

  /// Generic 'Label: value' line, used to compose the shared dive-log-entry text.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String labelColonValue(String label, String value);

  /// Snackbar shown after sharing a dive log entry into a Bubble chat.
  ///
  /// In en, this message translates to:
  /// **'Shared to Bubble'**
  String get sharedToBubble;

  /// Snackbar shown when sharing a dive log entry fails.
  ///
  /// In en, this message translates to:
  /// **'Could not share: {error}'**
  String couldNotShare(String error);

  /// Empty state on the share-to-Bubble sheet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t joined any Bubbles yet.'**
  String get haventJoinedAnyBubblesYet;

  /// AppBar title while multi-selecting dive log entries.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCountLabel(int count);

  /// Empty state title on the Dive Log list.
  ///
  /// In en, this message translates to:
  /// **'No dives logged yet'**
  String get noDivesLoggedYet;

  /// Empty state subtitle on the Dive Log list.
  ///
  /// In en, this message translates to:
  /// **'Add a dive by hand, or import a dive log file.'**
  String get addDiveOrImportBody;

  /// Confirmation dialog title for bulk-deleting selected dive log entries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete {count} dive?} other{Delete {count} dives?}}'**
  String deleteDivesConfirmTitle(int count);

  /// Snackbar shown when a bulk dive-log delete partially fails.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Could not delete {count} dive: {error}} other{Could not delete {count} dives: {error}}}'**
  String couldNotDeleteDivesError(int count, String error);

  /// Snackbar shown when a single dive-log swipe-delete fails.
  ///
  /// In en, this message translates to:
  /// **'Could not delete: {error}'**
  String couldNotDeleteWithError(String error);

  /// Add-dive choice sheet option.
  ///
  /// In en, this message translates to:
  /// **'Add a dive manually'**
  String get addADiveManually;

  /// Add-dive choice sheet option.
  ///
  /// In en, this message translates to:
  /// **'Import a dive log file'**
  String get importADiveLogFile;

  /// Add-dive choice sheet option subtitle.
  ///
  /// In en, this message translates to:
  /// **'Shearwater Cloud, Garmin (FIT), UDDF, CSV or a Diving Log 6 export'**
  String get importFormatsSubtitle;

  /// Add-dive choice sheet option and info dialog title.
  ///
  /// In en, this message translates to:
  /// **'CSV column format'**
  String get csvColumnFormatTitle;

  /// CSV import format info dialog body — the column names themselves are literal, required CSV headers and stay in English in every language.
  ///
  /// In en, this message translates to:
  /// **'First row must be a header with these column names (any order, only \"date\" is required):\n\ndate (YYYY-MM-DD)\ntime (HH:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes'**
  String get csvColumnFormatBody;

  /// Dismiss button on the CSV format info dialog.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// Snackbar after importing a dive log file with nothing skipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} dive imported} other{{count} dives imported}}'**
  String diveImportedSimple(int count);

  /// Snackbar after importing a dive log file where some entries were already logged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new dive imported, {skipped} already logged} other{{count} new dives imported, {skipped} already logged}}'**
  String diveImportedWithSkipped(int count, int skipped);

  /// Snackbar shown when importing a dive log file fails.
  ///
  /// In en, this message translates to:
  /// **'Could not import: {error}'**
  String couldNotImport(String error);

  /// Fallback error text when no specific message is available.
  ///
  /// In en, this message translates to:
  /// **'unknown error'**
  String get unknownError;

  /// Snackbar shown after logging the first dive log entry.
  ///
  /// In en, this message translates to:
  /// **'If some of these were already counted in your profile, update it in Edit Profile.'**
  String get updateUnloggedCountPromptBody;

  /// SnackBarAction label pointing to Edit Profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileAction;

  /// Dive profile chart section label.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get depthLabel;

  /// Dive profile chart section label.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperatureLabel;

  /// Dive profile chart hint shown before the diver touches it.
  ///
  /// In en, this message translates to:
  /// **'Drag over the chart'**
  String get dragToInspectHint;

  /// No description provided for @analyzeChartAction.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get analyzeChartAction;

  /// No description provided for @depthAxisLegend.
  ///
  /// In en, this message translates to:
  /// **'Depth, m'**
  String get depthAxisLegend;

  /// No description provided for @decoStopLegend.
  ///
  /// In en, this message translates to:
  /// **'Deco stop'**
  String get decoStopLegend;

  /// No description provided for @chartGridToggle.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get chartGridToggle;

  /// No description provided for @chartZoomHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom, move with two fingers, double-tap to reset'**
  String get chartZoomHint;

  /// Confirm button on the language picker page.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Search field hint on the spoken-languages picker page.
  ///
  /// In en, this message translates to:
  /// **'Search languages'**
  String get searchLanguages;

  /// App-language settings page title and its Profile settings row label.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSettingsTitle;

  /// Placeholder name shown on the signed-out Profile tab.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// Profile section heading.
  ///
  /// In en, this message translates to:
  /// **'Certifications'**
  String get certificationsSectionTitle;

  /// Button that opens the update-level sheet from Profile.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// Profile section heading.
  ///
  /// In en, this message translates to:
  /// **'Specialties'**
  String get specialtiesSectionTitle;

  /// Profile section heading.
  ///
  /// In en, this message translates to:
  /// **'Gear'**
  String get gearSectionTitle;

  /// Fallback snackbar text when uploading an avatar/certification/specialty photo fails without a specific message.
  ///
  /// In en, this message translates to:
  /// **'Could not upload photo'**
  String get couldNotUploadPhoto;

  /// Fallback snackbar text when removing the avatar fails without a specific message.
  ///
  /// In en, this message translates to:
  /// **'Could not remove photo'**
  String get couldNotRemovePhoto;

  /// Avatar options sheet action.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// Avatar options sheet action.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// Sign-out row label on Profile.
  ///
  /// In en, this message translates to:
  /// **'Dive out'**
  String get diveOut;

  /// Delete-account confirmation dialog title.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get deleteAccountTitle;

  /// Delete-account confirmation dialog body.
  ///
  /// In en, this message translates to:
  /// **'This permanently anonymizes your account and cancels any trips you organize. This can\'t be undone.'**
  String get deleteAccountBody;

  /// Snackbar shown when account deletion fails.
  ///
  /// In en, this message translates to:
  /// **'Could not delete account: {error}'**
  String couldNotDeleteAccount(String error);

  /// Delete-account row label on Profile.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountRow;

  /// Empty-state title on the Expenses tab.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet'**
  String get noExpensesYet;

  /// Empty-state subtitle on the Expenses tab with no expenses yet.
  ///
  /// In en, this message translates to:
  /// **'Log a shared cost so everyone knows what they owe.'**
  String get logSharedCostBody;

  /// Empty-state CTA button on the Expenses tab.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpenseCta;

  /// Add-expense page title and its submit button.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpenseTitle;

  /// Edit-expense page title.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get editExpenseTitle;

  /// Balance card label when the diver's net position is zero.
  ///
  /// In en, this message translates to:
  /// **'All settled up'**
  String get allSettledUp;

  /// Empty state inside the balance detail sheet once nothing is left to settle.
  ///
  /// In en, this message translates to:
  /// **'All settled up.'**
  String get allSettledUpPeriod;

  /// Balance card label when the trip owes the diver money.
  ///
  /// In en, this message translates to:
  /// **'You are owed {amount}'**
  String youAreOwedAmount(String amount);

  /// Balance card label when the diver owes the trip money.
  ///
  /// In en, this message translates to:
  /// **'You owe {amount}'**
  String youOweAmount(String amount);

  /// Balance detail sheet settlement row, when the diver is the one who owes.
  ///
  /// In en, this message translates to:
  /// **'You owe {name}'**
  String youOweName(String name);

  /// Balance detail sheet settlement row, when the other person owes the diver.
  ///
  /// In en, this message translates to:
  /// **'{name} owes you'**
  String nameOwesYou(String name);

  /// Expense row subtitle.
  ///
  /// In en, this message translates to:
  /// **'Paid by {name} · {date}'**
  String paidByAndDate(String name, String date);

  /// Balance detail sheet title.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balanceTitle;

  /// Button that records a suggested transfer as paid.
  ///
  /// In en, this message translates to:
  /// **'Mark settled'**
  String get markSettled;

  /// Snackbar shown when marking a settlement fails.
  ///
  /// In en, this message translates to:
  /// **'Could not settle: {error}'**
  String couldNotSettle(String error);

  /// Expense title field label.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleFieldLabel;

  /// Expense amount field label.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// Expense payer dropdown label.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paidByLabel;

  /// Expense split-type segmented button option (canonical backend value 'equal' is unaffected).
  ///
  /// In en, this message translates to:
  /// **'Equal'**
  String get splitEqual;

  /// Expense split-type segmented button option (canonical backend value 'shares' is unaffected).
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get splitShares;

  /// Expense split-type segmented button option (canonical backend value 'exact' is unaffected).
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get splitExact;

  /// Section label above the participant checklist on the add/edit expense page.
  ///
  /// In en, this message translates to:
  /// **'Split between'**
  String get splitBetweenLabel;

  /// Shown when an exact split's per-person amounts add up to the total.
  ///
  /// In en, this message translates to:
  /// **'Fully assigned'**
  String get fullyAssigned;

  /// Shown when an exact split's per-person amounts don't yet add up to the total.
  ///
  /// In en, this message translates to:
  /// **'Remaining to assign: {amount}'**
  String remainingToAssign(String amount);

  /// Validation error when saving an expense with missing required fields.
  ///
  /// In en, this message translates to:
  /// **'Fill in a title, an amount, and at least one participant.'**
  String get fillTitleAmountParticipant;

  /// Validation error for an incomplete exact split.
  ///
  /// In en, this message translates to:
  /// **'Enter an exact amount for everyone selected.'**
  String get enterExactAmountForEveryone;

  /// Validation error when an exact split's amounts don't sum to the expense total.
  ///
  /// In en, this message translates to:
  /// **'Exact amounts must add up to the total.'**
  String get exactAmountsMustAddUp;

  /// Delete-expense confirmation dialog title.
  ///
  /// In en, this message translates to:
  /// **'Delete this expense?'**
  String get deleteExpenseTitle;

  /// Delete-expense confirmation dialog body.
  ///
  /// In en, this message translates to:
  /// **'This removes it from the balance for everyone. This can\'t be undone.'**
  String get deleteExpenseBody;

  /// Create/Edit Trip page title when editing an existing trip.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get editTripTitle;

  /// Hint above the photo grid on trip creation.
  ///
  /// In en, this message translates to:
  /// **'Upload up to {max} photos.'**
  String uploadUpToNPhotos(int max);

  /// Trip creation validation error.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get titleIsRequired;

  /// Trip creation validation error.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get locationIsRequired;

  /// Trip creation validation error.
  ///
  /// In en, this message translates to:
  /// **'Date is required'**
  String get dateIsRequired;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Meeting time'**
  String get meetingTimeLabel;

  /// Trip creation validation error.
  ///
  /// In en, this message translates to:
  /// **'Meeting time is required'**
  String get meetingTimeIsRequired;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'End date (optional, multi-day trips)'**
  String get endDateOptionalLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Meeting point (optional)'**
  String get meetingPointOptionalLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptionalLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Required level'**
  String get requiredLevelLabel;

  /// Trip creation's 'no minimum certification level' option.
  ///
  /// In en, this message translates to:
  /// **'Open to all'**
  String get openToAll;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Min depth (m)'**
  String get minDepthMLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Max depth (m)'**
  String get maxDepthMLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Min dives'**
  String get minDivesLabel;

  /// Trip creation field label.
  ///
  /// In en, this message translates to:
  /// **'Max dives'**
  String get maxDivesLabel;

  /// Snackbar shown when picking more trip photos than the per-trip limit.
  ///
  /// In en, this message translates to:
  /// **'Only {max} photos allowed per trip'**
  String onlyNPhotosAllowed(int max);

  /// Placeholder on an unset date field.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get selectADate;

  /// Placeholder on an unset time field.
  ///
  /// In en, this message translates to:
  /// **'Select a time'**
  String get selectATime;

  /// Join-by-code dialog title.
  ///
  /// In en, this message translates to:
  /// **'Enter booking code'**
  String get enterBookingCodeTitle;

  /// Join-by-code dialog explanatory body.
  ///
  /// In en, this message translates to:
  /// **'Booked a dive-center trip on their own site? Enter the code they gave you to join its Bubble here.'**
  String get bookingCodeDialogBody;

  /// Join-by-code dialog field label.
  ///
  /// In en, this message translates to:
  /// **'Booking code'**
  String get bookingCodeLabel;

  /// Join-by-code dialog field hint text — kept as a Latin-alphanumeric example code in every locale, since real booking codes are generated in that same format regardless of app language.
  ///
  /// In en, this message translates to:
  /// **'e.g. 8XK2NPQ4'**
  String get bookingCodeHint;

  /// Photo hero pill and Manage Photos page title.
  ///
  /// In en, this message translates to:
  /// **'Manage photos'**
  String get managePhotos;

  /// Photo hero pill that opens Edit Trip, organizer-only.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editButtonLabel;

  /// Bubble Info tab label.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTabLabel;

  /// Bubble Info tab label.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get mediaTabLabel;

  /// Bubble Info tab label.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get filesTabLabel;

  /// Bubble Info tab label.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get linksTabLabel;

  /// All-caps section label on the trip info block.
  ///
  /// In en, this message translates to:
  /// **'MEETING POINT'**
  String get meetingPointSectionLabel;

  /// Trip description section heading.
  ///
  /// In en, this message translates to:
  /// **'About this dive'**
  String get aboutThisDive;

  /// All-caps info-tile label on the trip info grid.
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get levelSectionLabel;

  /// All-caps info-tile label on the trip info grid.
  ///
  /// In en, this message translates to:
  /// **'DEPTH'**
  String get depthSectionLabel;

  /// All-caps info-tile label on the trip info grid.
  ///
  /// In en, this message translates to:
  /// **'DIVES'**
  String get divesSectionLabel;

  /// All-caps info-tile label on the trip info grid.
  ///
  /// In en, this message translates to:
  /// **'DURATION'**
  String get durationSectionLabel;

  /// Trip depth info tile when min and max depth match.
  ///
  /// In en, this message translates to:
  /// **'{value} m'**
  String depthExactMeters(int value);

  /// Trip depth info tile for a min/max range.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} m'**
  String depthRangeMeters(int min, int max);

  /// Trip depth info tile when only a max depth is set.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} m'**
  String depthUpToMeters(int max);

  /// Trip depth info tile when only a min depth is set.
  ///
  /// In en, this message translates to:
  /// **'{min}+ m'**
  String depthMinPlusMeters(int min);

  /// Trip dive-count info tile when min and max dive count match.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} dive} other{{n} dives}}'**
  String diveCountExactPlural(int n);

  /// Trip dive-count info tile for a min/max range.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} dives'**
  String diveCountRangeDives(int min, int max);

  /// Trip dive-count info tile when only a max is set.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} dives'**
  String diveCountUpToDives(int max);

  /// Trip dive-count info tile when only a min is set.
  ///
  /// In en, this message translates to:
  /// **'{min}+ dives'**
  String diveCountMinPlusDives(int min);

  /// Trip duration info tile.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{{days} day} other{{days} days}}'**
  String durationDaysPlural(int days);

  /// Role label under a dive center's name — trip organizer card and dive center detail card.
  ///
  /// In en, this message translates to:
  /// **'Dive center'**
  String get diveCenterLabel;

  /// Button that opens a business trip's external booking URL, no price shown.
  ///
  /// In en, this message translates to:
  /// **'Book now'**
  String get bookNowLabel;

  /// Button that opens a business trip's external booking URL, with its price.
  ///
  /// In en, this message translates to:
  /// **'Book now — {price} {currency}'**
  String bookNowWithPrice(String price, String currency);

  /// Button that opens the join-by-code dialog from a business trip.
  ///
  /// In en, this message translates to:
  /// **'I have a booking code'**
  String get iHaveABookingCode;

  /// Explanatory text on a private trip a diver hasn't joined.
  ///
  /// In en, this message translates to:
  /// **'This is a private trip — ask the organizer for an invite code or link.'**
  String get privateTripAskOrganizer;

  /// Button that opens the join-by-code dialog from a private trip.
  ///
  /// In en, this message translates to:
  /// **'I have an invite code'**
  String get iHaveAnInviteCode;

  /// All-caps label above the organizer-only booking code.
  ///
  /// In en, this message translates to:
  /// **'INVITE CODE'**
  String get inviteCodeSectionLabel;

  /// Tooltip on the share-icon button next to the booking code.
  ///
  /// In en, this message translates to:
  /// **'Share invite'**
  String get shareInviteTooltip;

  /// Booking-code actions sheet option.
  ///
  /// In en, this message translates to:
  /// **'Share invite link'**
  String get shareInviteLink;

  /// Booking-code actions sheet option.
  ///
  /// In en, this message translates to:
  /// **'Copy invite link'**
  String get copyInviteLink;

  /// Booking-code actions sheet option.
  ///
  /// In en, this message translates to:
  /// **'Copy booking code'**
  String get copyBookingCode;

  /// Action pill on Bubble Info, when the Bubble is currently muted.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// Action pill on Bubble Info, when the Bubble is currently unmuted.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// Snackbar shown right after an organizer cancels their trip.
  ///
  /// In en, this message translates to:
  /// **'Trip cancelled'**
  String get tripCancelledSnackbar;

  /// Button on a joined trip's page that opens its Bubble chat.
  ///
  /// In en, this message translates to:
  /// **'Dive in to Bubble'**
  String get diveInToBubble;

  /// Participant count under the organizer card, trip has no seat cap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} person joined} other{{count} people joined}}'**
  String participantsJoinedPlural(int count);

  /// Participant count under the organizer card, trip has a seat cap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} person out of {max} joined} other{{count} people out of {max} joined}}'**
  String participantsJoinedOfMaxPlural(int count, int max);

  /// Dive center detail card info row label.
  ///
  /// In en, this message translates to:
  /// **'Agency'**
  String get agencyLabel;

  /// Dive center detail card info row label.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get websiteLabel;

  /// Dive center detail card info row label.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// Dive center detail card info row label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// Language picker's 'follow the device' option, naming which language that currently resolves to.
  ///
  /// In en, this message translates to:
  /// **'{name} (System default)'**
  String systemDefaultWithLanguage(String name);

  /// Onboarding language-selection step heading.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseYourLanguageTitle;

  /// Onboarding language-selection step body copy.
  ///
  /// In en, this message translates to:
  /// **'You can always change this later in Profile settings.'**
  String get chooseYourLanguageBody;

  /// Quick action on the Dive Log home: bring dives in from a file or dive computer.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get loadDivesAction;

  /// Quick action on the Dive Log home: add a dive by hand.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get recordDiveAction;

  /// Heading above the latest dives on the Dive Log home.
  ///
  /// In en, this message translates to:
  /// **'Recent dives'**
  String get recentDivesTitle;

  /// Opens the full dive list from the Dive Log home.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get seeAllAction;

  /// Title of the full dive list.
  ///
  /// In en, this message translates to:
  /// **'All dives'**
  String get allDivesTitle;

  /// Word shown next to the big dive count; the number itself is drawn separately.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{dive} other{dives}}'**
  String diveWordPlural(int count);

  /// Label under the number of countries on the Dive Log home.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{country} other{countries}}'**
  String countryWordPlural(int count);

  /// Label under the total dive time on the Dive Log home.
  ///
  /// In en, this message translates to:
  /// **'under water'**
  String get underWaterLabel;

  /// Label under the deepest dive on the Dive Log home.
  ///
  /// In en, this message translates to:
  /// **'max depth'**
  String get deepestLabel;

  /// Total dive time in hours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String hoursShort(int count);

  /// Dive time in minutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesShort(int count);

  /// Button that reloads after an error.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Caption above the dive site on the dive screen.
  ///
  /// In en, this message translates to:
  /// **'Dive #{number}'**
  String diveNumberTitle(int number);

  /// Depth with the number already formatted.
  ///
  /// In en, this message translates to:
  /// **'{value} m'**
  String metersShort(String value);

  /// Ascent or descent speed under the finger on the chart.
  ///
  /// In en, this message translates to:
  /// **'{value} m/min'**
  String metersPerMinute(String value);

  /// Metric label on the dive screen, next to max depth.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get avgDepthShort;

  /// Metric label for dive duration.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get diveTimeLabel;

  /// Metric label for the breathing gas.
  ///
  /// In en, this message translates to:
  /// **'Gas'**
  String get gasLabel;

  /// Breathing gas with 21% oxygen.
  ///
  /// In en, this message translates to:
  /// **'Air'**
  String get gasAir;

  /// Metric and chart label for decompression.
  ///
  /// In en, this message translates to:
  /// **'Deco'**
  String get decoLabel;

  /// Deco metric when the computer reported none.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get decoNone;

  /// Chart tab with no-deco time left and deco.
  ///
  /// In en, this message translates to:
  /// **'NDL / Deco'**
  String get ndlDecoTab;

  /// No-deco time left under the finger on the chart.
  ///
  /// In en, this message translates to:
  /// **'NDL {minutes} min'**
  String ndlReadout(int minutes);

  /// Current deco stop under the finger on the chart; depth includes its unit.
  ///
  /// In en, this message translates to:
  /// **'deco {depth}'**
  String decoReadout(String depth);

  /// Title of the screen for adding a dive by hand.
  ///
  /// In en, this message translates to:
  /// **'New dive #{number}'**
  String newDiveTitle(int number);

  /// Field label: the time the dive started.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startTimeLabel;

  /// Field label: name of the dive site.
  ///
  /// In en, this message translates to:
  /// **'Site'**
  String get siteLabel;

  /// Heading above site suggestions taken from the diver's own log.
  ///
  /// In en, this message translates to:
  /// **'Recent sites'**
  String get recentSitesLabel;

  /// Field label: maximum depth in metres.
  ///
  /// In en, this message translates to:
  /// **'Depth, m'**
  String get depthMetersLabel;

  /// Field label: dive duration in minutes.
  ///
  /// In en, this message translates to:
  /// **'Time, min'**
  String get diveTimeMinutesLabel;

  /// Field label: lowest water temperature.
  ///
  /// In en, this message translates to:
  /// **'Min. temp, °C'**
  String get minTempFieldLabel;

  /// Button that opens a list of other breathing gases.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get gasOther;

  /// Button that adds a photo to a dive.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get addPhotoAction;

  /// Button that adds a dive buddy by name.
  ///
  /// In en, this message translates to:
  /// **'Buddy'**
  String get addBuddyAction;

  /// Heading above the people who were on the dive.
  ///
  /// In en, this message translates to:
  /// **'Buddies'**
  String get buddiesTitle;

  /// Error under a depth, time or temperature field.
  ///
  /// In en, this message translates to:
  /// **'Check this number'**
  String get checkNumberError;

  /// Shown on a dive that the server does not have yet.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone, waiting to upload'**
  String get waitingToUpload;

  /// Shown on a dive the server refused; reason is an error message.
  ///
  /// In en, this message translates to:
  /// **'Not uploaded: {reason}'**
  String diveNotUploaded(String reason);

  /// Strip on the dive log home without a connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. New dives are saved on this phone.'**
  String get offlineNotice;

  /// Photo source option.
  ///
  /// In en, this message translates to:
  /// **'Choose from library'**
  String get chooseFromLibrary;

  /// Photo source option.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takeAPhoto;

  /// Heading above buddies from dives around the same date.
  ///
  /// In en, this message translates to:
  /// **'Recent dives'**
  String get recentBuddiesLabel;

  /// Heading above the buddies who appear in the log most.
  ///
  /// In en, this message translates to:
  /// **'Most often'**
  String get frequentBuddiesLabel;

  /// Heading above the remaining buddies, sorted by name.
  ///
  /// In en, this message translates to:
  /// **'Everyone else'**
  String get otherBuddiesLabel;

  /// Placeholder of the search field in the buddy picker.
  ///
  /// In en, this message translates to:
  /// **'Search or add a name'**
  String get searchOrAddBuddyHint;

  /// Row that adds a typed name that is not in the list yet.
  ///
  /// In en, this message translates to:
  /// **'Add \"{name}\"'**
  String addBuddyNamed(String name);

  /// How many logged dives were made with this buddy.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} dive} other{{count} dives}}'**
  String diveCountShort(int count);

  /// No description provided for @loadDivesTitle.
  ///
  /// In en, this message translates to:
  /// **'Load dives'**
  String get loadDivesTitle;

  /// No description provided for @searchingComputerTitle.
  ///
  /// In en, this message translates to:
  /// **'Looking for your computer'**
  String get searchingComputerTitle;

  /// No description provided for @searchingComputerBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth on your Shearwater and keep it next to the phone'**
  String get searchingComputerBody;

  /// No description provided for @foundNearbyLabel.
  ///
  /// In en, this message translates to:
  /// **'Found nearby'**
  String get foundNearbyLabel;

  /// No description provided for @tapToLoad.
  ///
  /// In en, this message translates to:
  /// **'Tap to load dives'**
  String get tapToLoad;

  /// No description provided for @lastLoadedOn.
  ///
  /// In en, this message translates to:
  /// **'Last loaded {date}'**
  String lastLoadedOn(String date);

  /// No description provided for @anotherComputerTitle.
  ///
  /// In en, this message translates to:
  /// **'Another computer'**
  String get anotherComputerTitle;

  /// No description provided for @importFileAction.
  ///
  /// In en, this message translates to:
  /// **'Import a file'**
  String get importFileAction;

  /// No description provided for @computerNotFoundAction.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t find my Shearwater'**
  String get computerNotFoundAction;

  /// No description provided for @whatToCheck.
  ///
  /// In en, this message translates to:
  /// **'What to check'**
  String get whatToCheck;

  /// No description provided for @cantSeeComputerTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t see your Shearwater'**
  String get cantSeeComputerTitle;

  /// No description provided for @couldNotConnectComputerTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect'**
  String get couldNotConnectComputerTitle;

  /// No description provided for @computerConnectionLostTitle.
  ///
  /// In en, this message translates to:
  /// **'The connection was lost'**
  String get computerConnectionLostTitle;

  /// No description provided for @bluetoothOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off on this phone'**
  String get bluetoothOffTitle;

  /// No description provided for @bluetoothNotAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is not allowed'**
  String get bluetoothNotAllowedTitle;

  /// No description provided for @bluetoothNotSupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'This phone has no Bluetooth for dive computers'**
  String get bluetoothNotSupportedTitle;

  /// No description provided for @oneOfThreeHelps.
  ///
  /// In en, this message translates to:
  /// **'One of these three usually helps'**
  String get oneOfThreeHelps;

  /// No description provided for @tipTurnOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth in the computer\'s menu'**
  String get tipTurnOnTitle;

  /// No description provided for @tipTurnOnBody.
  ///
  /// In en, this message translates to:
  /// **'It switches off by itself after a while'**
  String get tipTurnOnBody;

  /// No description provided for @tipCloseAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Close other dive apps'**
  String get tipCloseAppsTitle;

  /// No description provided for @tipCloseAppsBody.
  ///
  /// In en, this message translates to:
  /// **'The computer talks to one app at a time'**
  String get tipCloseAppsBody;

  /// No description provided for @tipAllowTitle.
  ///
  /// In en, this message translates to:
  /// **'Check Bluetooth on the phone'**
  String get tipAllowTitle;

  /// No description provided for @tipAllowBody.
  ///
  /// In en, this message translates to:
  /// **'It should be on and allowed for DiveBubble in the phone settings'**
  String get tipAllowBody;

  /// No description provided for @openSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettingsAction;

  /// No description provided for @stillStuckTitle.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t work?'**
  String get stillStuckTitle;

  /// No description provided for @fromComputersAppBody.
  ///
  /// In en, this message translates to:
  /// **'From your computer\'s own app'**
  String get fromComputersAppBody;

  /// No description provided for @recordByHandAction.
  ///
  /// In en, this message translates to:
  /// **'Record by hand'**
  String get recordByHandAction;

  /// No description provided for @computerDataLaterBody.
  ///
  /// In en, this message translates to:
  /// **'The computer\'s data can be added later'**
  String get computerDataLaterBody;

  /// No description provided for @searchAgainAction.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get searchAgainAction;

  /// No description provided for @connectingTo.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {name}'**
  String connectingTo(String name);

  /// No description provided for @readingDivesTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading dives'**
  String get readingDivesTitle;

  /// No description provided for @divesReadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} dive read} other{{count} dives read}}'**
  String divesReadCount(int count);

  /// No description provided for @keepComputerNear.
  ///
  /// In en, this message translates to:
  /// **'Keep the computer next to the phone. It takes about 10 seconds per dive.'**
  String get keepComputerNear;

  /// No description provided for @firstLoadHint.
  ///
  /// In en, this message translates to:
  /// **'Newest dives come first, so you can stop at any time.'**
  String get firstLoadHint;

  /// No description provided for @stopReadingAction.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopReadingAction;

  /// No description provided for @newDivesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new dives} one{{count} new dive} other{{count} new dives}}'**
  String newDivesCount(int count);

  /// No description provided for @divesToCompleteCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} dive to complete} other{{count} dives to complete}}'**
  String divesToCompleteCount(int count);

  /// No description provided for @restAlreadyInLog.
  ///
  /// In en, this message translates to:
  /// **'The rest are already in your log, so we skip them'**
  String get restAlreadyInLog;

  /// No description provided for @allDivesInLog.
  ///
  /// In en, this message translates to:
  /// **'Everything on this computer is already in your log'**
  String get allDivesInLog;

  /// No description provided for @readingStoppedNotice.
  ///
  /// In en, this message translates to:
  /// **'You stopped before the end. This is what was read.'**
  String get readingStoppedNotice;

  /// No description provided for @connectionLostNotice.
  ///
  /// In en, this message translates to:
  /// **'The connection was lost. This is what was read, load again to get the rest.'**
  String get connectionLostNotice;

  /// No description provided for @inLogWithoutChart.
  ///
  /// In en, this message translates to:
  /// **'In your log, but without a chart'**
  String get inLogWithoutChart;

  /// No description provided for @completesYourDive.
  ///
  /// In en, this message translates to:
  /// **'Adds to your dive No. {number}'**
  String completesYourDive(int number);

  /// No description provided for @completeDiveNote.
  ///
  /// In en, this message translates to:
  /// **'We\'ll add the chart and the computer\'s data. Place, photo, buddies and notes stay yours.'**
  String get completeDiveNote;

  /// No description provided for @saveCount.
  ///
  /// In en, this message translates to:
  /// **'Save: {count}'**
  String saveCount(int count);

  /// No description provided for @checkAllDivesAction.
  ///
  /// In en, this message translates to:
  /// **'Check all dives on the computer'**
  String get checkAllDivesAction;

  /// No description provided for @divesSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Dives saved'**
  String get divesSavedTitle;

  /// No description provided for @whereDidYouDive.
  ///
  /// In en, this message translates to:
  /// **'Where did you dive? You can also fill this in later.'**
  String get whereDidYouDive;

  /// No description provided for @siteNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get siteNameHint;

  /// Title of the QR screen for linking a dive with buddies.
  ///
  /// In en, this message translates to:
  /// **'Dived together'**
  String get qrPageTitle;

  /// Tab that shows the dive QR.
  ///
  /// In en, this message translates to:
  /// **'Show QR'**
  String get qrShowTab;

  /// Tab that opens the camera scanner.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get qrScanTab;

  /// Button to pick another dive for the QR.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get qrOtherDive;

  /// Under the dive QR.
  ///
  /// In en, this message translates to:
  /// **'One code for the whole group.\nWorks without internet too.'**
  String get qrHint;

  /// Heading over buddies linked to the dive.
  ///
  /// In en, this message translates to:
  /// **'Already in this dive'**
  String get qrAlreadyInDive;

  /// Shares the dive or profile link.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get sendLinkAction;

  /// QR screen with an empty log.
  ///
  /// In en, this message translates to:
  /// **'Log a dive first, then show its QR to your buddies.'**
  String get qrNoDivesYet;

  /// Scanner instruction.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at your buddy\'s QR'**
  String get qrScanPrompt;

  /// Scanner hint.
  ///
  /// In en, this message translates to:
  /// **'A dive or a profile QR works'**
  String get qrScanSubtitle;

  /// Scanned a foreign QR.
  ///
  /// In en, this message translates to:
  /// **'This QR isn\'t from DiveBubble'**
  String get qrNotOurs;

  /// Camera not available for the scanner.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in Settings to scan a QR.'**
  String get qrCameraUnavailable;

  /// Sheet title for picking the dive to show.
  ///
  /// In en, this message translates to:
  /// **'Choose a dive'**
  String get chooseDiveTitle;

  /// Title of the page for a scanned or suggested dive.
  ///
  /// In en, this message translates to:
  /// **'Dive from a buddy'**
  String get diveFromBuddyTitle;

  /// Header of a buddy dive not in the log yet.
  ///
  /// In en, this message translates to:
  /// **'{name} shares a dive with you'**
  String sharesDiveWithYou(String name);

  /// Header when a scanned dive matches one in the log.
  ///
  /// In en, this message translates to:
  /// **'Looks like the same dive'**
  String get looksLikeSameDive;

  /// Caption over a buddy dive about to be added.
  ///
  /// In en, this message translates to:
  /// **'Will become your dive #{number}'**
  String willBecomeDiveNumber(int number);

  /// Below a buddy dive about to be added.
  ///
  /// In en, this message translates to:
  /// **'You can adjust depth and time later: every diver has their own.'**
  String get sharedDiveEditHint;

  /// Privacy note when joining a dive.
  ///
  /// In en, this message translates to:
  /// **'People on the dive will see your profile and this dive: place, date, depth, time, chart and photo. Only you see your notes.'**
  String get sharedDivePrivacy;

  /// When linking two entries of one dive.
  ///
  /// In en, this message translates to:
  /// **'Your data won\'t change. {name} gets a buddy request, and once it\'s accepted you appear in each other\'s buddies.'**
  String linkDivesBody(String name);

  /// Column header: the diver's own values.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get compareYours;

  /// Column header: the buddy's values.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String compareTheirs(String name);

  /// Row: start time.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get compareStart;

  /// Row: max depth.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get compareDepth;

  /// Row: dive time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get compareTime;

  /// Joins the diver's entry to the buddy's dive.
  ///
  /// In en, this message translates to:
  /// **'Link dives'**
  String get linkDivesAction;

  /// Adds the buddy dive as a new entry instead.
  ///
  /// In en, this message translates to:
  /// **'It\'s a different dive'**
  String get differentDiveAction;

  /// Adds a buddy dive as the diver's entry.
  ///
  /// In en, this message translates to:
  /// **'Add to my log'**
  String get addToMyLogAction;

  /// Declines a request or suggestion.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineAction;

  /// Scanned own dive QR.
  ///
  /// In en, this message translates to:
  /// **'That\'s your own dive.'**
  String get ownDiveScanned;

  /// Scanned own profile QR.
  ///
  /// In en, this message translates to:
  /// **'That\'s your own code.'**
  String get ownProfileScanned;

  /// Scanned a dive already linked.
  ///
  /// In en, this message translates to:
  /// **'This dive is already linked in your log.'**
  String get diveAlreadyInLog;

  /// Fetching a shared dive failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the dive: {error}'**
  String couldNotOpenDive(String error);

  /// After taking a buddy dive.
  ///
  /// In en, this message translates to:
  /// **'Dive added to your log'**
  String get diveAddedFromBuddy;

  /// After linking entries.
  ///
  /// In en, this message translates to:
  /// **'Dives linked'**
  String get divesLinked;

  /// Home card for a suggested dive.
  ///
  /// In en, this message translates to:
  /// **'{name} tagged you on a dive'**
  String buddyTaggedYou(String name);

  /// Opens a suggested dive.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewAction;

  /// Home row linking to requests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 buddy request} other{{count} buddy requests}}'**
  String buddyRequestsCount(int count);

  /// Buddy list title.
  ///
  /// In en, this message translates to:
  /// **'Buddies'**
  String get buddiesPageTitle;

  /// Opens the buddy code to add someone.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addToListAction;

  /// Incoming buddy request.
  ///
  /// In en, this message translates to:
  /// **'{name} wants to add you as a buddy'**
  String wantsToBeBuddy(String name);

  /// Under an incoming request.
  ///
  /// In en, this message translates to:
  /// **'Request from {date}'**
  String buddyRequestSentOn(String date);

  /// Accepts a buddy request.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get acceptBuddyAction;

  /// Buddy list section.
  ///
  /// In en, this message translates to:
  /// **'Dived together'**
  String get divedTogetherSection;

  /// Buddy list section.
  ///
  /// In en, this message translates to:
  /// **'Haven\'t dived together yet'**
  String get notDivedYetSection;

  /// Buddy list section of typed names.
  ///
  /// In en, this message translates to:
  /// **'Added by name'**
  String get namedBuddiesSection;

  /// Shared dive count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 dive together} other{{count} dives together}}'**
  String divesTogether(int count);

  /// Shares the app with a buddy who has only a name.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get inviteAction;

  /// Invite text.
  ///
  /// In en, this message translates to:
  /// **'Let\'s keep our dive logs in DiveBubble and link our dives. Add me as a buddy: {link}'**
  String inviteMessage(String link);

  /// Empty buddy list.
  ///
  /// In en, this message translates to:
  /// **'No buddies yet'**
  String get noBuddiesYet;

  /// Empty buddy list body.
  ///
  /// In en, this message translates to:
  /// **'After a dive, show its QR to your buddies, or share your buddy code.'**
  String get noBuddiesBody;

  /// Title of a scanned profile.
  ///
  /// In en, this message translates to:
  /// **'Diver profile'**
  String get diverProfileTitle;

  /// Under a scanned profile.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t dived together yet'**
  String get notDivedTogetherYet;

  /// Step 1.
  ///
  /// In en, this message translates to:
  /// **'You send a request'**
  String get addBuddyStep1Title;

  /// Step 1 body.
  ///
  /// In en, this message translates to:
  /// **'{name} gets a notification'**
  String addBuddyStep1Body(String name);

  /// Step 2.
  ///
  /// In en, this message translates to:
  /// **'{name} confirms'**
  String addBuddyStep2Title(String name);

  /// Step 2 body.
  ///
  /// In en, this message translates to:
  /// **'Then you see each other\'s profiles'**
  String get addBuddyStep2Body;

  /// Step 3.
  ///
  /// In en, this message translates to:
  /// **'Dive and tag each other'**
  String get addBuddyStep3Title;

  /// Step 3 body.
  ///
  /// In en, this message translates to:
  /// **'Pick from your list, no QR needed'**
  String get addBuddyStep3Body;

  /// Privacy note on adding a buddy.
  ///
  /// In en, this message translates to:
  /// **'Your log stays closed until each of you opens it.'**
  String get logStaysClosed;

  /// Sends a buddy request.
  ///
  /// In en, this message translates to:
  /// **'Add to buddies'**
  String get addToBuddiesAction;

  /// After a buddy request.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get buddyRequestSent;

  /// After becoming buddies.
  ///
  /// In en, this message translates to:
  /// **'{name} is in your buddies'**
  String buddyAdded(String name);

  /// Under the profile QR.
  ///
  /// In en, this message translates to:
  /// **'Buddies add you with this QR.\nYou confirm every request.'**
  String get buddyCodeHint;

  /// Opens the scanner.
  ///
  /// In en, this message translates to:
  /// **'Scan a buddy\'s QR'**
  String get scanBuddyQrAction;

  /// Shared with the profile link.
  ///
  /// In en, this message translates to:
  /// **'Add me as a buddy on DiveBubble: {link}'**
  String buddyCodeShareText(String link);

  /// Shared with the dive link.
  ///
  /// In en, this message translates to:
  /// **'Our dive in DiveBubble: {link}'**
  String diveShareText(String link);

  /// Buddy page menu.
  ///
  /// In en, this message translates to:
  /// **'Remove from buddies'**
  String get removeBuddyAction;

  /// Confirmation.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from your buddies? Dives you linked stay linked.'**
  String removeBuddyConfirm(String name);

  /// Unlinks the entry from buddies.
  ///
  /// In en, this message translates to:
  /// **'Leave this dive'**
  String get leaveDiveAction;

  /// Confirmation.
  ///
  /// In en, this message translates to:
  /// **'The dive stays in your log, but it won\'t be linked to your buddies\' entries any more.'**
  String get leaveDiveConfirm;

  /// Picker section of buddy accounts.
  ///
  /// In en, this message translates to:
  /// **'Your buddies'**
  String get yourBuddiesLabel;

  /// Subtitle for a buddy account in the picker.
  ///
  /// In en, this message translates to:
  /// **'Gets the dive suggested'**
  String get getsDiveSuggested;

  /// Home quick action.
  ///
  /// In en, this message translates to:
  /// **'QR'**
  String get qrAction;

  /// Buddy count on the profile.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nobody yet} one{1 person} other{{count} people}}'**
  String peopleCount(int count);

  /// Request count on the profile.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 request} other{{count} requests}}'**
  String requestsCount(int count);

  /// Shared dives and hours on a buddy page.
  ///
  /// In en, this message translates to:
  /// **'{dives} · {hours} h'**
  String buddyHoursTogether(String dives, String hours);

  /// Expands a list.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String showAllCount(int count);

  /// Chip note for a buddy who has not taken the dive yet.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get suggestedLabel;

  /// Button on the profile that opens the profile QR and link.
  ///
  /// In en, this message translates to:
  /// **'Show profile'**
  String get showProfileAction;

  /// Certifications row when no level is set.
  ///
  /// In en, this message translates to:
  /// **'Add your level'**
  String get addLevelRow;

  /// Subtitle of the Gear row on the profile.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing added yet} =1{1 item} other{{count} items}}'**
  String gearItemsCount(int count);

  /// Title of the privacy page and its row on the profile.
  ///
  /// In en, this message translates to:
  /// **'Who sees what'**
  String get privacyTitle;

  /// Subtitle of the privacy row.
  ///
  /// In en, this message translates to:
  /// **'Profile, log and name in links'**
  String get privacyRowSubtitle;

  /// Title of the settings page and its row on the profile.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Subtitle of the settings row.
  ///
  /// In en, this message translates to:
  /// **'Language, notifications, account'**
  String get settingsRowSubtitle;

  /// Privacy section about the profile.
  ///
  /// In en, this message translates to:
  /// **'My profile by link'**
  String get privacyProfileSection;

  /// Privacy option: buddies.
  ///
  /// In en, this message translates to:
  /// **'Buddies'**
  String get privacyBuddiesOption;

  /// Under the Buddies option for the profile.
  ///
  /// In en, this message translates to:
  /// **'The page shows only your name; buddies see your profile in the app'**
  String get privacyProfileBuddiesHint;

  /// Privacy option: anyone with the profile link, also in a browser.
  ///
  /// In en, this message translates to:
  /// **'Anyone with the link'**
  String get privacyAnyoneWithLink;

  /// Under the Anyone with the link option.
  ///
  /// In en, this message translates to:
  /// **'Your profile and dive stats on the page. Handy for showing a dive center'**
  String get privacyAnyoneWithLinkHint;

  /// Privacy section about the dive log.
  ///
  /// In en, this message translates to:
  /// **'My log'**
  String get privacyLogSection;

  /// Privacy option: only the diver.
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get privacyOnlyMe;

  /// Under Only me for the log.
  ///
  /// In en, this message translates to:
  /// **'Buddies see only the dives you did together'**
  String get privacyOnlyMeHint;

  /// Under Buddies for the log.
  ///
  /// In en, this message translates to:
  /// **'All my dives, without notes'**
  String get privacyLogBuddiesHint;

  /// Label of the name shown on links and web pages.
  ///
  /// In en, this message translates to:
  /// **'Name in links'**
  String get linkNameLabel;

  /// Hint under the name in links.
  ///
  /// In en, this message translates to:
  /// **'People you give a link or a QR see it in a browser. A nickname works too.'**
  String get linkNameHint;

  /// A setting failed to save.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Check the connection and try again.'**
  String get couldNotSave;

  /// Switch on Show profile: the profile link opens in a browser.
  ///
  /// In en, this message translates to:
  /// **'Open in a browser'**
  String get openInBrowserTitle;

  /// Under Open in a browser.
  ///
  /// In en, this message translates to:
  /// **'To show your profile to a dive center'**
  String get openInBrowserSubtitle;

  /// Heading on Show profile.
  ///
  /// In en, this message translates to:
  /// **'What a browser shows'**
  String get browserShowsTitle;

  /// What the web profile shows when open.
  ///
  /// In en, this message translates to:
  /// **'Name from links, city, languages, level, certifications, dive count, max depth and last dive date. Your log and certificate numbers stay hidden.'**
  String get browserShowsProfile;

  /// What the web profile shows when closed.
  ///
  /// In en, this message translates to:
  /// **'Only the name from links and an invitation to install the app.'**
  String get browserShowsName;

  /// Opens the profile link in a browser.
  ///
  /// In en, this message translates to:
  /// **'See how it looks'**
  String get seeHowItLooks;

  /// Heading over a buddy's open log on their page.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s log'**
  String buddyLogSection(String name);

  /// Title of the share card page and tooltip of its button.
  ///
  /// In en, this message translates to:
  /// **'Share dive'**
  String get shareDiveTitle;

  /// Share card style: over the photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get shareCardPhoto;

  /// Share card style: over the depth chart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get shareCardChart;

  /// Switch on the share card page.
  ///
  /// In en, this message translates to:
  /// **'Buddy names on the card'**
  String get buddyNamesOnCard;

  /// Under the buddy names switch.
  ///
  /// In en, this message translates to:
  /// **'Hidden by default'**
  String get hiddenByDefault;

  /// Shares the dive card picture.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get shareImageAction;

  /// Link from the share card page to the dive QR.
  ///
  /// In en, this message translates to:
  /// **'Dived together? Show QR'**
  String get divedTogetherShowQr;

  /// Label under max depth on the share card.
  ///
  /// In en, this message translates to:
  /// **'depth'**
  String get cardDepthLabel;

  /// Label under dive time on the share card.
  ///
  /// In en, this message translates to:
  /// **'time'**
  String get cardTimeLabel;

  /// Label under water temperature on the share card.
  ///
  /// In en, this message translates to:
  /// **'water'**
  String get cardWaterLabel;

  /// Buddy names on the share card.
  ///
  /// In en, this message translates to:
  /// **'Together: {names}'**
  String cardTogether(String names);

  /// Import sheet row and dialog title about Garmin dives.
  ///
  /// In en, this message translates to:
  /// **'Dives from a Garmin watch'**
  String get garminImportTitle;

  /// How to get a Garmin dive file.
  ///
  /// In en, this message translates to:
  /// **'Open the dive on connect.garmin.com in a browser, click the gear icon and choose Export Original. Then import the downloaded file here, or share it to DiveBubble from your phone.'**
  String get garminImportBody;

  /// About page link to the licenses of libraries the app uses.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get openSourceLicenses;

  /// No description provided for @storedOnThisPhoneNotice.
  ///
  /// In en, this message translates to:
  /// **'Stored only on this phone'**
  String get storedOnThisPhoneNotice;

  /// No description provided for @signInToKeepReason.
  ///
  /// In en, this message translates to:
  /// **'It\'s free. Dives on this phone move into your account.'**
  String get signInToKeepReason;

  /// No description provided for @signInToLinkReason.
  ///
  /// In en, this message translates to:
  /// **'Linking dives with buddies needs an account. It\'s free, and dives on this phone move into it.'**
  String get signInToLinkReason;

  /// No description provided for @signInToImportReason.
  ///
  /// In en, this message translates to:
  /// **'Importing a file needs an account. It\'s free, and dives on this phone move into it.'**
  String get signInToImportReason;

  /// No description provided for @savedOnThisPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone'**
  String get savedOnThisPhoneTitle;

  /// No description provided for @savedOnThisPhoneBody.
  ///
  /// In en, this message translates to:
  /// **'Without an account your dives stay only here: they won\'t move to a new phone and are gone if you delete the app. Sign in to keep them in your account, it\'s free.'**
  String get savedOnThisPhoneBody;

  /// No description provided for @continueWithoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Continue without an account'**
  String get continueWithoutAccount;

  /// No description provided for @anotherComputerBody.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth works with Shearwater for now. Tell us yours, so we know which to add next'**
  String get anotherComputerBody;

  /// No description provided for @tellComputerTitle.
  ///
  /// In en, this message translates to:
  /// **'Which computer do you have?'**
  String get tellComputerTitle;

  /// No description provided for @tellComputerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Suunto D5'**
  String get tellComputerHint;

  /// No description provided for @tellComputerThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks! It helps us choose which computers to add next.'**
  String get tellComputerThanks;

  /// No description provided for @sendAction.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendAction;

  /// No description provided for @guestDivesOnPhone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 dive is only on this phone} other{{count} dives are only on this phone}}'**
  String guestDivesOnPhone(int count);

  /// No description provided for @guestLogOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Your log stays on this phone'**
  String get guestLogOnPhone;

  /// No description provided for @guestAccountBody.
  ///
  /// In en, this message translates to:
  /// **'A free account keeps them safe when you change phones, and lets you link dives with buddies, show your QR and share your profile.'**
  String get guestAccountBody;

  /// No description provided for @importNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Files are read on our server, so import needs the internet. Try again when you\'re online.'**
  String get importNeedsConnection;

  /// No description provided for @sitesInCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Sites in {country}'**
  String sitesInCountryLabel(String country);

  /// No description provided for @chooseDivesToLoadTitle.
  ///
  /// In en, this message translates to:
  /// **'Which dives to load?'**
  String get chooseDivesToLoadTitle;

  /// No description provided for @chooseDivesToLoadBody.
  ///
  /// In en, this message translates to:
  /// **'New dives since the last load are ticked. Dives already in your log are marked.'**
  String get chooseDivesToLoadBody;

  /// No description provided for @inLogLabel.
  ///
  /// In en, this message translates to:
  /// **'In log'**
  String get inLogLabel;

  /// No description provided for @updateChartLabel.
  ///
  /// In en, this message translates to:
  /// **'Update chart'**
  String get updateChartLabel;

  /// No description provided for @pickAllAction.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get pickAllAction;

  /// No description provided for @pickNoneAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get pickNoneAction;

  /// No description provided for @loadPickedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Choose dives} one{Load {count} dive} other{Load {count} dives}}'**
  String loadPickedCount(int count);

  /// No description provided for @otherNitroxAction.
  ///
  /// In en, this message translates to:
  /// **'Other nitrox…'**
  String get otherNitroxAction;

  /// No description provided for @trimixAction.
  ///
  /// In en, this message translates to:
  /// **'Trimix…'**
  String get trimixAction;

  /// No description provided for @nitroxTitle.
  ///
  /// In en, this message translates to:
  /// **'Nitrox'**
  String get nitroxTitle;

  /// No description provided for @trimixTitle.
  ///
  /// In en, this message translates to:
  /// **'Trimix'**
  String get trimixTitle;

  /// No description provided for @oxygenLabel.
  ///
  /// In en, this message translates to:
  /// **'Oxygen'**
  String get oxygenLabel;

  /// No description provided for @heliumLabel.
  ///
  /// In en, this message translates to:
  /// **'Helium'**
  String get heliumLabel;

  /// No description provided for @nitroxRule.
  ///
  /// In en, this message translates to:
  /// **'From 21 to 100%'**
  String get nitroxRule;

  /// No description provided for @trimixRule.
  ///
  /// In en, this message translates to:
  /// **'Oxygen from 5%, helium from 1%, together up to 100%'**
  String get trimixRule;

  /// No description provided for @chartsAddedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{A chart was added to {count} dive already in your log} other{Charts were added to {count} dives already in your log}}'**
  String chartsAddedCount(int count);

  /// No description provided for @blockBuddyBody.
  ///
  /// In en, this message translates to:
  /// **'{name} leaves your buddies and can\'t send you requests or suggest dives. You can undo this in Blocked users.'**
  String blockBuddyBody(String name);

  /// No description provided for @specialtiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} specialty} other{{count} specialties}}'**
  String specialtiesCount(int count);

  /// Title of the sheet shown once after an app update.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNewTitle;

  /// Line on the what's-new sheet before the steps that bring the new chart to earlier dives.
  ///
  /// In en, this message translates to:
  /// **'A new dive chart with more data from your computer. To get it for dives loaded earlier:'**
  String get whatsNewBody;

  /// What's-new step for dives loaded from a computer over Bluetooth.
  ///
  /// In en, this message translates to:
  /// **'Load dives from your computer'**
  String get whatsNewLoadAgain;

  /// What's-new step for dives imported from a file.
  ///
  /// In en, this message translates to:
  /// **'Import the file again'**
  String get whatsNewImportAgain;

  /// Note under the what's-new steps: loading again updates dives rather than adding copies.
  ///
  /// In en, this message translates to:
  /// **'Your dives won\'t be duplicated, their data will be updated.'**
  String get whatsNewNoDuplicates;

  /// Snackbar after importing a file whose dives were all in the log and got their data updated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} dive updated} other{{count} dives updated}}'**
  String diveImportUpdated(int count);

  /// Tooltip of the small button above the keyboard that hides it.
  ///
  /// In en, this message translates to:
  /// **'Hide keyboard'**
  String get hideKeyboard;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'da',
    'de',
    'en',
    'es',
    'fr',
    'ru',
    'sv',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
