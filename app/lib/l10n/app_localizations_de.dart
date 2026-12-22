// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'Ein einfaches Logbuch. Lade Tauchgänge vom Computer und verknüpfe sie mit deinen Buddys.';

  @override
  String get diveIn => 'Anmelden';

  @override
  String get skipForNow => 'Später';

  @override
  String get signIn => 'Anmelden';

  @override
  String get enterYourEmail => 'Gib deine E-Mail-Adresse ein';

  @override
  String get enterCodeSentToYou => 'Gib den gesendeten Code ein';

  @override
  String get continueWithGoogle => 'Weiter mit Google';

  @override
  String get continueWithApple => 'Weiter mit Apple';

  @override
  String get continueWithEmail => 'Weiter mit E-Mail';

  @override
  String enterCodeSentTo(String email) {
    return 'Gib den Code ein, der an $email gesendet wurde';
  }

  @override
  String get verify => 'Bestätigen';

  @override
  String get useADifferentEmail => 'Andere E-Mail-Adresse verwenden';

  @override
  String get email => 'E-Mail';

  @override
  String get sendCode => 'Code senden';

  @override
  String get useADifferentSignInMethod => 'Andere Anmeldemethode verwenden';

  @override
  String get stayInTheLoop => 'Bleib auf dem Laufenden';

  @override
  String get pushPermissionBody =>
      'Erhalte Benachrichtigungen zu neuen Nachrichten, Änderungen an Trips und wer deiner Fahrt beitritt. Du kannst dies jederzeit in den Profileinstellungen deaktivieren.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get addYourCertifications => 'Füge deine Zertifizierungen hinzu';

  @override
  String get certificationsOnboardingBody =>
      'Dein Level zeigt anderen Tauchern, dass du bereit für einen Trip bist, und manche Trips erfordern ein Mindestlevel. Du kannst dies jederzeit in deinem Profil ändern.';

  @override
  String get level => 'Level';

  @override
  String get pleaseSelectALevel => 'Bitte wähle ein Level aus';

  @override
  String get selectLevel => 'Level auswählen';

  @override
  String get agencyOptional => 'Verband (optional)';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get certificationNumberOptional => 'Zertifikatsnummer (optional)';

  @override
  String get saveAndContinue => 'Speichern und weiter';

  @override
  String errorWithMessage(String error) {
    return 'Fehler: $error';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get you => 'Du';

  @override
  String get diver => 'Taucher';

  @override
  String get searchBubbles => 'Bubbles durchsuchen';

  @override
  String get noMatches => 'Keine Treffer.';

  @override
  String get share => 'Teilen';

  @override
  String get documentFallbackName => 'Dokument.pdf';

  @override
  String get copiedToClipboard => 'Kopiert';

  @override
  String get deleteThisMessageTitle => 'Diese Nachricht löschen?';

  @override
  String get deleteThisMessageBody =>
      'Das kann nicht rückgängig gemacht werden — sie wird für alle in diesem Bubble entfernt.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'Nachricht konnte nicht gelöscht werden: $error';
  }

  @override
  String couldNotReact(String error) {
    return 'Reaktion fehlgeschlagen: $error';
  }

  @override
  String get reply => 'Antworten';

  @override
  String get copyText => 'Text kopieren';

  @override
  String get report => 'Melden';

  @override
  String get removeDocumentFirst =>
      'Entferne zuerst das Dokument, um Fotos hinzuzufügen.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'Pro Nachricht sind nur $max Anhänge erlaubt.';
  }

  @override
  String get documentOnlyOnItsOwn =>
      'Ein Dokument kann nur allein gesendet werden.';

  @override
  String get someFilesTooLarge => 'Einige Dateien sind zu groß.';

  @override
  String couldNotSendAttachment(String error) {
    return 'Anhang konnte nicht gesendet werden: $error';
  }

  @override
  String get noMessagesYet => 'Noch keine Nachrichten';

  @override
  String get tripCancelledReadOnly =>
      'Dieser Trip wurde storniert — der Chat ist schreibgeschützt.';

  @override
  String replyingTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String get captionOptional => 'Bildunterschrift (optional)';

  @override
  String get messageHint => 'Nachricht';

  @override
  String get messageDeleted => 'Nachricht gelöscht';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count Anhänge';
  }

  @override
  String get photoLabel => '📷 Foto';

  @override
  String get videoLabel => '🎬 Video';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'Neue Nachrichten';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Nachricht melden';

  @override
  String get detailsOptional => 'Details (optional)';

  @override
  String get sendReport => 'Meldung senden';

  @override
  String get reportSentThankYou => 'Meldung gesendet — danke.';

  @override
  String couldNotSendReport(String error) {
    return 'Meldung konnte nicht gesendet werden: $error';
  }

  @override
  String get thankYou => 'Danke!';

  @override
  String get giveFeedback => 'Feedback geben';

  @override
  String get howUsefulQuestion =>
      'Wie hilfreich war DiveBubble für diesen Trip?';

  @override
  String get whatDidHelpQuestion => 'Wobei hat dir DiveBubble geholfen?';

  @override
  String get whatShouldImproveQuestion => 'Was sollten wir verbessern?';

  @override
  String get optionalHintText => 'Optional';

  @override
  String get canContactAboutFeedback =>
      'Dürfen wir dich zu deinem Feedback kontaktieren?';

  @override
  String get submitFeedback => 'Feedback senden';

  @override
  String couldNotSendFeedback(String error) {
    return 'Feedback konnte nicht gesendet werden: $error';
  }

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Belästigung';

  @override
  String get reportReasonInappropriateContent => 'Unangemessener Inhalt';

  @override
  String get reportReasonOther => 'Anderes';

  @override
  String get helpedWithTripInformation => 'Trip-Informationen';

  @override
  String get helpedWithChattingWithParticipants => 'Chatten mit Teilnehmern';

  @override
  String get helpedWithFindingTransport => 'Transport finden';

  @override
  String get helpedWithFindingBuddy => 'Buddy finden';

  @override
  String get helpedWithNothingYet => 'Noch nichts';

  @override
  String couldNotSharePhoto(String error) {
    return 'Foto konnte nicht geteilt werden: $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Video konnte nicht geteilt werden: $error';
  }

  @override
  String get couldNotLoadVideo => 'Video konnte nicht geladen werden';

  @override
  String couldNotLoadMedia(String error) {
    return 'Medien konnten nicht geladen werden: $error';
  }

  @override
  String get noPhotosOrVideosSharedYet =>
      'Noch keine Fotos oder Videos geteilt';

  @override
  String couldNotLoadFiles(String error) {
    return 'Dateien konnten nicht geladen werden: $error';
  }

  @override
  String get noFilesSharedYet => 'Noch keine Dateien geteilt';

  @override
  String couldNotLoadLinks(String error) {
    return 'Links konnten nicht geladen werden: $error';
  }

  @override
  String get noLinksSharedYet => 'Noch keine Links geteilt';

  @override
  String get shareToABubble => 'In einem Bubble teilen';

  @override
  String get noBubblesYet => 'Noch keine Bubbles';

  @override
  String get joinATripToShareInto =>
      'Tritt einem Trip bei, um einen Bubble zum Teilen zu haben.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Logbuch';

  @override
  String get profileTabTitle => 'Profil';

  @override
  String get signInToSeeYourTrips => 'Melde dich an, um deine Trips zu sehen';

  @override
  String get logInToViewTripsBody =>
      'Melde dich an, um die Trips zu sehen, denen du beigetreten bist, und ihre Gruppenchats.';

  @override
  String get startYourFirstBubble => 'Starte deinen ersten Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Erstelle einen Trip oder tritt mit einem Code bei — Chat, Transport und Trip-Details an einem Ort.';

  @override
  String get createTrip => 'Trip erstellen';

  @override
  String get joinTrip => 'Trip beitreten';

  @override
  String get chatTabLabel => 'Chat';

  @override
  String get transportTabLabel => 'Transport';

  @override
  String get buddyTabLabel => 'Buddy';

  @override
  String get expensesTabLabel => 'Ausgaben';

  @override
  String get archive => 'Archivieren';

  @override
  String get unarchive => 'Aus Archiv holen';

  @override
  String get cancelTrip => 'Trip stornieren';

  @override
  String get leave => 'Verlassen';

  @override
  String couldNotArchive(String error) {
    return 'Konnte nicht archiviert werden: $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'Konnte nicht aus dem Archiv geholt werden: $error';
  }

  @override
  String get leaveBubbleTitle => 'Diesen Bubble verlassen?';

  @override
  String get leaveBubbleBody =>
      'Du verlierst deinen Platz und kannst später wieder beitreten, falls noch Platz ist.';

  @override
  String couldNotLeave(String error) {
    return 'Verlassen fehlgeschlagen: $error';
  }

  @override
  String get cancelTripTitle => 'Diesen Trip stornieren?';

  @override
  String get cancelTripBody =>
      'Alle Teilnehmer behalten den Bubble, um den Chatverlauf zu sehen, aber niemand — auch du nicht — kann noch Nachrichten senden, beitreten oder Transport organisieren. Das kann nicht rückgängig gemacht werden.';

  @override
  String get neverMind => 'Doch nicht';

  @override
  String couldNotCancel(String error) {
    return 'Stornieren fehlgeschlagen: $error';
  }

  @override
  String get cancelledStatus => 'Storniert';

  @override
  String get pastStatus => 'Vergangen';

  @override
  String get activeStatus => 'Aktiv';

  @override
  String get archivedChats => 'Archivierte Chats';

  @override
  String get noArchivedChats => 'Keine archivierten Chats';

  @override
  String get archivedChatsEmptyBody =>
      'Bubbles, die du archivierst, erscheinen hier — wische oder hole sie aus dem Archiv, um sie zurückzuholen.';

  @override
  String get typeOfferRide => 'Biete eine Mitfahrgelegenheit an';

  @override
  String get typeShareRental => 'Teile einen Mietwagen';

  @override
  String get carCancelledByOrganizer =>
      'Dieses Auto wurde vom Organisator storniert.';

  @override
  String get noTransportWasArranged => 'Es wurde kein Transport organisiert';

  @override
  String get beFirstToShareTransport => 'Sei der Erste, der Transport teilt';

  @override
  String get tripCancelledSimple => 'Dieser Trip wurde storniert.';

  @override
  String get offerRideOrShareRental =>
      'Biete eine Mitfahrgelegenheit an oder teile einen Mietwagen, damit andere sich anschließen können.';

  @override
  String get addTransportInfo => 'Transport hinzufügen';

  @override
  String seatsTakenLabel(int joined, int total) {
    return '$joined von $total Plätzen belegt';
  }

  @override
  String get joinedStatus => 'Beigetreten';

  @override
  String get fullStatus => 'Voll';

  @override
  String get organizerLabel => 'Organisator';

  @override
  String get organizerYou => 'Organisator · Du';

  @override
  String get joinedDivers => 'Beigetretene Taucher';

  @override
  String get noOneHasJoinedYet => 'Noch niemand beigetreten';

  @override
  String get cancelCarOffer => 'Auto stornieren';

  @override
  String get leaveCar => 'Auto verlassen';

  @override
  String get join => 'Beitreten';

  @override
  String get seatsOptional => 'Plätze (optional)';

  @override
  String get detailsTimePickupOptional =>
      'Details — Uhrzeit, Abholort (optional)';

  @override
  String get add => 'Hinzufügen';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'Diese Buddy-Gruppe wurde vom Organisator storniert.';

  @override
  String get noBuddyRequestsWereMade =>
      'Es wurden keine Buddy-Anfragen gestellt';

  @override
  String get beFirstToLookForBuddy => 'Sei der Erste, der einen Buddy sucht';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Suche einen Buddy, damit andere sich dir für diesen Tauchgang anschließen können.';

  @override
  String get requestABuddy => 'Buddy suchen';

  @override
  String get buddyRequestTitle => 'Buddy-Anfrage';

  @override
  String divesCountLabel(int count) {
    return '$count Tauchgänge';
  }

  @override
  String get creatorLabel => 'Ersteller';

  @override
  String get creatorYou => 'Ersteller · Du';

  @override
  String get groupLabel => 'Gruppe';

  @override
  String get cancelBuddyRequest => 'Anfrage stornieren';

  @override
  String get leaveBuddyGroup => 'Gruppe verlassen';

  @override
  String get otherDiversWillSeeRequest =>
      'Andere Taucher auf diesem Trip sehen deine Anfrage und können sich anschließen.';

  @override
  String get request => 'Senden';

  @override
  String get about => 'Über die App';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get gearLockerTitle => 'Ausrüstung';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total vorhanden';
  }

  @override
  String get clearCacheTitle => 'Cache leeren?';

  @override
  String get clearCacheBody =>
      'Dies entfernt heruntergeladene Fotos und Dateien von diesem Gerät. In den Trip-Chats selbst wird nichts gelöscht — Dateien werden beim nächsten Öffnen einfach erneut heruntergeladen.';

  @override
  String get clear => 'Leeren';

  @override
  String get cacheCleared => 'Cache geleert.';

  @override
  String couldNotClearCache(String error) {
    return 'Cache konnte nicht geleert werden: $error';
  }

  @override
  String get storageTitle => 'Speicher';

  @override
  String get clearCacheRow => 'Cache leeren';

  @override
  String get clearCacheSubtitle =>
      'Entfernt heruntergeladene Chat-Fotos und -Dateien von diesem Gerät';

  @override
  String couldNotUnblock(String error) {
    return 'Entsperren fehlgeschlagen: $error';
  }

  @override
  String get blockedUsersTitle => 'Blockierte Nutzer';

  @override
  String get noBlockedUsers => 'Keine blockierten Nutzer.';

  @override
  String get unblock => 'Entsperren';

  @override
  String get copyEmailAddress => 'E-Mail-Adresse kopieren';

  @override
  String get emailAddressCopied => 'E-Mail-Adresse kopiert';

  @override
  String get legalTitle => 'Rechtliches';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get contactSupport => 'Support kontaktieren';

  @override
  String get addADive => 'Tauchgang hinzufügen';

  @override
  String get updateLevelTitle => 'Level aktualisieren';

  @override
  String get save => 'Speichern';

  @override
  String get addSpeciality => 'Spezialisierung hinzufügen';

  @override
  String get specialityName => 'Name der Spezialisierung';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get pushNotificationsLabel => 'Push-Benachrichtigungen';

  @override
  String get pushDisabledInSystemSettings =>
      'In den Systemeinstellungen deaktiviert — aktiviere dort zuerst DiveBubble-Benachrichtigungen';

  @override
  String get tapToEnableNotifications =>
      'Tippen, um Benachrichtigungen zu aktivieren';

  @override
  String get newMessagesTripUpdatesEtc =>
      'Neue Nachrichten, Trip-Änderungen und mehr';

  @override
  String get verified => 'Verifiziert';

  @override
  String get addCertificate => 'Zertifikat hinzufügen';

  @override
  String get blockThisUserTitle => 'Diesen Nutzer blockieren?';

  @override
  String get blockUserBody =>
      'Du siehst seine Nachrichten in gemeinsamen Trip-Chats nicht mehr. Das kannst du unter Profil → Blockierte Nutzer rückgängig machen.';

  @override
  String get block => 'Blockieren';

  @override
  String get blockUserTooltip => 'Nutzer blockieren';

  @override
  String get blockedManageBody =>
      'Blockiert. Verwalten unter Profil → Blockierte Nutzer.';

  @override
  String couldNotBlockUser(String error) {
    return 'Nutzer konnte nicht blockiert werden: $error';
  }

  @override
  String get bioLabel => 'Bio';

  @override
  String get divesLabel => 'Tauchgänge';

  @override
  String get languagesLabel => 'Sprachen';

  @override
  String get memberSinceLabel => 'Mitglied seit';

  @override
  String get editProfileTitle => 'Profil bearbeiten';

  @override
  String get displayNameLabel => 'Anzeigename';

  @override
  String get displayNameHelper =>
      'Wird anderen Tauchern statt deines echten Namens angezeigt';

  @override
  String get pleaseEnterDisplayName => 'Bitte gib einen Anzeigenamen ein';

  @override
  String get locationLabel => 'Standort';

  @override
  String get useCurrentLocationTooltip => 'Aktuellen Standort verwenden';

  @override
  String get unloggedDivesLabel => 'Nicht geloggte Tauchgänge';

  @override
  String get unloggedDivesHelper =>
      'Tauchgänge, die du nicht in dein Logbuch eingetragen hast — werden zusammen mit ihm als Gesamtzahl angezeigt';

  @override
  String get allDivesAreLogged => 'Alle meine Tauchgänge sind geloggt';

  @override
  String get selectLanguages => 'Sprachen auswählen';

  @override
  String get zeroOutUnloggedDivesTitle =>
      'Nicht geloggte Tauchgänge auf null setzen?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'Dies setzt die Zahl oben auf 0. Deine Logbucheinträge bleiben unberührt — nur die manuell eingegebene Zahl ändert sich.';

  @override
  String get zeroOut => 'Auf null setzen';

  @override
  String get editDiveTitle => 'Tauchgang bearbeiten';

  @override
  String get addDiveTitle => 'Tauchgang hinzufügen';

  @override
  String get computerDataLockedNotice =>
      'Tiefe, Zeit und Temperatur stammen von deinem Tauchcomputer und lassen sich hier nicht ändern.';

  @override
  String get dateLabel => 'Datum';

  @override
  String get timeLabel => 'Uhrzeit';

  @override
  String get maxDepthLabel => 'Max. Tiefe';

  @override
  String get avgDepthLabel => 'Ø Tiefe';

  @override
  String get durationLabel => 'Dauer';

  @override
  String get minTemperatureLabel => 'Min. Temperatur';

  @override
  String get minTempLabel => 'Min. Temp.';

  @override
  String get maxTempLabel => 'Max. Temp.';

  @override
  String get countryLabel => 'Land';

  @override
  String get diveSiteLabel => 'Tauchplatz';

  @override
  String get notesLabel => 'Notizen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get deleteThisDiveTitle => 'Diesen Tauchgang löschen?';

  @override
  String get cantBeUndone => 'Das kann nicht rückgängig gemacht werden.';

  @override
  String get gearEssentialSection => 'ESSENZIELL';

  @override
  String get gearAdditionalSection => 'ZUSÄTZLICH';

  @override
  String get addItem => 'Gegenstand hinzufügen';

  @override
  String get gearOwned => 'Vorhanden';

  @override
  String get gearMissing => 'Fehlt';

  @override
  String get gearUsuallyRent => 'Meist geliehen';

  @override
  String get addItemSheetBody =>
      'Für alles über das Wesentliche hinaus — Lampe, Actionkamera, Boje...';

  @override
  String get itemNameLabel => 'Name des Gegenstands';

  @override
  String get gearItemBoots => 'Füßlinge';

  @override
  String get gearItemFins => 'Flossen';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Shorty-Neoprenanzug 5mm';

  @override
  String get gearItemWetsuit5mm => 'Neoprenanzug 5mm';

  @override
  String get gearItemWetsuit7mm => 'Neoprenanzug 7mm';

  @override
  String get gearItemWetsuit9mm => 'Neoprenanzug 9mm';

  @override
  String get gearItemSemidrySuit => 'Halbtrockenanzug';

  @override
  String get gearItemDrySuit => 'Trockenanzug';

  @override
  String get gearItemHelmet => 'Helm';

  @override
  String get gearItemGloves => 'Handschuhe';

  @override
  String get gearItemRegulator => 'Atemregler';

  @override
  String get gearItemComputer => 'Tauchcomputer';

  @override
  String get gearItemMask => 'Maske';

  @override
  String get shareToBubble => 'In Bubble teilen';

  @override
  String get sourceLabel => 'Quelle';

  @override
  String get importedValue => 'Importiert';

  @override
  String get manualValue => 'Manuell';

  @override
  String diveOnDate(String date) {
    return 'Tauchgang am $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get sharedToBubble => 'In Bubble geteilt';

  @override
  String couldNotShare(String error) {
    return 'Teilen fehlgeschlagen: $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'Du bist noch keinem Bubble beigetreten.';

  @override
  String selectedCountLabel(int count) {
    return '$count ausgewählt';
  }

  @override
  String get noDivesLoggedYet => 'Noch keine Tauchgänge geloggt';

  @override
  String get addDiveOrImportBody =>
      'Füge einen Tauchgang manuell hinzu oder importiere eine Logbuchdatei.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge löschen?',
      one: '$count Tauchgang löschen?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge konnten nicht gelöscht werden: $error',
      one: '$count Tauchgang konnte nicht gelöscht werden: $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'Löschen fehlgeschlagen: $error';
  }

  @override
  String get addADiveManually => 'Tauchgang manuell hinzufügen';

  @override
  String get importADiveLogFile => 'Logbuchdatei importieren';

  @override
  String get importFormatsSubtitle =>
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV oder ein Diving-Log-6-Export';

  @override
  String get csvColumnFormatTitle => 'CSV-Spaltenformat';

  @override
  String get csvColumnFormatBody =>
      'Die erste Zeile muss eine Kopfzeile mit diesen Spaltennamen sein (beliebige Reihenfolge, nur \"date\" ist erforderlich):\n\ndate (JJJJ-MM-TT)\ntime (HH:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Verstanden';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge importiert',
      one: '$count Tauchgang importiert',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Tauchgänge importiert, $skipped bereits geloggt',
      one: '$count neuer Tauchgang importiert, $skipped bereits geloggt',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get unknownError => 'unbekannter Fehler';

  @override
  String get updateUnloggedCountPromptBody =>
      'Falls einige davon schon in deinem Profil gezählt wurden, aktualisiere es unter Profil bearbeiten.';

  @override
  String get editProfileAction => 'Profil bearbeiten';

  @override
  String get depthLabel => 'Tiefe';

  @override
  String get temperatureLabel => 'Temperatur';

  @override
  String get dragToInspectHint => 'Über das Profil ziehen';

  @override
  String get analyzeChartAction => 'Analyse';

  @override
  String get depthAxisLegend => 'Tiefe, m';

  @override
  String get decoStopLegend => 'Dekostopp';

  @override
  String get chartGridToggle => 'Raster';

  @override
  String get chartZoomHint =>
      'Mit zwei Fingern zoomen und verschieben, Doppeltippen setzt zurück';

  @override
  String get done => 'Fertig';

  @override
  String get searchLanguages => 'Sprachen suchen';

  @override
  String get languageSettingsTitle => 'Sprache';

  @override
  String get guest => 'Gast';

  @override
  String get certificationsSectionTitle => 'Zertifizierungen';

  @override
  String get update => 'Aktualisieren';

  @override
  String get specialtiesSectionTitle => 'Spezialisierungen';

  @override
  String get gearSectionTitle => 'Ausrüstung';

  @override
  String get couldNotUploadPhoto => 'Foto konnte nicht hochgeladen werden';

  @override
  String get couldNotRemovePhoto => 'Foto konnte nicht entfernt werden';

  @override
  String get changePhoto => 'Foto ändern';

  @override
  String get removePhoto => 'Foto entfernen';

  @override
  String get diveOut => 'Abmelden';

  @override
  String get deleteAccountTitle => 'Konto löschen?';

  @override
  String get deleteAccountBody =>
      'Dies anonymisiert dein Konto dauerhaft und storniert alle von dir organisierten Trips. Das kann nicht rückgängig gemacht werden.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'Konto konnte nicht gelöscht werden: $error';
  }

  @override
  String get deleteAccountRow => 'Konto löschen';

  @override
  String get noExpensesYet => 'Noch keine Ausgaben';

  @override
  String get logSharedCostBody =>
      'Erfasse eine gemeinsame Ausgabe, damit jeder weiß, was er schuldet.';

  @override
  String get addExpenseCta => 'Ausgabe hinzufügen';

  @override
  String get addExpenseTitle => 'Ausgabe hinzufügen';

  @override
  String get editExpenseTitle => 'Ausgabe bearbeiten';

  @override
  String get allSettledUp => 'Alles ausgeglichen';

  @override
  String get allSettledUpPeriod => 'Alles ausgeglichen.';

  @override
  String youAreOwedAmount(String amount) {
    return 'Dir werden $amount geschuldet';
  }

  @override
  String youOweAmount(String amount) {
    return 'Du schuldest $amount';
  }

  @override
  String youOweName(String name) {
    return 'Du schuldest $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name schuldet dir';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Bezahlt von $name · $date';
  }

  @override
  String get balanceTitle => 'Bilanz';

  @override
  String get markSettled => 'Als ausgeglichen markieren';

  @override
  String couldNotSettle(String error) {
    return 'Ausgleichen fehlgeschlagen: $error';
  }

  @override
  String get titleFieldLabel => 'Titel';

  @override
  String get amountLabel => 'Betrag';

  @override
  String get paidByLabel => 'Bezahlt von';

  @override
  String get splitEqual => 'Gleich';

  @override
  String get splitShares => 'Anteile';

  @override
  String get splitExact => 'Genau';

  @override
  String get splitBetweenLabel => 'Aufteilen zwischen';

  @override
  String get fullyAssigned => 'Vollständig zugewiesen';

  @override
  String remainingToAssign(String amount) {
    return 'Noch zuzuweisen: $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Gib einen Titel, einen Betrag und mindestens einen Teilnehmer an.';

  @override
  String get enterExactAmountForEveryone =>
      'Gib für jeden Ausgewählten einen genauen Betrag ein.';

  @override
  String get exactAmountsMustAddUp =>
      'Die genauen Beträge müssen der Gesamtsumme entsprechen.';

  @override
  String get deleteExpenseTitle => 'Diese Ausgabe löschen?';

  @override
  String get deleteExpenseBody =>
      'Sie wird für alle aus der Bilanz entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get editTripTitle => 'Trip bearbeiten';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Lade bis zu $max Fotos hoch.';
  }

  @override
  String get titleIsRequired => 'Titel ist erforderlich';

  @override
  String get locationIsRequired => 'Ort ist erforderlich';

  @override
  String get dateIsRequired => 'Datum ist erforderlich';

  @override
  String get meetingTimeLabel => 'Treffzeit';

  @override
  String get meetingTimeIsRequired => 'Treffzeit ist erforderlich';

  @override
  String get endDateOptionalLabel =>
      'Enddatum (optional, für mehrtägige Trips)';

  @override
  String get meetingPointOptionalLabel => 'Treffpunkt (optional)';

  @override
  String get descriptionOptionalLabel => 'Beschreibung (optional)';

  @override
  String get requiredLevelLabel => 'Erforderliches Level';

  @override
  String get openToAll => 'Offen für alle';

  @override
  String get minDepthMLabel => 'Min. Tiefe (m)';

  @override
  String get maxDepthMLabel => 'Max. Tiefe (m)';

  @override
  String get minDivesLabel => 'Min. Tauchgänge';

  @override
  String get maxDivesLabel => 'Max. Tauchgänge';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Nur $max Fotos pro Trip erlaubt';
  }

  @override
  String get selectADate => 'Datum auswählen';

  @override
  String get selectATime => 'Uhrzeit auswählen';

  @override
  String get enterBookingCodeTitle => 'Buchungscode eingeben';

  @override
  String get bookingCodeDialogBody =>
      'Hast du einen Trip direkt auf der Website eines Tauchcenters gebucht? Gib den Code ein, den du erhalten hast, um seinem Bubble beizutreten.';

  @override
  String get bookingCodeLabel => 'Buchungscode';

  @override
  String get bookingCodeHint => 'z. B. 8XK2NPQ4';

  @override
  String get managePhotos => 'Fotos verwalten';

  @override
  String get editButtonLabel => 'Bearbeiten';

  @override
  String get peopleTabLabel => 'Personen';

  @override
  String get mediaTabLabel => 'Medien';

  @override
  String get filesTabLabel => 'Dateien';

  @override
  String get linksTabLabel => 'Links';

  @override
  String get meetingPointSectionLabel => 'TREFFPUNKT';

  @override
  String get aboutThisDive => 'Über diesen Tauchgang';

  @override
  String get levelSectionLabel => 'LEVEL';

  @override
  String get depthSectionLabel => 'TIEFE';

  @override
  String get divesSectionLabel => 'TAUCHGÄNGE';

  @override
  String get durationSectionLabel => 'DAUER';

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
    return 'Bis zu $max m';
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
      other: '$n Tauchgänge',
      one: '$n Tauchgang',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max Tauchgänge';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'Bis zu $max Tauchgänge';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return '$min+ Tauchgänge';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '$days Tag',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Tauchcenter';

  @override
  String get bookNowLabel => 'Jetzt buchen';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Jetzt buchen — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'Ich habe einen Buchungscode';

  @override
  String get privateTripAskOrganizer =>
      'Dies ist ein privater Trip — bitte den Organisator um einen Einladungscode oder -link.';

  @override
  String get iHaveAnInviteCode => 'Ich habe einen Einladungscode';

  @override
  String get inviteCodeSectionLabel => 'EINLADUNGSCODE';

  @override
  String get shareInviteTooltip => 'Einladung teilen';

  @override
  String get shareInviteLink => 'Einladungslink teilen';

  @override
  String get copyInviteLink => 'Einladungslink kopieren';

  @override
  String get copyBookingCode => 'Buchungscode kopieren';

  @override
  String get unmute => 'Ton an';

  @override
  String get mute => 'Stummschalten';

  @override
  String get tripCancelledSnackbar => 'Trip storniert';

  @override
  String get diveInToBubble => 'Zum Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen beigetreten',
      one: '$count Person beigetreten',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count von $max Personen beigetreten',
      one: '$count von $max Person beigetreten',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Verband';

  @override
  String get websiteLabel => 'Website';

  @override
  String get phoneLabel => 'Telefon';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (Systemstandard)';
  }

  @override
  String get chooseYourLanguageTitle => 'Wähle deine Sprache';

  @override
  String get chooseYourLanguageBody =>
      'Das kannst du später jederzeit in den Profileinstellungen ändern.';

  @override
  String get loadDivesAction => 'Laden';

  @override
  String get recordDiveAction => 'Eintragen';

  @override
  String get recentDivesTitle => 'Letzte Tauchgänge';

  @override
  String get seeAllAction => 'Alle';

  @override
  String get allDivesTitle => 'Alle Tauchgänge';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tauchgänge',
      one: 'Tauchgang',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Länder',
      one: 'Land',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'unter Wasser';

  @override
  String get deepestLabel => 'max. Tiefe';

  @override
  String hoursShort(int count) {
    return '$count Std.';
  }

  @override
  String minutesShort(int count) {
    return '$count Min.';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String diveNumberTitle(int number) {
    return 'Tauchgang Nr. $number';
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
  String get avgDepthShort => 'Durchschnitt';

  @override
  String get diveTimeLabel => 'Zeit';

  @override
  String get gasLabel => 'Gas';

  @override
  String get gasAir => 'Luft';

  @override
  String get decoLabel => 'Deko';

  @override
  String get decoNone => 'Nein';

  @override
  String get ndlDecoTab => 'NDL / Deko';

  @override
  String ndlReadout(int minutes) {
    return 'NDL $minutes Min.';
  }

  @override
  String decoReadout(String depth) {
    return 'Deko $depth';
  }

  @override
  String newDiveTitle(int number) {
    return 'Neuer Tauchgang Nr. $number';
  }

  @override
  String get startTimeLabel => 'Beginn';

  @override
  String get siteLabel => 'Tauchplatz';

  @override
  String get recentSitesLabel => 'Letzte Tauchplätze';

  @override
  String get depthMetersLabel => 'Tiefe, m';

  @override
  String get diveTimeMinutesLabel => 'Zeit, Min.';

  @override
  String get minTempFieldLabel => 'Min. Temp., °C';

  @override
  String get gasOther => 'Andere';

  @override
  String get addPhotoAction => 'Foto';

  @override
  String get addBuddyAction => 'Buddy';

  @override
  String get buddiesTitle => 'Buddys';

  @override
  String get checkNumberError => 'Prüfe diese Zahl';

  @override
  String get waitingToUpload => 'Auf dem Handy gespeichert, wartet auf Upload';

  @override
  String diveNotUploaded(String reason) {
    return 'Nicht hochgeladen: $reason';
  }

  @override
  String get offlineNotice =>
      'Du bist offline. Neue Tauchgänge werden auf dem Handy gespeichert.';

  @override
  String get chooseFromLibrary => 'Aus Mediathek wählen';

  @override
  String get takeAPhoto => 'Foto aufnehmen';

  @override
  String get recentBuddiesLabel => 'Letzte Tauchgänge';

  @override
  String get frequentBuddiesLabel => 'Am häufigsten';

  @override
  String get otherBuddiesLabel => 'Alle anderen';

  @override
  String get searchOrAddBuddyHint => 'Namen suchen oder hinzufügen';

  @override
  String addBuddyNamed(String name) {
    return '„$name“ hinzufügen';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge',
      one: '$count Tauchgang',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Tauchgänge laden';

  @override
  String get searchingComputerTitle => 'Suche nach deinem Computer';

  @override
  String get searchingComputerBody =>
      'Schalte Bluetooth an deinem Shearwater ein und halte ihn neben das Handy';

  @override
  String get foundNearbyLabel => 'In der Nähe gefunden';

  @override
  String get tapToLoad => 'Tippen, um Tauchgänge zu laden';

  @override
  String lastLoadedOn(String date) {
    return 'Zuletzt geladen am $date';
  }

  @override
  String get anotherComputerTitle => 'Anderer Computer';

  @override
  String get importFileAction => 'Datei importieren';

  @override
  String get computerNotFoundAction => 'Mein Shearwater wird nicht gefunden';

  @override
  String get whatToCheck => 'Was du prüfen kannst';

  @override
  String get cantSeeComputerTitle => 'Shearwater nicht sichtbar';

  @override
  String get couldNotConnectComputerTitle => 'Verbindung fehlgeschlagen';

  @override
  String get computerConnectionLostTitle => 'Die Verbindung wurde unterbrochen';

  @override
  String get bluetoothOffTitle => 'Bluetooth ist auf diesem Handy aus';

  @override
  String get bluetoothNotAllowedTitle => 'Bluetooth ist nicht erlaubt';

  @override
  String get bluetoothNotSupportedTitle =>
      'Dieses Handy hat kein Bluetooth für Tauchcomputer';

  @override
  String get oneOfThreeHelps => 'Meist hilft eins von diesen drei';

  @override
  String get tipTurnOnTitle => 'Bluetooth im Menü des Computers einschalten';

  @override
  String get tipTurnOnBody =>
      'Es schaltet sich nach einer Weile von selbst aus';

  @override
  String get tipCloseAppsTitle => 'Andere Tauch-Apps schließen';

  @override
  String get tipCloseAppsBody =>
      'Der Computer spricht nur mit einer App gleichzeitig';

  @override
  String get tipAllowTitle => 'Bluetooth am Handy prüfen';

  @override
  String get tipAllowBody =>
      'Es muss an sein und in den Einstellungen für DiveBubble erlaubt';

  @override
  String get openSettingsAction => 'Einstellungen öffnen';

  @override
  String get stillStuckTitle => 'Hat nicht geklappt?';

  @override
  String get fromComputersAppBody => 'Aus der App deines Computers';

  @override
  String get recordByHandAction => 'Von Hand eintragen';

  @override
  String get computerDataLaterBody =>
      'Die Daten des Computers kannst du später ergänzen';

  @override
  String get searchAgainAction => 'Erneut suchen';

  @override
  String connectingTo(String name) {
    return 'Verbinde mit $name';
  }

  @override
  String get readingDivesTitle => 'Tauchgänge werden gelesen';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge gelesen',
      one: '$count Tauchgang gelesen',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Halte den Computer neben das Handy. Etwa 10 Sekunden pro Tauchgang.';

  @override
  String get firstLoadHint =>
      'Die neuesten Tauchgänge kommen zuerst, du kannst jederzeit aufhören.';

  @override
  String get stopReadingAction => 'Stopp';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Tauchgänge',
      one: '$count neuer Tauchgang',
      zero: 'Keine neuen Tauchgänge',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge zum Ergänzen',
      one: '$count Tauchgang zum Ergänzen',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog =>
      'Die übrigen sind schon im Logbuch, die überspringen wir';

  @override
  String get allDivesInLog =>
      'Alles auf diesem Computer ist schon in deinem Logbuch';

  @override
  String get readingStoppedNotice =>
      'Du hast vor dem Ende aufgehört. Das wurde gelesen.';

  @override
  String get connectionLostNotice =>
      'Die Verbindung wurde unterbrochen. Das wurde gelesen, lade erneut für den Rest.';

  @override
  String get inLogWithoutChart => 'Im Logbuch, aber ohne Profil';

  @override
  String completesYourDive(int number) {
    return 'Ergänzt deinen Tauchgang Nr. $number';
  }

  @override
  String get completeDiveNote =>
      'Wir fügen Profil und Computerdaten hinzu. Ort, Foto, Buddys und Notizen bleiben deine.';

  @override
  String saveCount(int count) {
    return 'Speichern: $count';
  }

  @override
  String get checkAllDivesAction => 'Alle Tauchgänge auf dem Computer prüfen';

  @override
  String get divesSavedTitle => 'Tauchgänge gespeichert';

  @override
  String get whereDidYouDive =>
      'Wo warst du tauchen? Das kannst du auch später ausfüllen.';

  @override
  String get siteNameHint => 'Name';

  @override
  String get qrPageTitle => 'Zusammen getaucht';

  @override
  String get qrShowTab => 'QR zeigen';

  @override
  String get qrScanTab => 'Scannen';

  @override
  String get qrOtherDive => 'Anderer';

  @override
  String get qrHint =>
      'Ein Code für die ganze Gruppe.\nFunktioniert auch ohne Internet.';

  @override
  String get qrAlreadyInDive => 'Schon in diesem Tauchgang';

  @override
  String get sendLinkAction => 'Link senden';

  @override
  String get qrNoDivesYet =>
      'Trag zuerst einen Tauchgang ein und zeig dann seinen QR deinen Buddys.';

  @override
  String get qrScanPrompt => 'Richte die Kamera auf den QR deines Buddys';

  @override
  String get qrScanSubtitle => 'QR eines Tauchgangs oder Profils';

  @override
  String get qrNotOurs => 'Dieser QR ist nicht von DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Erlaube den Kamerazugriff in den Einstellungen, um einen QR zu scannen.';

  @override
  String get chooseDiveTitle => 'Tauchgang wählen';

  @override
  String get diveFromBuddyTitle => 'Tauchgang von einem Buddy';

  @override
  String sharesDiveWithYou(String name) {
    return '$name teilt einen Tauchgang mit dir';
  }

  @override
  String get looksLikeSameDive => 'Sieht nach demselben Tauchgang aus';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Wird dein Tauchgang Nr. $number';
  }

  @override
  String get sharedDiveEditHint =>
      'Tiefe und Zeit kannst du später anpassen: jeder Taucher hat seine eigenen.';

  @override
  String get sharedDivePrivacy =>
      'Wer mit dir getaucht ist, sieht dein Profil und diesen Tauchgang: Ort, Datum, Tiefe, Zeit, Profil und Foto. Deine Notizen siehst nur du.';

  @override
  String linkDivesBody(String name) {
    return 'Deine Daten bleiben gleich. $name bekommt eine Buddy-Anfrage, und sobald sie angenommen ist, seid ihr gegenseitig Buddys.';
  }

  @override
  String get compareYours => 'Deiner';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Beginn';

  @override
  String get compareDepth => 'Tiefe';

  @override
  String get compareTime => 'Zeit';

  @override
  String get linkDivesAction => 'Tauchgänge verknüpfen';

  @override
  String get differentDiveAction => 'Das ist ein anderer Tauchgang';

  @override
  String get addToMyLogAction => 'In mein Logbuch';

  @override
  String get declineAction => 'Ablehnen';

  @override
  String get ownDiveScanned => 'Das ist dein eigener Tauchgang.';

  @override
  String get ownProfileScanned => 'Das ist dein eigener Code.';

  @override
  String get diveAlreadyInLog =>
      'Dieser Tauchgang ist in deinem Logbuch schon verknüpft.';

  @override
  String couldNotOpenDive(String error) {
    return 'Tauchgang konnte nicht geöffnet werden: $error';
  }

  @override
  String get diveAddedFromBuddy => 'Tauchgang zum Logbuch hinzugefügt';

  @override
  String get divesLinked => 'Tauchgänge verknüpft';

  @override
  String buddyTaggedYou(String name) {
    return '$name hat dich bei einem Tauchgang markiert';
  }

  @override
  String get viewAction => 'Ansehen';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buddy-Anfragen',
      one: '1 Buddy-Anfrage',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Buddys';

  @override
  String get addToListAction => 'Hinzufügen';

  @override
  String wantsToBeBuddy(String name) {
    return '$name möchte dich als Buddy hinzufügen';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Anfrage vom $date';
  }

  @override
  String get acceptBuddyAction => 'Hinzufügen';

  @override
  String get divedTogetherSection => 'Zusammen getaucht';

  @override
  String get notDivedYetSection => 'Noch nicht zusammen getaucht';

  @override
  String get namedBuddiesSection => 'Per Name hinzugefügt';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge zusammen',
      one: '1 Tauchgang zusammen',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Einladen';

  @override
  String inviteMessage(String link) {
    return 'Lass uns unsere Logbücher in DiveBubble führen und unsere Tauchgänge verknüpfen. Füg mich als Buddy hinzu: $link';
  }

  @override
  String get noBuddiesYet => 'Noch keine Buddys';

  @override
  String get noBuddiesBody =>
      'Zeig nach einem Tauchgang seinen QR deinen Buddys oder teile deinen Buddy-Code.';

  @override
  String get diverProfileTitle => 'Taucherprofil';

  @override
  String get notDivedTogetherYet => 'Ihr seid noch nicht zusammen getaucht';

  @override
  String get addBuddyStep1Title => 'Du sendest eine Anfrage';

  @override
  String addBuddyStep1Body(String name) {
    return '$name bekommt eine Benachrichtigung';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name bestätigt';
  }

  @override
  String get addBuddyStep2Body => 'Dann seht ihr gegenseitig eure Profile';

  @override
  String get addBuddyStep3Title => 'Taucht und markiert euch';

  @override
  String get addBuddyStep3Body => 'Aus deiner Liste, ohne QR';

  @override
  String get logStaysClosed =>
      'Dein Logbuch bleibt geschlossen, bis jeder von euch es selbst öffnet.';

  @override
  String get addToBuddiesAction => 'Zu Buddys hinzufügen';

  @override
  String get buddyRequestSent => 'Anfrage gesendet';

  @override
  String buddyAdded(String name) {
    return '$name ist jetzt bei deinen Buddys';
  }

  @override
  String get buddyCodeHint =>
      'Mit diesem QR fügen dich Buddys hinzu.\nJede Anfrage bestätigst du selbst.';

  @override
  String get scanBuddyQrAction => 'QR eines Buddys scannen';

  @override
  String buddyCodeShareText(String link) {
    return 'Füg mich als Buddy bei DiveBubble hinzu: $link';
  }

  @override
  String diveShareText(String link) {
    return 'Unser Tauchgang in DiveBubble: $link';
  }

  @override
  String get removeBuddyAction => 'Aus Buddys entfernen';

  @override
  String removeBuddyConfirm(String name) {
    return '$name aus deinen Buddys entfernen? Verknüpfte Tauchgänge bleiben verknüpft.';
  }

  @override
  String get leaveDiveAction => 'Tauchgang verlassen';

  @override
  String get leaveDiveConfirm =>
      'Der Tauchgang bleibt in deinem Logbuch, ist aber nicht mehr mit den Einträgen deiner Buddys verknüpft.';

  @override
  String get yourBuddiesLabel => 'Deine Buddys';

  @override
  String get getsDiveSuggested => 'Bekommt den Tauchgang vorgeschlagen';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
      zero: 'Noch niemand',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anfragen',
      one: '1 Anfrage',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours Std.';
  }

  @override
  String showAllCount(int count) {
    return 'Alle $count zeigen';
  }

  @override
  String get suggestedLabel => 'Vorgeschlagen';

  @override
  String get showProfileAction => 'Profil zeigen';

  @override
  String get addLevelRow => 'Level hinzufügen';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile',
      one: '1 Teil',
      zero: 'Noch nichts',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Wer was sieht';

  @override
  String get privacyRowSubtitle => 'Profil, Logbuch und Name in Links';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsRowSubtitle => 'Sprache, Benachrichtigungen, Konto';

  @override
  String get privacyProfileSection => 'Mein Profil per Link';

  @override
  String get privacyBuddiesOption => 'Buddys';

  @override
  String get privacyProfileBuddiesHint =>
      'Die Seite zeigt nur deinen Namen; Buddys sehen dein Profil in der App';

  @override
  String get privacyAnyoneWithLink => 'Alle mit dem Link';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Profil und Tauchstatistik auf der Seite. Praktisch, um es einem Tauchcenter zu zeigen';

  @override
  String get privacyLogSection => 'Mein Logbuch';

  @override
  String get privacyOnlyMe => 'Nur ich';

  @override
  String get privacyOnlyMeHint => 'Buddys sehen nur gemeinsame Tauchgänge';

  @override
  String get privacyLogBuddiesHint => 'Alle meine Tauchgänge, ohne Notizen';

  @override
  String get linkNameLabel => 'Name in Links';

  @override
  String get linkNameHint =>
      'Wer von dir einen Link oder QR bekommt, sieht ihn im Browser. Ein Spitzname geht auch.';

  @override
  String get couldNotSave =>
      'Speichern fehlgeschlagen. Prüfe die Verbindung und versuch es erneut.';

  @override
  String get openInBrowserTitle => 'Im Browser öffnen';

  @override
  String get openInBrowserSubtitle =>
      'Um dein Profil einem Tauchcenter zu zeigen';

  @override
  String get browserShowsTitle => 'Was der Browser zeigt';

  @override
  String get browserShowsProfile =>
      'Name aus Links, Stadt, Sprachen, Level, Zertifizierungen, Anzahl Tauchgänge, maximale Tiefe und letzter Tauchgang. Logbuch und Zertifikatsnummern bleiben verborgen.';

  @override
  String get browserShowsName =>
      'Nur den Namen aus Links und eine Einladung, die App zu installieren.';

  @override
  String get seeHowItLooks => 'Ansehen, wie es aussieht';

  @override
  String buddyLogSection(String name) {
    return 'Logbuch von $name';
  }

  @override
  String get shareDiveTitle => 'Tauchgang teilen';

  @override
  String get shareCardPhoto => 'Foto';

  @override
  String get shareCardChart => 'Profil';

  @override
  String get buddyNamesOnCard => 'Buddy-Namen auf der Karte';

  @override
  String get hiddenByDefault => 'Standardmäßig ausgeblendet';

  @override
  String get shareImageAction => 'Bild teilen';

  @override
  String get divedTogetherShowQr => 'Zusammen getaucht? QR zeigen';

  @override
  String get cardDepthLabel => 'Tiefe';

  @override
  String get cardTimeLabel => 'Zeit';

  @override
  String get cardWaterLabel => 'Wasser';

  @override
  String cardTogether(String names) {
    return 'Zusammen: $names';
  }

  @override
  String get garminImportTitle => 'Tauchgänge von einer Garmin-Uhr';

  @override
  String get garminImportBody =>
      'Öffne den Tauchgang auf connect.garmin.com im Browser, klicke auf das Zahnrad und wähle „Original exportieren“. Importiere die Datei dann hier oder teile sie vom Handy aus mit DiveBubble.';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get storedOnThisPhoneNotice => 'Nur auf diesem Handy gespeichert';

  @override
  String get signInToKeepReason =>
      'Kostenlos. Die Tauchgänge auf diesem Handy wandern in dein Konto.';

  @override
  String get signInToLinkReason =>
      'Zum Verknüpfen mit Buddys brauchst du ein Konto. Es ist kostenlos, und die Tauchgänge auf dem Handy wandern mit.';

  @override
  String get signInToImportReason =>
      'Zum Importieren einer Datei brauchst du ein Konto. Es ist kostenlos, und die Tauchgänge auf dem Handy wandern mit.';

  @override
  String get savedOnThisPhoneTitle => 'Auf diesem Handy gespeichert';

  @override
  String get savedOnThisPhoneBody =>
      'Ohne Konto bleiben deine Tauchgänge nur hier: Sie kommen nicht auf ein neues Handy mit und sind weg, wenn du die App löschst. Melde dich an, um sie in deinem Konto zu behalten, es ist kostenlos.';

  @override
  String get continueWithoutAccount => 'Ohne Konto weiter';

  @override
  String get anotherComputerBody =>
      'Per Bluetooth geht vorerst nur Shearwater. Sag uns, welchen du hast, damit wir wissen, was als Nächstes kommt';

  @override
  String get tellComputerTitle => 'Welchen Computer hast du?';

  @override
  String get tellComputerHint => 'z. B. Suunto D5';

  @override
  String get tellComputerThanks =>
      'Danke! Das hilft uns zu entscheiden, welche Computer als Nächstes kommen.';

  @override
  String get sendAction => 'Senden';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge sind nur auf diesem Handy',
      one: '1 Tauchgang ist nur auf diesem Handy',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Dein Logbuch bleibt auf diesem Handy';

  @override
  String get guestAccountBody =>
      'Ein kostenloses Konto bewahrt sie beim Handywechsel auf und lässt dich Tauchgänge mit Buddys verknüpfen, deinen QR zeigen und dein Profil teilen.';

  @override
  String get importNeedsConnection =>
      'Keine Verbindung. Dateien werden auf unserem Server gelesen, daher braucht der Import Internet. Versuch es wieder, wenn du online bist.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Tauchplätze in $country';
  }

  @override
  String get chooseDivesToLoadTitle => 'Welche Tauchgänge laden?';

  @override
  String get chooseDivesToLoadBody =>
      'Neue Tauchgänge seit dem letzten Laden sind angehakt. Tauchgänge, die schon im Logbuch sind, sind markiert.';

  @override
  String get inLogLabel => 'Im Logbuch';

  @override
  String get updateChartLabel => 'Profil aktualisieren';

  @override
  String get pickAllAction => 'Alle auswählen';

  @override
  String get pickNoneAction => 'Alle abwählen';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge laden',
      one: '$count Tauchgang laden',
      zero: 'Tauchgänge wählen',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Anderes Nitrox…';

  @override
  String get trimixAction => 'Trimix…';

  @override
  String get nitroxTitle => 'Nitrox';

  @override
  String get trimixTitle => 'Trimix';

  @override
  String get oxygenLabel => 'Sauerstoff';

  @override
  String get heliumLabel => 'Helium';

  @override
  String get nitroxRule => 'Von 21 bis 100%';

  @override
  String get trimixRule => 'Sauerstoff ab 5%, Helium ab 1%, zusammen bis 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge im Logbuch haben ein Profil bekommen',
      one: '$count Tauchgang im Logbuch hat ein Profil bekommen',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name ist dann nicht mehr dein Buddy und kann dir keine Anfragen oder Tauchgänge mehr schicken. Rückgängig machen kannst du das unter Blockierte Nutzer.';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spezialkurse',
      one: '$count Spezialkurs',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'Neuigkeiten';

  @override
  String get whatsNewBody =>
      'Ein neues Tauchprofil mit mehr Daten von deinem Computer. So bekommst du es für früher geladene Tauchgänge:';

  @override
  String get whatsNewLoadAgain => 'Lade die Tauchgänge von deinem Computer';

  @override
  String get whatsNewImportAgain => 'Importiere die Datei erneut';

  @override
  String get whatsNewNoDuplicates =>
      'Deine Tauchgänge werden nicht doppelt angelegt, nur ihre Daten werden aktualisiert.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tauchgänge aktualisiert',
      one: '$count Tauchgang aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Tastatur ausblenden';
}
