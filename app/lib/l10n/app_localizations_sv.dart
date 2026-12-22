// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'En enkel dyklogg. Hämta dyk från din dator och koppla ihop dem med dina buddies.';

  @override
  String get diveIn => 'Logga in';

  @override
  String get skipForNow => 'Hoppa över';

  @override
  String get signIn => 'Logga in';

  @override
  String get enterYourEmail => 'Ange din e-post';

  @override
  String get enterCodeSentToYou => 'Ange koden vi skickade';

  @override
  String get continueWithGoogle => 'Fortsätt med Google';

  @override
  String get continueWithApple => 'Fortsätt med Apple';

  @override
  String get continueWithEmail => 'Fortsätt med e-post';

  @override
  String enterCodeSentTo(String email) {
    return 'Ange koden som skickades till $email';
  }

  @override
  String get verify => 'Verifiera';

  @override
  String get useADifferentEmail => 'Använd en annan e-post';

  @override
  String get email => 'E-post';

  @override
  String get sendCode => 'Skicka kod';

  @override
  String get useADifferentSignInMethod => 'Använd en annan inloggningsmetod';

  @override
  String get stayInTheLoop => 'Håll dig uppdaterad';

  @override
  String get pushPermissionBody =>
      'Få aviseringar om nya meddelanden, ändringar i resor och vem som ansluter sig till din skjuts. Du kan stänga av det när som helst i profilinställningarna.';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get notNow => 'Inte nu';

  @override
  String get addYourCertifications => 'Lägg till dina certifieringar';

  @override
  String get certificationsOnboardingBody =>
      'Din nivå visar andra dykare att du är redo för en resa, och vissa resor kräver en lägsta nivå för att delta. Du kan lägga till eller ändra det när som helst från din profil.';

  @override
  String get level => 'Nivå';

  @override
  String get pleaseSelectALevel => 'Välj en nivå';

  @override
  String get selectLevel => 'Välj nivå';

  @override
  String get agencyOptional => 'Organisation (valfritt)';

  @override
  String get notSet => 'Inte angivet';

  @override
  String get certificationNumberOptional => 'Certifieringsnummer (valfritt)';

  @override
  String get saveAndContinue => 'Spara och fortsätt';

  @override
  String errorWithMessage(String error) {
    return 'Fel: $error';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String get you => 'Du';

  @override
  String get diver => 'Dykare';

  @override
  String get searchBubbles => 'Sök bland Bubbles';

  @override
  String get noMatches => 'Inga träffar.';

  @override
  String get share => 'Dela';

  @override
  String get documentFallbackName => 'Dokument.pdf';

  @override
  String get copiedToClipboard => 'Kopierat';

  @override
  String get deleteThisMessageTitle => 'Ta bort det här meddelandet?';

  @override
  String get deleteThisMessageBody =>
      'Detta kan inte ångras — det tas bort för alla i detta Bubble.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'Kunde inte ta bort meddelandet: $error';
  }

  @override
  String couldNotReact(String error) {
    return 'Kunde inte reagera: $error';
  }

  @override
  String get reply => 'Svara';

  @override
  String get copyText => 'Kopiera text';

  @override
  String get report => 'Anmäl';

  @override
  String get removeDocumentFirst =>
      'Ta bort dokumentet först för att lägga till foton.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'Endast $max bilagor tillåtna per meddelande.';
  }

  @override
  String get documentOnlyOnItsOwn =>
      'Ett dokument kan bara skickas för sig själv.';

  @override
  String get someFilesTooLarge => 'Vissa filer är för stora.';

  @override
  String couldNotSendAttachment(String error) {
    return 'Kunde inte skicka bilagan: $error';
  }

  @override
  String get noMessagesYet => 'Inga meddelanden än';

  @override
  String get tripCancelledReadOnly =>
      'Den här resan har ställts in — chatten är skrivskyddad.';

  @override
  String replyingTo(String name) {
    return 'Svarar till $name';
  }

  @override
  String get captionOptional => 'Bildtext (valfritt)';

  @override
  String get messageHint => 'Meddelande';

  @override
  String get messageDeleted => 'Meddelandet togs bort';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count bilagor';
  }

  @override
  String get photoLabel => '📷 Foto';

  @override
  String get videoLabel => '🎬 Video';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'Nya meddelanden';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Anmäl meddelande';

  @override
  String get detailsOptional => 'Detaljer (valfritt)';

  @override
  String get sendReport => 'Skicka anmälan';

  @override
  String get reportSentThankYou => 'Anmälan skickad — tack.';

  @override
  String couldNotSendReport(String error) {
    return 'Kunde inte skicka anmälan: $error';
  }

  @override
  String get thankYou => 'Tack!';

  @override
  String get giveFeedback => 'Ge feedback';

  @override
  String get howUsefulQuestion =>
      'Hur användbar var DiveBubble för den här resan?';

  @override
  String get whatDidHelpQuestion => 'Vad hjälpte DiveBubble dig med?';

  @override
  String get whatShouldImproveQuestion => 'Vad bör vi förbättra?';

  @override
  String get optionalHintText => 'Valfritt';

  @override
  String get canContactAboutFeedback => 'Får vi kontakta dig om din feedback?';

  @override
  String get submitFeedback => 'Skicka feedback';

  @override
  String couldNotSendFeedback(String error) {
    return 'Kunde inte skicka feedback: $error';
  }

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Trakasserier';

  @override
  String get reportReasonInappropriateContent => 'Olämpligt innehåll';

  @override
  String get reportReasonOther => 'Annat';

  @override
  String get helpedWithTripInformation => 'Reseinformation';

  @override
  String get helpedWithChattingWithParticipants => 'Chatta med deltagare';

  @override
  String get helpedWithFindingTransport => 'Hitta transport';

  @override
  String get helpedWithFindingBuddy => 'Hitta buddy';

  @override
  String get helpedWithNothingYet => 'Inget än';

  @override
  String couldNotSharePhoto(String error) {
    return 'Kunde inte dela foto: $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Kunde inte dela video: $error';
  }

  @override
  String get couldNotLoadVideo => 'Kunde inte läsa in video';

  @override
  String couldNotLoadMedia(String error) {
    return 'Kunde inte läsa in media: $error';
  }

  @override
  String get noPhotosOrVideosSharedYet => 'Inga foton eller videor delade än';

  @override
  String couldNotLoadFiles(String error) {
    return 'Kunde inte läsa in filer: $error';
  }

  @override
  String get noFilesSharedYet => 'Inga filer delade än';

  @override
  String couldNotLoadLinks(String error) {
    return 'Kunde inte läsa in länkar: $error';
  }

  @override
  String get noLinksSharedYet => 'Inga länkar delade än';

  @override
  String get shareToABubble => 'Dela till ett Bubble';

  @override
  String get noBubblesYet => 'Inga Bubbles än';

  @override
  String get joinATripToShareInto =>
      'Gå med i en resa för att få ett Bubble att dela till.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Dykloggbok';

  @override
  String get profileTabTitle => 'Profil';

  @override
  String get signInToSeeYourTrips => 'Logga in för att se dina resor';

  @override
  String get logInToViewTripsBody =>
      'Logga in för att se resorna du gått med i och deras gruppchattar.';

  @override
  String get startYourFirstBubble => 'Starta ditt första Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Skapa en resa eller gå med via en kod — chatt, transport och resedetaljer på ett ställe.';

  @override
  String get createTrip => 'Skapa resa';

  @override
  String get joinTrip => 'Gå med';

  @override
  String get chatTabLabel => 'Chatt';

  @override
  String get transportTabLabel => 'Transport';

  @override
  String get buddyTabLabel => 'Buddy';

  @override
  String get expensesTabLabel => 'Utgifter';

  @override
  String get archive => 'Arkivera';

  @override
  String get unarchive => 'Återställ från arkiv';

  @override
  String get cancelTrip => 'Ställ in resa';

  @override
  String get leave => 'Lämna';

  @override
  String couldNotArchive(String error) {
    return 'Kunde inte arkivera: $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'Kunde inte återställa från arkiv: $error';
  }

  @override
  String get leaveBubbleTitle => 'Lämna det här Bubble?';

  @override
  String get leaveBubbleBody =>
      'Du förlorar din plats och kan gå med igen senare om det finns plats.';

  @override
  String couldNotLeave(String error) {
    return 'Kunde inte lämna: $error';
  }

  @override
  String get cancelTripTitle => 'Ställa in den här resan?';

  @override
  String get cancelTripBody =>
      'Alla deltagare behåller Bubble för att se chatthistoriken, men ingen — inte heller du — kan längre skicka meddelanden, gå med eller ordna transport. Detta kan inte ångras.';

  @override
  String get neverMind => 'Strunt i det';

  @override
  String couldNotCancel(String error) {
    return 'Kunde inte ställa in: $error';
  }

  @override
  String get cancelledStatus => 'Inställd';

  @override
  String get pastStatus => 'Avslutad';

  @override
  String get activeStatus => 'Aktiv';

  @override
  String get archivedChats => 'Arkiverade chattar';

  @override
  String get noArchivedChats => 'Inga arkiverade chattar';

  @override
  String get archivedChatsEmptyBody =>
      'Bubbles du arkiverar visas här — svep eller återställ för att få tillbaka en.';

  @override
  String get typeOfferRide => 'Erbjuder skjuts';

  @override
  String get typeShareRental => 'Delar en hyrbil';

  @override
  String get carCancelledByOrganizer =>
      'Den här bilen ställdes in av arrangören.';

  @override
  String get noTransportWasArranged => 'Ingen transport ordnades';

  @override
  String get beFirstToShareTransport => 'Bli först med att dela transport';

  @override
  String get tripCancelledSimple => 'Den här resan har ställts in.';

  @override
  String get offerRideOrShareRental =>
      'Erbjud skjuts eller dela en hyrbil så att andra kan haka på.';

  @override
  String get addTransportInfo => 'Lägg till transport';

  @override
  String seatsTakenLabel(int joined, int total) {
    return '$joined av $total platser upptagna';
  }

  @override
  String get joinedStatus => 'Med';

  @override
  String get fullStatus => 'Fullt';

  @override
  String get organizerLabel => 'Arrangör';

  @override
  String get organizerYou => 'Arrangör · Du';

  @override
  String get joinedDivers => 'Anslutna dykare';

  @override
  String get noOneHasJoinedYet => 'Ingen har anslutit sig än';

  @override
  String get cancelCarOffer => 'Ställ in bil';

  @override
  String get leaveCar => 'Lämna bilen';

  @override
  String get join => 'Gå med';

  @override
  String get seatsOptional => 'Platser (valfritt)';

  @override
  String get detailsTimePickupOptional =>
      'Detaljer — tid, upphämtningsplats (valfritt)';

  @override
  String get add => 'Lägg till';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'Den här buddygruppen ställdes in av arrangören.';

  @override
  String get noBuddyRequestsWereMade => 'Inga buddyförfrågningar gjordes';

  @override
  String get beFirstToLookForBuddy => 'Bli först med att leta efter en buddy';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Efterlys en buddy så att andra kan följa med dig på det här dyket.';

  @override
  String get requestABuddy => 'Hitta buddy';

  @override
  String get buddyRequestTitle => 'Buddyförfrågan';

  @override
  String divesCountLabel(int count) {
    return '$count dyk';
  }

  @override
  String get creatorLabel => 'Skapare';

  @override
  String get creatorYou => 'Skapare · Du';

  @override
  String get groupLabel => 'Grupp';

  @override
  String get cancelBuddyRequest => 'Ställ in förfrågan';

  @override
  String get leaveBuddyGroup => 'Lämna gruppen';

  @override
  String get otherDiversWillSeeRequest =>
      'Andra dykare på den här resan ser din förfrågan och kan ansluta sig.';

  @override
  String get request => 'Skicka';

  @override
  String get about => 'Om appen';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get gearLockerTitle => 'Utrustningsskåp';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total i skåpet';
  }

  @override
  String get clearCacheTitle => 'Rensa cache?';

  @override
  String get clearCacheBody =>
      'Detta tar bort nedladdade foton och filer från den här enheten. Inget tas bort från själva resechattarna — filer laddas bara ner igen nästa gång du öppnar dem.';

  @override
  String get clear => 'Rensa';

  @override
  String get cacheCleared => 'Cachen rensad.';

  @override
  String couldNotClearCache(String error) {
    return 'Kunde inte rensa cachen: $error';
  }

  @override
  String get storageTitle => 'Lagring';

  @override
  String get clearCacheRow => 'Rensa cache';

  @override
  String get clearCacheSubtitle =>
      'Tar bort nedladdade chattfoton och -filer från den här enheten';

  @override
  String couldNotUnblock(String error) {
    return 'Kunde inte häva blockering: $error';
  }

  @override
  String get blockedUsersTitle => 'Blockerade användare';

  @override
  String get noBlockedUsers => 'Inga blockerade användare.';

  @override
  String get unblock => 'Häv blockering';

  @override
  String get copyEmailAddress => 'Kopiera e-postadress';

  @override
  String get emailAddressCopied => 'E-postadress kopierad';

  @override
  String get legalTitle => 'Juridiskt';

  @override
  String get termsOfService => 'Användarvillkor';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get contactSupport => 'Kontakta support';

  @override
  String get addADive => 'Lägg till ett dyk';

  @override
  String get updateLevelTitle => 'Uppdatera nivå';

  @override
  String get save => 'Spara';

  @override
  String get addSpeciality => 'Lägg till specialitet';

  @override
  String get specialityName => 'Namn på specialitet';

  @override
  String get notificationsTitle => 'Aviseringar';

  @override
  String get pushNotificationsLabel => 'Push-aviseringar';

  @override
  String get pushDisabledInSystemSettings =>
      'Inaktiverat i systeminställningarna — aktivera DiveBubble-aviseringar där först';

  @override
  String get tapToEnableNotifications => 'Tryck för att aktivera aviseringar';

  @override
  String get newMessagesTripUpdatesEtc =>
      'Nya meddelanden, resändringar och mer';

  @override
  String get verified => 'Verifierad';

  @override
  String get addCertificate => 'Lägg till certifikat';

  @override
  String get blockThisUserTitle => 'Blockera den här användaren?';

  @override
  String get blockUserBody =>
      'Du kommer inte längre se deras meddelanden i delade resechattar. Du kan ångra detta från Profil → Blockerade användare.';

  @override
  String get block => 'Blockera';

  @override
  String get blockUserTooltip => 'Blockera användare';

  @override
  String get blockedManageBody =>
      'Blockerad. Hantera under Profil → Blockerade användare.';

  @override
  String couldNotBlockUser(String error) {
    return 'Kunde inte blockera användaren: $error';
  }

  @override
  String get bioLabel => 'Bio';

  @override
  String get divesLabel => 'Dyk';

  @override
  String get languagesLabel => 'Språk';

  @override
  String get memberSinceLabel => 'Medlem sedan';

  @override
  String get editProfileTitle => 'Redigera profil';

  @override
  String get displayNameLabel => 'Visningsnamn';

  @override
  String get displayNameHelper =>
      'Visas för andra dykare istället för ditt riktiga namn';

  @override
  String get pleaseEnterDisplayName => 'Ange ett visningsnamn';

  @override
  String get locationLabel => 'Plats';

  @override
  String get useCurrentLocationTooltip => 'Använd nuvarande plats';

  @override
  String get unloggedDivesLabel => 'Ologgade dyk';

  @override
  String get unloggedDivesHelper =>
      'Dyk du inte har lagt till i din dykloggbok — visas tillsammans med den som ditt totala antal';

  @override
  String get allDivesAreLogged => 'Alla mina dyk är loggade';

  @override
  String get selectLanguages => 'Välj språk';

  @override
  String get zeroOutUnloggedDivesTitle => 'Nollställa ologgade dyk?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'Detta nollställer talet ovan. Dina loggboksposter påverkas inte — endast det manuellt angivna antalet ändras.';

  @override
  String get zeroOut => 'Nollställ';

  @override
  String get editDiveTitle => 'Redigera dyk';

  @override
  String get addDiveTitle => 'Lägg till dyk';

  @override
  String get computerDataLockedNotice =>
      'Djup, tid och temperatur kom från din dykdator och kan inte ändras här.';

  @override
  String get dateLabel => 'Datum';

  @override
  String get timeLabel => 'Tid';

  @override
  String get maxDepthLabel => 'Maxdjup';

  @override
  String get avgDepthLabel => 'Snittdjup';

  @override
  String get durationLabel => 'Varaktighet';

  @override
  String get minTemperatureLabel => 'Min. temperatur';

  @override
  String get minTempLabel => 'Min. temp.';

  @override
  String get maxTempLabel => 'Max. temp.';

  @override
  String get countryLabel => 'Land';

  @override
  String get diveSiteLabel => 'Dykplats';

  @override
  String get notesLabel => 'Anteckningar';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get deleteThisDiveTitle => 'Ta bort det här dyket?';

  @override
  String get cantBeUndone => 'Detta kan inte ångras.';

  @override
  String get gearEssentialSection => 'GRUNDLÄGGANDE';

  @override
  String get gearAdditionalSection => 'ÖVRIGT';

  @override
  String get addItem => 'Lägg till föremål';

  @override
  String get gearOwned => 'Har';

  @override
  String get gearMissing => 'Saknas';

  @override
  String get gearUsuallyRent => 'Hyr oftast';

  @override
  String get addItemSheetBody =>
      'För allt utöver det grundläggande — lampa, actionkamera, boj...';

  @override
  String get itemNameLabel => 'Namn på föremål';

  @override
  String get gearItemBoots => 'Dykstövlar';

  @override
  String get gearItemFins => 'Fenor';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Shorty-våtdräkt 5mm';

  @override
  String get gearItemWetsuit5mm => 'Våtdräkt 5mm';

  @override
  String get gearItemWetsuit7mm => 'Våtdräkt 7mm';

  @override
  String get gearItemWetsuit9mm => 'Våtdräkt 9mm';

  @override
  String get gearItemSemidrySuit => 'Halvtorrdräkt';

  @override
  String get gearItemDrySuit => 'Torrdräkt';

  @override
  String get gearItemHelmet => 'Hjälm';

  @override
  String get gearItemGloves => 'Handskar';

  @override
  String get gearItemRegulator => 'Regulator';

  @override
  String get gearItemComputer => 'Dykdator';

  @override
  String get gearItemMask => 'Mask';

  @override
  String get shareToBubble => 'Dela till Bubble';

  @override
  String get sourceLabel => 'Källa';

  @override
  String get importedValue => 'Importerat';

  @override
  String get manualValue => 'Manuellt';

  @override
  String diveOnDate(String date) {
    return 'Dyk den $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get sharedToBubble => 'Delat till Bubble';

  @override
  String couldNotShare(String error) {
    return 'Kunde inte dela: $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'Du har inte gått med i något Bubble än.';

  @override
  String selectedCountLabel(int count) {
    return '$count valda';
  }

  @override
  String get noDivesLoggedYet => 'Inga dyk loggade än';

  @override
  String get addDiveOrImportBody =>
      'Lägg till ett dyk för hand, eller importera en dykloggfil.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ta bort $count dyk?',
      one: 'Ta bort $count dyk?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kunde inte ta bort $count dyk: $error',
      one: 'Kunde inte ta bort $count dyk: $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'Kunde inte ta bort: $error';
  }

  @override
  String get addADiveManually => 'Lägg till ett dyk manuellt';

  @override
  String get importADiveLogFile => 'Importera en dykloggfil';

  @override
  String get importFormatsSubtitle =>
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV eller en Diving Log 6-export';

  @override
  String get csvColumnFormatTitle => 'CSV-kolumnformat';

  @override
  String get csvColumnFormatBody =>
      'Första raden måste vara en rubrikrad med dessa kolumnnamn (valfri ordning, endast \"date\" krävs):\n\ndate (ÅÅÅÅ-MM-DD)\ntime (TT:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Uppfattat';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk importerade',
      one: '$count dyk importerat',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nya dyk importerade, $skipped redan loggade',
      one: '$count nytt dyk importerat, $skipped redan loggat',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'Kunde inte importera: $error';
  }

  @override
  String get unknownError => 'okänt fel';

  @override
  String get updateUnloggedCountPromptBody =>
      'Om några av dessa redan räknats i din profil, uppdatera den under Redigera profil.';

  @override
  String get editProfileAction => 'Redigera profil';

  @override
  String get depthLabel => 'Djup';

  @override
  String get temperatureLabel => 'Temperatur';

  @override
  String get dragToInspectHint => 'Dra över profilen';

  @override
  String get analyzeChartAction => 'Analysera';

  @override
  String get depthAxisLegend => 'Djup, m';

  @override
  String get decoStopLegend => 'Dekostopp';

  @override
  String get chartGridToggle => 'Rutnät';

  @override
  String get chartZoomHint =>
      'Nyp för att zooma, flytta med två fingrar, dubbeltryck återställer';

  @override
  String get done => 'Klar';

  @override
  String get searchLanguages => 'Sök språk';

  @override
  String get languageSettingsTitle => 'Språk';

  @override
  String get guest => 'Gäst';

  @override
  String get certificationsSectionTitle => 'Certifieringar';

  @override
  String get update => 'Uppdatera';

  @override
  String get specialtiesSectionTitle => 'Specialiteter';

  @override
  String get gearSectionTitle => 'Utrustning';

  @override
  String get couldNotUploadPhoto => 'Kunde inte ladda upp foto';

  @override
  String get couldNotRemovePhoto => 'Kunde inte ta bort foto';

  @override
  String get changePhoto => 'Byt foto';

  @override
  String get removePhoto => 'Ta bort foto';

  @override
  String get diveOut => 'Logga ut';

  @override
  String get deleteAccountTitle => 'Ta bort konto?';

  @override
  String get deleteAccountBody =>
      'Detta anonymiserar ditt konto permanent och ställer in alla resor du arrangerar. Detta kan inte ångras.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'Kunde inte ta bort kontot: $error';
  }

  @override
  String get deleteAccountRow => 'Ta bort konto';

  @override
  String get noExpensesYet => 'Inga utgifter än';

  @override
  String get logSharedCostBody =>
      'Registrera en delad kostnad så att alla vet vad de är skyldiga.';

  @override
  String get addExpenseCta => 'Lägg till utgift';

  @override
  String get addExpenseTitle => 'Lägg till utgift';

  @override
  String get editExpenseTitle => 'Redigera utgift';

  @override
  String get allSettledUp => 'Allt är reglerat';

  @override
  String get allSettledUpPeriod => 'Allt är reglerat.';

  @override
  String youAreOwedAmount(String amount) {
    return 'Du får $amount';
  }

  @override
  String youOweAmount(String amount) {
    return 'Du är skyldig $amount';
  }

  @override
  String youOweName(String name) {
    return 'Du är skyldig $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name är skyldig dig';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Betalat av $name · $date';
  }

  @override
  String get balanceTitle => 'Saldo';

  @override
  String get markSettled => 'Markera som reglerad';

  @override
  String couldNotSettle(String error) {
    return 'Kunde inte reglera: $error';
  }

  @override
  String get titleFieldLabel => 'Titel';

  @override
  String get amountLabel => 'Belopp';

  @override
  String get paidByLabel => 'Betalat av';

  @override
  String get splitEqual => 'Lika';

  @override
  String get splitShares => 'Andelar';

  @override
  String get splitExact => 'Exakt';

  @override
  String get splitBetweenLabel => 'Dela mellan';

  @override
  String get fullyAssigned => 'Helt fördelat';

  @override
  String remainingToAssign(String amount) {
    return 'Kvar att fördela: $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Fyll i en titel, ett belopp och minst en deltagare.';

  @override
  String get enterExactAmountForEveryone =>
      'Ange ett exakt belopp för alla valda.';

  @override
  String get exactAmountsMustAddUp =>
      'De exakta beloppen måste summera till totalbeloppet.';

  @override
  String get deleteExpenseTitle => 'Ta bort den här utgiften?';

  @override
  String get deleteExpenseBody =>
      'Den tas bort från saldot för alla. Detta kan inte ångras.';

  @override
  String get editTripTitle => 'Redigera resa';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Ladda upp upp till $max foton.';
  }

  @override
  String get titleIsRequired => 'Titel krävs';

  @override
  String get locationIsRequired => 'Plats krävs';

  @override
  String get dateIsRequired => 'Datum krävs';

  @override
  String get meetingTimeLabel => 'Mötestid';

  @override
  String get meetingTimeIsRequired => 'Mötestid krävs';

  @override
  String get endDateOptionalLabel => 'Slutdatum (valfritt, flerdagarsresor)';

  @override
  String get meetingPointOptionalLabel => 'Mötesplats (valfritt)';

  @override
  String get descriptionOptionalLabel => 'Beskrivning (valfritt)';

  @override
  String get requiredLevelLabel => 'Nödvändig nivå';

  @override
  String get openToAll => 'Öppen för alla';

  @override
  String get minDepthMLabel => 'Min. djup (m)';

  @override
  String get maxDepthMLabel => 'Max. djup (m)';

  @override
  String get minDivesLabel => 'Min. dyk';

  @override
  String get maxDivesLabel => 'Max. dyk';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Endast $max foton tillåtna per resa';
  }

  @override
  String get selectADate => 'Välj ett datum';

  @override
  String get selectATime => 'Välj en tid';

  @override
  String get enterBookingCodeTitle => 'Ange bokningskod';

  @override
  String get bookingCodeDialogBody =>
      'Bokade du en resa hos ett dykcenter på deras egen webbplats? Ange koden du fick för att gå med i deras Bubble här.';

  @override
  String get bookingCodeLabel => 'Bokningskod';

  @override
  String get bookingCodeHint => 't.ex. 8XK2NPQ4';

  @override
  String get managePhotos => 'Hantera foton';

  @override
  String get editButtonLabel => 'Redigera';

  @override
  String get peopleTabLabel => 'Personer';

  @override
  String get mediaTabLabel => 'Media';

  @override
  String get filesTabLabel => 'Filer';

  @override
  String get linksTabLabel => 'Länkar';

  @override
  String get meetingPointSectionLabel => 'MÖTESPLATS';

  @override
  String get aboutThisDive => 'Om det här dyket';

  @override
  String get levelSectionLabel => 'NIVÅ';

  @override
  String get depthSectionLabel => 'DJUP';

  @override
  String get divesSectionLabel => 'DYK';

  @override
  String get durationSectionLabel => 'VARAKTIGHET';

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
    return 'Upp till $max m';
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
      other: '$n dyk',
      one: '$n dyk',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max dyk';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'Upp till $max dyk';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return '$min+ dyk';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar',
      one: '$days dag',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Dykcenter';

  @override
  String get bookNowLabel => 'Boka nu';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Boka nu — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'Jag har en bokningskod';

  @override
  String get privateTripAskOrganizer =>
      'Det här är en privat resa — be arrangören om en inbjudningskod eller länk.';

  @override
  String get iHaveAnInviteCode => 'Jag har en inbjudningskod';

  @override
  String get inviteCodeSectionLabel => 'INBJUDNINGSKOD';

  @override
  String get shareInviteTooltip => 'Dela inbjudan';

  @override
  String get shareInviteLink => 'Dela inbjudningslänk';

  @override
  String get copyInviteLink => 'Kopiera inbjudningslänk';

  @override
  String get copyBookingCode => 'Kopiera bokningskod';

  @override
  String get unmute => 'Slå på ljud';

  @override
  String get mute => 'Tysta';

  @override
  String get tripCancelledSnackbar => 'Resan inställd';

  @override
  String get diveInToBubble => 'Gå till Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer har gått med',
      one: '$count person har gått med',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count av $max personer har gått med',
      one: '$count av $max person har gått med',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Organisation';

  @override
  String get websiteLabel => 'Webbplats';

  @override
  String get phoneLabel => 'Telefon';

  @override
  String get emailLabel => 'E-post';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (systemstandard)';
  }

  @override
  String get chooseYourLanguageTitle => 'Välj ditt språk';

  @override
  String get chooseYourLanguageBody =>
      'Du kan alltid ändra detta senare i profilinställningarna.';

  @override
  String get loadDivesAction => 'Hämta';

  @override
  String get recordDiveAction => 'Anteckna';

  @override
  String get recentDivesTitle => 'Senaste dyken';

  @override
  String get seeAllAction => 'Alla';

  @override
  String get allDivesTitle => 'Alla dyk';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dyk',
      one: 'dyk',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'länder',
      one: 'land',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'under vatten';

  @override
  String get deepestLabel => 'maxdjup';

  @override
  String hoursShort(int count) {
    return '$count h';
  }

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get retry => 'Försök igen';

  @override
  String diveNumberTitle(int number) {
    return 'Dyk nr $number';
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
  String get avgDepthShort => 'Medel';

  @override
  String get diveTimeLabel => 'Tid';

  @override
  String get gasLabel => 'Gas';

  @override
  String get gasAir => 'Luft';

  @override
  String get decoLabel => 'Deko';

  @override
  String get decoNone => 'Nej';

  @override
  String get ndlDecoTab => 'NDL / Deko';

  @override
  String ndlReadout(int minutes) {
    return 'NDL $minutes min';
  }

  @override
  String decoReadout(String depth) {
    return 'deko $depth';
  }

  @override
  String newDiveTitle(int number) {
    return 'Nytt dyk nr $number';
  }

  @override
  String get startTimeLabel => 'Start';

  @override
  String get siteLabel => 'Dykplats';

  @override
  String get recentSitesLabel => 'Senaste platser';

  @override
  String get depthMetersLabel => 'Djup, m';

  @override
  String get diveTimeMinutesLabel => 'Tid, min';

  @override
  String get minTempFieldLabel => 'Min. temp., °C';

  @override
  String get gasOther => 'Annan';

  @override
  String get addPhotoAction => 'Foto';

  @override
  String get addBuddyAction => 'Buddy';

  @override
  String get buddiesTitle => 'Buddies';

  @override
  String get checkNumberError => 'Kontrollera siffran';

  @override
  String get waitingToUpload => 'Sparat på telefonen, väntar på uppladdning';

  @override
  String diveNotUploaded(String reason) {
    return 'Inte uppladdat: $reason';
  }

  @override
  String get offlineNotice => 'Du är offline. Nya dyk sparas på telefonen.';

  @override
  String get chooseFromLibrary => 'Välj från biblioteket';

  @override
  String get takeAPhoto => 'Ta ett foto';

  @override
  String get recentBuddiesLabel => 'Senaste dyken';

  @override
  String get frequentBuddiesLabel => 'Oftast';

  @override
  String get otherBuddiesLabel => 'Alla andra';

  @override
  String get searchOrAddBuddyHint => 'Sök eller lägg till ett namn';

  @override
  String addBuddyNamed(String name) {
    return 'Lägg till \"$name\"';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk',
      one: '$count dyk',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Hämta dyk';

  @override
  String get searchingComputerTitle => 'Letar efter din dator';

  @override
  String get searchingComputerBody =>
      'Slå på Bluetooth på din Shearwater och håll den nära telefonen';

  @override
  String get foundNearbyLabel => 'Hittade i närheten';

  @override
  String get tapToLoad => 'Tryck för att hämta dyk';

  @override
  String lastLoadedOn(String date) {
    return 'Senast hämtat $date';
  }

  @override
  String get anotherComputerTitle => 'En annan dator';

  @override
  String get importFileAction => 'Importera en fil';

  @override
  String get computerNotFoundAction => 'Den hittar inte min Shearwater';

  @override
  String get whatToCheck => 'Vad du kan kontrollera';

  @override
  String get cantSeeComputerTitle => 'Ser inte din Shearwater';

  @override
  String get couldNotConnectComputerTitle => 'Kunde inte ansluta';

  @override
  String get computerConnectionLostTitle => 'Anslutningen bröts';

  @override
  String get bluetoothOffTitle => 'Bluetooth är avstängt på telefonen';

  @override
  String get bluetoothNotAllowedTitle => 'Bluetooth är inte tillåtet';

  @override
  String get bluetoothNotSupportedTitle =>
      'Den här telefonen saknar Bluetooth för dykdatorer';

  @override
  String get oneOfThreeHelps => 'Något av de här tre brukar hjälpa';

  @override
  String get tipTurnOnTitle => 'Slå på Bluetooth i datorns meny';

  @override
  String get tipTurnOnBody => 'Det stängs av av sig självt efter en stund';

  @override
  String get tipCloseAppsTitle => 'Stäng andra dykappar';

  @override
  String get tipCloseAppsBody => 'Datorn pratar bara med en app åt gången';

  @override
  String get tipAllowTitle => 'Kontrollera Bluetooth på telefonen';

  @override
  String get tipAllowBody =>
      'Det ska vara påslaget och tillåtet för DiveBubble i telefonens inställningar';

  @override
  String get openSettingsAction => 'Öppna inställningar';

  @override
  String get stillStuckTitle => 'Fungerade det inte?';

  @override
  String get fromComputersAppBody => 'Från din dators egen app';

  @override
  String get recordByHandAction => 'Skriv in för hand';

  @override
  String get computerDataLaterBody => 'Datorns data kan läggas till senare';

  @override
  String get searchAgainAction => 'Sök igen';

  @override
  String connectingTo(String name) {
    return 'Ansluter till $name';
  }

  @override
  String get readingDivesTitle => 'Läser dyk';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk lästa',
      one: '$count dyk läst',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Håll datorn nära telefonen. Det tar ungefär 10 sekunder per dyk.';

  @override
  String get firstLoadHint =>
      'De nyaste dyken kommer först, så du kan sluta när som helst.';

  @override
  String get stopReadingAction => 'Stoppa';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nya dyk',
      one: '$count nytt dyk',
      zero: 'Inga nya dyk',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk att komplettera',
      one: '$count dyk att komplettera',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog =>
      'Resten finns redan i din logg, så vi hoppar över dem';

  @override
  String get allDivesInLog => 'Allt på den här datorn finns redan i din logg';

  @override
  String get readingStoppedNotice => 'Du stoppade före slutet. Det här lästes.';

  @override
  String get connectionLostNotice =>
      'Anslutningen bröts. Det här lästes, hämta igen för att få resten.';

  @override
  String get inLogWithoutChart => 'I loggen, men utan profil';

  @override
  String completesYourDive(int number) {
    return 'Kompletterar ditt dyk nr $number';
  }

  @override
  String get completeDiveNote =>
      'Vi lägger till profilen och datorns data. Plats, foto, buddies och anteckningar förblir dina.';

  @override
  String saveCount(int count) {
    return 'Spara: $count';
  }

  @override
  String get checkAllDivesAction => 'Kontrollera alla dyk på datorn';

  @override
  String get divesSavedTitle => 'Dyk sparade';

  @override
  String get whereDidYouDive => 'Var dök du? Du kan också fylla i det senare.';

  @override
  String get siteNameHint => 'Namn';

  @override
  String get qrPageTitle => 'Dykt tillsammans';

  @override
  String get qrShowTab => 'Visa QR';

  @override
  String get qrScanTab => 'Skanna';

  @override
  String get qrOtherDive => 'Annat';

  @override
  String get qrHint => 'En kod för hela gruppen.\nFungerar även utan internet.';

  @override
  String get qrAlreadyInDive => 'Redan med i det här dyket';

  @override
  String get sendLinkAction => 'Skicka länk';

  @override
  String get qrNoDivesYet =>
      'Logga ett dyk först och visa sedan dess QR för dina buddies.';

  @override
  String get qrScanPrompt => 'Rikta kameran mot din buddys QR';

  @override
  String get qrScanSubtitle => 'En QR från ett dyk eller en profil fungerar';

  @override
  String get qrNotOurs => 'Den här QR-koden är inte från DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Tillåt kameran i Inställningar för att skanna en QR.';

  @override
  String get chooseDiveTitle => 'Välj ett dyk';

  @override
  String get diveFromBuddyTitle => 'Dyk från en buddy';

  @override
  String sharesDiveWithYou(String name) {
    return '$name delar ett dyk med dig';
  }

  @override
  String get looksLikeSameDive => 'Det ser ut som samma dyk';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Blir ditt dyk nr $number';
  }

  @override
  String get sharedDiveEditHint =>
      'Du kan justera djup och tid senare: varje dykare har sina egna.';

  @override
  String get sharedDivePrivacy =>
      'De som var med på dyket ser din profil och det här dyket: plats, datum, djup, tid, profil och foto. Bara du ser dina anteckningar.';

  @override
  String linkDivesBody(String name) {
    return 'Dina data ändras inte. $name får en buddyförfrågan, och när den är godkänd blir ni varandras buddies.';
  }

  @override
  String get compareYours => 'Ditt';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Start';

  @override
  String get compareDepth => 'Djup';

  @override
  String get compareTime => 'Tid';

  @override
  String get linkDivesAction => 'Koppla ihop dyk';

  @override
  String get differentDiveAction => 'Det är ett annat dyk';

  @override
  String get addToMyLogAction => 'Lägg till i min logg';

  @override
  String get declineAction => 'Avböj';

  @override
  String get ownDiveScanned => 'Det är ditt eget dyk.';

  @override
  String get ownProfileScanned => 'Det är din egen kod.';

  @override
  String get diveAlreadyInLog => 'Det här dyket är redan kopplat i din logg.';

  @override
  String couldNotOpenDive(String error) {
    return 'Kunde inte öppna dyket: $error';
  }

  @override
  String get diveAddedFromBuddy => 'Dyket har lagts till i din logg';

  @override
  String get divesLinked => 'Dyken är ihopkopplade';

  @override
  String buddyTaggedYou(String name) {
    return '$name har taggat dig i ett dyk';
  }

  @override
  String get viewAction => 'Visa';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buddyförfrågningar',
      one: '1 buddyförfrågan',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Buddies';

  @override
  String get addToListAction => 'Lägg till';

  @override
  String wantsToBeBuddy(String name) {
    return '$name vill lägga till dig som buddy';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Förfrågan från $date';
  }

  @override
  String get acceptBuddyAction => 'Lägg till';

  @override
  String get divedTogetherSection => 'Dykt tillsammans';

  @override
  String get notDivedYetSection => 'Inte dykt tillsammans än';

  @override
  String get namedBuddiesSection => 'Tillagda med namn';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk tillsammans',
      one: '1 dyk tillsammans',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Bjud in';

  @override
  String inviteMessage(String link) {
    return 'Vi kan föra våra dykloggar i DiveBubble och koppla ihop våra dyk. Lägg till mig som buddy: $link';
  }

  @override
  String get noBuddiesYet => 'Inga buddies än';

  @override
  String get noBuddiesBody =>
      'Efter ett dyk kan du visa dess QR för dina buddies eller dela din buddykod.';

  @override
  String get diverProfileTitle => 'Dykarprofil';

  @override
  String get notDivedTogetherYet => 'Ni har inte dykt tillsammans än';

  @override
  String get addBuddyStep1Title => 'Du skickar en förfrågan';

  @override
  String addBuddyStep1Body(String name) {
    return '$name får en avisering';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name bekräftar';
  }

  @override
  String get addBuddyStep2Body => 'Sedan ser ni varandras profiler';

  @override
  String get addBuddyStep3Title => 'Dyk och tagga varandra';

  @override
  String get addBuddyStep3Body => 'Välj från din lista, utan QR';

  @override
  String get logStaysClosed =>
      'Din logg förblir stängd tills var och en av er själv öppnar den.';

  @override
  String get addToBuddiesAction => 'Lägg till som buddy';

  @override
  String get buddyRequestSent => 'Förfrågan skickad';

  @override
  String buddyAdded(String name) {
    return '$name finns nu bland dina buddies';
  }

  @override
  String get buddyCodeHint =>
      'Buddies lägger till dig med den här QR-koden.\nDu bekräftar varje förfrågan själv.';

  @override
  String get scanBuddyQrAction => 'Skanna en buddys QR';

  @override
  String buddyCodeShareText(String link) {
    return 'Lägg till mig som buddy på DiveBubble: $link';
  }

  @override
  String diveShareText(String link) {
    return 'Vårt dyk i DiveBubble: $link';
  }

  @override
  String get removeBuddyAction => 'Ta bort som buddy';

  @override
  String removeBuddyConfirm(String name) {
    return 'Ta bort $name från dina buddies? Ihopkopplade dyk förblir ihopkopplade.';
  }

  @override
  String get leaveDiveAction => 'Lämna det här dyket';

  @override
  String get leaveDiveConfirm =>
      'Dyket stannar i din logg, men kopplas inte längre ihop med dina buddies poster.';

  @override
  String get yourBuddiesLabel => 'Dina buddies';

  @override
  String get getsDiveSuggested => 'Får dyket föreslaget';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer',
      one: '1 person',
      zero: 'Ingen än',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count förfrågningar',
      one: '1 förfrågan',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours h';
  }

  @override
  String showAllCount(int count) {
    return 'Visa alla $count';
  }

  @override
  String get suggestedLabel => 'Föreslagen';

  @override
  String get showProfileAction => 'Visa profil';

  @override
  String get addLevelRow => 'Lägg till din nivå';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saker',
      one: '1 sak',
      zero: 'Inget än',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Vem ser vad';

  @override
  String get privacyRowSubtitle => 'Profil, logg och namn i länkar';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get settingsRowSubtitle => 'Språk, aviseringar, konto';

  @override
  String get privacyProfileSection => 'Min profil via länk';

  @override
  String get privacyBuddiesOption => 'Buddies';

  @override
  String get privacyProfileBuddiesHint =>
      'Sidan visar bara ditt namn; buddies ser din profil i appen';

  @override
  String get privacyAnyoneWithLink => 'Alla med länken';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Profil och dykstatistik på sidan. Smidigt att visa ett dykcenter';

  @override
  String get privacyLogSection => 'Min logg';

  @override
  String get privacyOnlyMe => 'Bara jag';

  @override
  String get privacyOnlyMeHint => 'Buddies ser bara dyk ni gjort tillsammans';

  @override
  String get privacyLogBuddiesHint => 'Alla mina dyk, utan anteckningar';

  @override
  String get linkNameLabel => 'Namn i länkar';

  @override
  String get linkNameHint =>
      'De du ger en länk eller QR ser det i en webbläsare. Ett smeknamn fungerar också.';

  @override
  String get couldNotSave =>
      'Kunde inte spara. Kontrollera anslutningen och försök igen.';

  @override
  String get openInBrowserTitle => 'Öppna i en webbläsare';

  @override
  String get openInBrowserSubtitle =>
      'För att visa din profil för ett dykcenter';

  @override
  String get browserShowsTitle => 'Vad en webbläsare visar';

  @override
  String get browserShowsProfile =>
      'Namn från länkar, stad, språk, nivå, certifieringar, antal dyk, maxdjup och datum för senaste dyket. Din logg och certifikatnummer förblir dolda.';

  @override
  String get browserShowsName =>
      'Bara namnet från länkar och en inbjudan att installera appen.';

  @override
  String get seeHowItLooks => 'Se hur det ser ut';

  @override
  String buddyLogSection(String name) {
    return '${name}s logg';
  }

  @override
  String get shareDiveTitle => 'Dela dyk';

  @override
  String get shareCardPhoto => 'Foto';

  @override
  String get shareCardChart => 'Profil';

  @override
  String get buddyNamesOnCard => 'Buddynamn på kortet';

  @override
  String get hiddenByDefault => 'Dolda som standard';

  @override
  String get shareImageAction => 'Dela bild';

  @override
  String get divedTogetherShowQr => 'Dykt tillsammans? Visa QR';

  @override
  String get cardDepthLabel => 'djup';

  @override
  String get cardTimeLabel => 'tid';

  @override
  String get cardWaterLabel => 'vatten';

  @override
  String cardTogether(String names) {
    return 'Tillsammans: $names';
  }

  @override
  String get garminImportTitle => 'Dyk från en Garmin-klocka';

  @override
  String get garminImportBody =>
      'Öppna dyket på connect.garmin.com i en webbläsare, klicka på kugghjulet och välj Exportera original. Importera sedan filen här, eller dela den till DiveBubble från telefonen.';

  @override
  String get openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String get storedOnThisPhoneNotice => 'Sparat bara på den här telefonen';

  @override
  String get signInToKeepReason =>
      'Det är gratis. Dyken på den här telefonen flyttas till ditt konto.';

  @override
  String get signInToLinkReason =>
      'För att koppla ihop dyk med buddies behöver du ett konto. Det är gratis, och dyken på telefonen följer med.';

  @override
  String get signInToImportReason =>
      'För att importera en fil behöver du ett konto. Det är gratis, och dyken på telefonen följer med.';

  @override
  String get savedOnThisPhoneTitle => 'Sparat på den här telefonen';

  @override
  String get savedOnThisPhoneBody =>
      'Utan konto finns dina dyk bara här: De följer inte med till en ny telefon och försvinner om du tar bort appen. Logga in för att spara dem i ditt konto, det är gratis.';

  @override
  String get continueWithoutAccount => 'Fortsätt utan konto';

  @override
  String get anotherComputerBody =>
      'Bluetooth fungerar än så länge bara med Shearwater. Berätta vilken du har, så vet vi vad vi ska lägga till';

  @override
  String get tellComputerTitle => 'Vilken dator har du?';

  @override
  String get tellComputerHint => 't.ex. Suunto D5';

  @override
  String get tellComputerThanks =>
      'Tack! Det hjälper oss att välja vilka datorer vi lägger till härnäst.';

  @override
  String get sendAction => 'Skicka';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk finns bara på den här telefonen',
      one: '1 dyk finns bara på den här telefonen',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Din logg stannar på den här telefonen';

  @override
  String get guestAccountBody =>
      'Ett gratis konto sparar dem när du byter telefon och låter dig koppla ihop dyk med buddies, visa din QR och dela din profil.';

  @override
  String get importNeedsConnection =>
      'Ingen anslutning. Filer läses på vår server, så import kräver internet. Försök igen när du är online.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Platser i $country';
  }

  @override
  String get chooseDivesToLoadTitle => 'Vilka dyk ska laddas?';

  @override
  String get chooseDivesToLoadBody =>
      'Nya dyk sedan förra laddningen är ikryssade. Dyk som redan finns i loggboken är markerade.';

  @override
  String get inLogLabel => 'I loggboken';

  @override
  String get updateChartLabel => 'Uppdatera profil';

  @override
  String get pickAllAction => 'Välj alla';

  @override
  String get pickNoneAction => 'Avmarkera alla';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ladda $count dyk',
      one: 'Ladda $count dyk',
      zero: 'Välj dyk',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Annan nitrox…';

  @override
  String get trimixAction => 'Trimix…';

  @override
  String get nitroxTitle => 'Nitrox';

  @override
  String get trimixTitle => 'Trimix';

  @override
  String get oxygenLabel => 'Syrgas';

  @override
  String get heliumLabel => 'Helium';

  @override
  String get nitroxRule => 'Från 21 till 100%';

  @override
  String get trimixRule =>
      'Syrgas från 5%, helium från 1%, tillsammans högst 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk i loggboken fick en graf',
      one: '$count dyk i loggboken fick en graf',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name försvinner från dina buddies och kan inte skicka förfrågningar eller föreslå dyk. Du kan ångra det under Blockerade användare.';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count specialkurser',
      one: '$count specialkurs',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'Nyheter';

  @override
  String get whatsNewBody =>
      'En ny dykprofil med mer data från din dykdator. Så här får du den för dyk som hämtats tidigare:';

  @override
  String get whatsNewLoadAgain => 'Hämta dyk från din dykdator';

  @override
  String get whatsNewImportAgain => 'Importera filen igen';

  @override
  String get whatsNewNoDuplicates =>
      'Dina dyk dubbleras inte, bara deras data uppdateras.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dyk uppdaterade',
      one: '$count dyk uppdaterat',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Dölj tangentbord';
}
