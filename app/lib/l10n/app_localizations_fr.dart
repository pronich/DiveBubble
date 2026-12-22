// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'Un carnet de plongée simple. Charge tes plongées depuis ton ordinateur et lie-les à tes buddies.';

  @override
  String get diveIn => 'Connexion';

  @override
  String get skipForNow => 'Plus tard';

  @override
  String get signIn => 'Connexion';

  @override
  String get enterYourEmail => 'Entre ton e-mail';

  @override
  String get enterCodeSentToYou => 'Entre le code qu\'on t\'a envoyé';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get continueWithEmail => 'Continuer avec l\'e-mail';

  @override
  String enterCodeSentTo(String email) {
    return 'Entre le code envoyé à $email';
  }

  @override
  String get verify => 'Vérifier';

  @override
  String get useADifferentEmail => 'Utiliser une autre adresse e-mail';

  @override
  String get email => 'E-mail';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get useADifferentSignInMethod => 'Utiliser un autre mode de connexion';

  @override
  String get stayInTheLoop => 'Reste informé';

  @override
  String get pushPermissionBody =>
      'Sois averti des nouveaux messages, des changements de trip et de qui rejoint tes trajets. Tu peux désactiver ça à tout moment dans les réglages du profil.';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get addYourCertifications => 'Ajoute tes certifications';

  @override
  String get certificationsOnboardingBody =>
      'Ton niveau montre aux autres plongeurs que tu es prêt pour un trip, et certains trips demandent un niveau minimum pour y participer. Tu peux l\'ajouter ou le modifier à tout moment depuis ton profil.';

  @override
  String get level => 'Niveau';

  @override
  String get pleaseSelectALevel => 'Sélectionne un niveau';

  @override
  String get selectLevel => 'Sélectionner un niveau';

  @override
  String get agencyOptional => 'Organisme (optionnel)';

  @override
  String get notSet => 'Non défini';

  @override
  String get certificationNumberOptional =>
      'Numéro de certification (optionnel)';

  @override
  String get saveAndContinue => 'Enregistrer et continuer';

  @override
  String errorWithMessage(String error) {
    return 'Erreur : $error';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get you => 'Toi';

  @override
  String get diver => 'Plongeur';

  @override
  String get searchBubbles => 'Rechercher des Bubbles';

  @override
  String get noMatches => 'Aucun résultat.';

  @override
  String get share => 'Partager';

  @override
  String get documentFallbackName => 'Document.pdf';

  @override
  String get copiedToClipboard => 'Copié';

  @override
  String get deleteThisMessageTitle => 'Supprimer ce message ?';

  @override
  String get deleteThisMessageBody =>
      'Cette action est irréversible — il sera supprimé pour tout le monde dans ce Bubble.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'Impossible de supprimer le message : $error';
  }

  @override
  String couldNotReact(String error) {
    return 'Impossible de réagir : $error';
  }

  @override
  String get reply => 'Répondre';

  @override
  String get copyText => 'Copier le texte';

  @override
  String get report => 'Signaler';

  @override
  String get removeDocumentFirst =>
      'Retire d\'abord le document pour ajouter des photos.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'Seulement $max pièces jointes autorisées par message.';
  }

  @override
  String get documentOnlyOnItsOwn =>
      'Un document ne peut être envoyé que seul.';

  @override
  String get someFilesTooLarge => 'Certains fichiers sont trop volumineux.';

  @override
  String couldNotSendAttachment(String error) {
    return 'Impossible d\'envoyer la pièce jointe : $error';
  }

  @override
  String get noMessagesYet => 'Pas encore de messages';

  @override
  String get tripCancelledReadOnly =>
      'Ce trip a été annulé — le chat est en lecture seule.';

  @override
  String replyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String get captionOptional => 'Légende (optionnel)';

  @override
  String get messageHint => 'Message';

  @override
  String get messageDeleted => 'Message supprimé';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count pièces jointes';
  }

  @override
  String get photoLabel => '📷 Photo';

  @override
  String get videoLabel => '🎬 Vidéo';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'Nouveaux messages';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Signaler le message';

  @override
  String get detailsOptional => 'Détails (optionnel)';

  @override
  String get sendReport => 'Envoyer le signalement';

  @override
  String get reportSentThankYou => 'Signalement envoyé — merci.';

  @override
  String couldNotSendReport(String error) {
    return 'Impossible d\'envoyer le signalement : $error';
  }

  @override
  String get thankYou => 'Merci !';

  @override
  String get giveFeedback => 'Donner ton avis';

  @override
  String get howUsefulQuestion =>
      'DiveBubble t\'a-t-il été utile pour ce trip ?';

  @override
  String get whatDidHelpQuestion => 'Avec quoi DiveBubble t\'a-t-il aidé ?';

  @override
  String get whatShouldImproveQuestion => 'Que devrions-nous améliorer ?';

  @override
  String get optionalHintText => 'Optionnel';

  @override
  String get canContactAboutFeedback =>
      'Peut-on te contacter à propos de ton avis ?';

  @override
  String get submitFeedback => 'Envoyer l\'avis';

  @override
  String couldNotSendFeedback(String error) {
    return 'Impossible d\'envoyer l\'avis : $error';
  }

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Harcèlement';

  @override
  String get reportReasonInappropriateContent => 'Contenu inapproprié';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get helpedWithTripInformation => 'Informations sur le trip';

  @override
  String get helpedWithChattingWithParticipants =>
      'Discuter avec les participants';

  @override
  String get helpedWithFindingTransport => 'Trouver un transport';

  @override
  String get helpedWithFindingBuddy => 'Trouver un buddy';

  @override
  String get helpedWithNothingYet => 'Rien pour l\'instant';

  @override
  String couldNotSharePhoto(String error) {
    return 'Impossible de partager la photo : $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Impossible de partager la vidéo : $error';
  }

  @override
  String get couldNotLoadVideo => 'Impossible de charger la vidéo';

  @override
  String couldNotLoadMedia(String error) {
    return 'Impossible de charger les médias : $error';
  }

  @override
  String get noPhotosOrVideosSharedYet =>
      'Aucune photo ou vidéo partagée pour l\'instant';

  @override
  String couldNotLoadFiles(String error) {
    return 'Impossible de charger les fichiers : $error';
  }

  @override
  String get noFilesSharedYet => 'Aucun fichier partagé pour l\'instant';

  @override
  String couldNotLoadLinks(String error) {
    return 'Impossible de charger les liens : $error';
  }

  @override
  String get noLinksSharedYet => 'Aucun lien partagé pour l\'instant';

  @override
  String get shareToABubble => 'Partager dans un Bubble';

  @override
  String get noBubblesYet => 'Pas encore de Bubbles';

  @override
  String get joinATripToShareInto =>
      'Rejoins un trip pour avoir un Bubble dans lequel partager.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Carnet';

  @override
  String get profileTabTitle => 'Profil';

  @override
  String get signInToSeeYourTrips => 'Connecte-toi pour voir tes trips';

  @override
  String get logInToViewTripsBody =>
      'Connecte-toi pour voir les trips que tu as rejoints et leurs chats de groupe.';

  @override
  String get startYourFirstBubble => 'Lance ton premier Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Crée un trip ou rejoins-en un avec un code — chat, transport et détails du trip au même endroit.';

  @override
  String get createTrip => 'Créer un trip';

  @override
  String get joinTrip => 'Rejoindre';

  @override
  String get chatTabLabel => 'Chat';

  @override
  String get transportTabLabel => 'Transport';

  @override
  String get buddyTabLabel => 'Buddy';

  @override
  String get expensesTabLabel => 'Dépenses';

  @override
  String get archive => 'Archiver';

  @override
  String get unarchive => 'Désarchiver';

  @override
  String get cancelTrip => 'Annuler le trip';

  @override
  String get leave => 'Quitter';

  @override
  String couldNotArchive(String error) {
    return 'Impossible d\'archiver : $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'Impossible de désarchiver : $error';
  }

  @override
  String get leaveBubbleTitle => 'Quitter ce Bubble ?';

  @override
  String get leaveBubbleBody =>
      'Tu perdras ta place et pourras la reprendre plus tard s\'il reste de la place.';

  @override
  String couldNotLeave(String error) {
    return 'Impossible de quitter : $error';
  }

  @override
  String get cancelTripTitle => 'Annuler ce trip ?';

  @override
  String get cancelTripBody =>
      'Chaque participant garde le Bubble pour voir l\'historique du chat, mais personne — toi y compris — ne pourra plus envoyer de messages, rejoindre ou organiser de transport. Cette action est irréversible.';

  @override
  String get neverMind => 'Laisser tomber';

  @override
  String couldNotCancel(String error) {
    return 'Impossible d\'annuler : $error';
  }

  @override
  String get cancelledStatus => 'Annulé';

  @override
  String get pastStatus => 'Passé';

  @override
  String get activeStatus => 'Actif';

  @override
  String get archivedChats => 'Chats archivés';

  @override
  String get noArchivedChats => 'Aucun chat archivé';

  @override
  String get archivedChatsEmptyBody =>
      'Les Bubbles que tu archives apparaissent ici — glisse ou désarchive pour en récupérer un.';

  @override
  String get typeOfferRide => 'Je propose une place';

  @override
  String get typeShareRental => 'Je partage une location';

  @override
  String get carCancelledByOrganizer =>
      'Cette voiture a été annulée par l\'organisateur.';

  @override
  String get noTransportWasArranged => 'Aucun transport n\'a été organisé';

  @override
  String get beFirstToShareTransport =>
      'Sois le premier à partager un transport';

  @override
  String get tripCancelledSimple => 'Ce trip a été annulé.';

  @override
  String get offerRideOrShareRental =>
      'Propose une place ou partage une location pour que d\'autres te rejoignent.';

  @override
  String get addTransportInfo => 'Ajouter un transport';

  @override
  String seatsTakenLabel(int joined, int total) {
    return '$joined places prises sur $total';
  }

  @override
  String get joinedStatus => 'Inscrit';

  @override
  String get fullStatus => 'Complet';

  @override
  String get organizerLabel => 'Organisateur';

  @override
  String get organizerYou => 'Organisateur · Toi';

  @override
  String get joinedDivers => 'Plongeurs inscrits';

  @override
  String get noOneHasJoinedYet => 'Personne n\'a encore rejoint';

  @override
  String get cancelCarOffer => 'Annuler la voiture';

  @override
  String get leaveCar => 'Quitter la voiture';

  @override
  String get join => 'Rejoindre';

  @override
  String get seatsOptional => 'Places (optionnel)';

  @override
  String get detailsTimePickupOptional =>
      'Détails — horaire, point de rendez-vous (optionnel)';

  @override
  String get add => 'Ajouter';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'Ce groupe buddy a été annulé par l\'organisateur.';

  @override
  String get noBuddyRequestsWereMade =>
      'Aucune demande de buddy n\'a été faite';

  @override
  String get beFirstToLookForBuddy => 'Sois le premier à chercher un buddy';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Demande un buddy pour que d\'autres puissent te rejoindre pour cette plongée.';

  @override
  String get requestABuddy => 'Demander un buddy';

  @override
  String get buddyRequestTitle => 'Demande de buddy';

  @override
  String divesCountLabel(int count) {
    return '$count plongées';
  }

  @override
  String get creatorLabel => 'Créateur';

  @override
  String get creatorYou => 'Créateur · Toi';

  @override
  String get groupLabel => 'Groupe';

  @override
  String get cancelBuddyRequest => 'Annuler la demande';

  @override
  String get leaveBuddyGroup => 'Quitter le groupe';

  @override
  String get otherDiversWillSeeRequest =>
      'Les autres plongeurs de ce trip verront ta demande et pourront te rejoindre.';

  @override
  String get request => 'Envoyer';

  @override
  String get about => 'À propos';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get gearLockerTitle => 'Casier matériel';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total dans le casier';
  }

  @override
  String get clearCacheTitle => 'Vider le cache ?';

  @override
  String get clearCacheBody =>
      'Cela supprime les photos et fichiers téléchargés sur cet appareil. Rien n\'est supprimé des chats de trip eux-mêmes — les fichiers seront simplement retéléchargés la prochaine fois que tu les ouvres.';

  @override
  String get clear => 'Vider';

  @override
  String get cacheCleared => 'Cache vidé.';

  @override
  String couldNotClearCache(String error) {
    return 'Impossible de vider le cache : $error';
  }

  @override
  String get storageTitle => 'Stockage';

  @override
  String get clearCacheRow => 'Vider le cache';

  @override
  String get clearCacheSubtitle =>
      'Supprime les photos et fichiers de chat téléchargés sur cet appareil';

  @override
  String couldNotUnblock(String error) {
    return 'Impossible de débloquer : $error';
  }

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get noBlockedUsers => 'Aucun utilisateur bloqué.';

  @override
  String get unblock => 'Débloquer';

  @override
  String get copyEmailAddress => 'Copier l\'adresse e-mail';

  @override
  String get emailAddressCopied => 'Adresse e-mail copiée';

  @override
  String get legalTitle => 'Mentions légales';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get contactSupport => 'Contacter le support';

  @override
  String get addADive => 'Ajouter une plongée';

  @override
  String get updateLevelTitle => 'Mettre à jour le niveau';

  @override
  String get save => 'Enregistrer';

  @override
  String get addSpeciality => 'Ajouter une spécialité';

  @override
  String get specialityName => 'Nom de la spécialité';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get pushNotificationsLabel => 'Notifications push';

  @override
  String get pushDisabledInSystemSettings =>
      'Désactivées dans les réglages système — active d\'abord les notifications DiveBubble là-bas';

  @override
  String get tapToEnableNotifications =>
      'Appuie pour activer les notifications';

  @override
  String get newMessagesTripUpdatesEtc =>
      'Nouveaux messages, mises à jour des trips et plus';

  @override
  String get verified => 'Vérifié';

  @override
  String get addCertificate => 'Ajouter un certificat';

  @override
  String get blockThisUserTitle => 'Bloquer cet utilisateur ?';

  @override
  String get blockUserBody =>
      'Tu ne verras plus ses messages dans les chats de trip partagés. Tu peux annuler ça depuis Profil → Utilisateurs bloqués.';

  @override
  String get block => 'Bloquer';

  @override
  String get blockUserTooltip => 'Bloquer l\'utilisateur';

  @override
  String get blockedManageBody =>
      'Bloqué. Gère ça dans Profil → Utilisateurs bloqués.';

  @override
  String couldNotBlockUser(String error) {
    return 'Impossible de bloquer l\'utilisateur : $error';
  }

  @override
  String get bioLabel => 'Bio';

  @override
  String get divesLabel => 'Plongées';

  @override
  String get languagesLabel => 'Langues';

  @override
  String get memberSinceLabel => 'Membre depuis';

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get displayNameHelper =>
      'Affiché aux autres plongeurs à la place de ton vrai nom';

  @override
  String get pleaseEnterDisplayName => 'Merci d\'indiquer un nom affiché';

  @override
  String get locationLabel => 'Localisation';

  @override
  String get useCurrentLocationTooltip => 'Utiliser la position actuelle';

  @override
  String get unloggedDivesLabel => 'Plongées non enregistrées';

  @override
  String get unloggedDivesHelper =>
      'Plongées que tu n\'as pas ajoutées à ton carnet — comptabilisées avec lui dans ton total';

  @override
  String get allDivesAreLogged => 'Toutes mes plongées sont enregistrées';

  @override
  String get selectLanguages => 'Sélectionner des langues';

  @override
  String get zeroOutUnloggedDivesTitle =>
      'Remettre à zéro les plongées non enregistrées ?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'Cela remet le nombre ci-dessus à 0. Tes entrées de carnet ne sont pas affectées — seul le nombre saisi manuellement change.';

  @override
  String get zeroOut => 'Remettre à zéro';

  @override
  String get editDiveTitle => 'Modifier la plongée';

  @override
  String get addDiveTitle => 'Ajouter une plongée';

  @override
  String get computerDataLockedNotice =>
      'La profondeur, la durée et la température viennent de ton ordinateur de plongée et ne peuvent pas être modifiées ici.';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Heure';

  @override
  String get maxDepthLabel => 'Profondeur max.';

  @override
  String get avgDepthLabel => 'Profondeur moy.';

  @override
  String get durationLabel => 'Durée';

  @override
  String get minTemperatureLabel => 'Température min.';

  @override
  String get minTempLabel => 'Temp. min.';

  @override
  String get maxTempLabel => 'Temp. max.';

  @override
  String get countryLabel => 'Pays';

  @override
  String get diveSiteLabel => 'Site de plongée';

  @override
  String get notesLabel => 'Notes';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get deleteThisDiveTitle => 'Supprimer cette plongée ?';

  @override
  String get cantBeUndone => 'Cette action est irréversible.';

  @override
  String get gearEssentialSection => 'ESSENTIEL';

  @override
  String get gearAdditionalSection => 'SUPPLÉMENTAIRE';

  @override
  String get addItem => 'Ajouter un élément';

  @override
  String get gearOwned => 'Possédé';

  @override
  String get gearMissing => 'Manquant';

  @override
  String get gearUsuallyRent => 'Généralement loué';

  @override
  String get addItemSheetBody =>
      'Pour tout ce qui dépasse l\'essentiel — lampe, caméra d\'action, bouée...';

  @override
  String get itemNameLabel => 'Nom de l\'élément';

  @override
  String get gearItemBoots => 'Chaussons';

  @override
  String get gearItemFins => 'Palmes';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Combinaison shorty 5mm';

  @override
  String get gearItemWetsuit5mm => 'Combinaison 5mm';

  @override
  String get gearItemWetsuit7mm => 'Combinaison 7mm';

  @override
  String get gearItemWetsuit9mm => 'Combinaison 9mm';

  @override
  String get gearItemSemidrySuit => 'Combinaison semi-étanche';

  @override
  String get gearItemDrySuit => 'Combinaison étanche';

  @override
  String get gearItemHelmet => 'Casque';

  @override
  String get gearItemGloves => 'Gants';

  @override
  String get gearItemRegulator => 'Détendeur';

  @override
  String get gearItemComputer => 'Ordinateur de plongée';

  @override
  String get gearItemMask => 'Masque';

  @override
  String get shareToBubble => 'Partager dans Bubble';

  @override
  String get sourceLabel => 'Source';

  @override
  String get importedValue => 'Importée';

  @override
  String get manualValue => 'Manuelle';

  @override
  String diveOnDate(String date) {
    return 'Plongée du $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label : $value';
  }

  @override
  String get sharedToBubble => 'Partagé dans Bubble';

  @override
  String couldNotShare(String error) {
    return 'Impossible de partager : $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'Tu n\'as encore rejoint aucun Bubble.';

  @override
  String selectedCountLabel(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get noDivesLoggedYet => 'Aucune plongée enregistrée pour l\'instant';

  @override
  String get addDiveOrImportBody =>
      'Ajoute une plongée manuellement, ou importe un fichier de carnet de plongée.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count plongées ?',
      one: 'Supprimer $count plongée ?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossible de supprimer $count plongées : $error',
      one: 'Impossible de supprimer $count plongée : $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'Impossible de supprimer : $error';
  }

  @override
  String get addADiveManually => 'Ajouter une plongée manuellement';

  @override
  String get importADiveLogFile => 'Importer un fichier de carnet de plongée';

  @override
  String get importFormatsSubtitle =>
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV ou un export Diving Log 6';

  @override
  String get csvColumnFormatTitle => 'Format des colonnes CSV';

  @override
  String get csvColumnFormatBody =>
      'La première ligne doit être un en-tête avec ces noms de colonnes (dans n\'importe quel ordre, seul \"date\" est requis) :\n\ndate (AAAA-MM-JJ)\ntime (HH:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Compris';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées importées',
      one: '$count plongée importée',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles plongées importées, $skipped déjà enregistrées',
      one: '$count nouvelle plongée importée, $skipped déjà enregistrée',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'Impossible d\'importer : $error';
  }

  @override
  String get unknownError => 'erreur inconnue';

  @override
  String get updateUnloggedCountPromptBody =>
      'Si certaines étaient déjà comptées dans ton profil, mets-le à jour dans Modifier le profil.';

  @override
  String get editProfileAction => 'Modifier le profil';

  @override
  String get depthLabel => 'Profondeur';

  @override
  String get temperatureLabel => 'Température';

  @override
  String get dragToInspectHint => 'Fais glisser sur le profil';

  @override
  String get analyzeChartAction => 'Analyser';

  @override
  String get depthAxisLegend => 'Profondeur, m';

  @override
  String get decoStopLegend => 'Palier de déco';

  @override
  String get chartGridToggle => 'Grille';

  @override
  String get chartZoomHint =>
      'Pincez pour zoomer, déplacez à deux doigts, touchez deux fois pour revenir';

  @override
  String get done => 'Terminé';

  @override
  String get searchLanguages => 'Rechercher des langues';

  @override
  String get languageSettingsTitle => 'Langue';

  @override
  String get guest => 'Invité';

  @override
  String get certificationsSectionTitle => 'Certifications';

  @override
  String get update => 'Mettre à jour';

  @override
  String get specialtiesSectionTitle => 'Spécialités';

  @override
  String get gearSectionTitle => 'Matériel';

  @override
  String get couldNotUploadPhoto => 'Impossible d\'envoyer la photo';

  @override
  String get couldNotRemovePhoto => 'Impossible de supprimer la photo';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get removePhoto => 'Supprimer la photo';

  @override
  String get diveOut => 'Se déconnecter';

  @override
  String get deleteAccountTitle => 'Supprimer le compte ?';

  @override
  String get deleteAccountBody =>
      'Cela anonymise définitivement ton compte et annule tous les trips que tu organises. Cette action est irréversible.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'Impossible de supprimer le compte : $error';
  }

  @override
  String get deleteAccountRow => 'Supprimer le compte';

  @override
  String get noExpensesYet => 'Pas encore de dépenses';

  @override
  String get logSharedCostBody =>
      'Enregistre une dépense partagée pour que tout le monde sache ce qu\'il doit.';

  @override
  String get addExpenseCta => 'Ajouter une dépense';

  @override
  String get addExpenseTitle => 'Ajouter une dépense';

  @override
  String get editExpenseTitle => 'Modifier la dépense';

  @override
  String get allSettledUp => 'Tout est réglé';

  @override
  String get allSettledUpPeriod => 'Tout est réglé.';

  @override
  String youAreOwedAmount(String amount) {
    return 'On te doit $amount';
  }

  @override
  String youOweAmount(String amount) {
    return 'Tu dois $amount';
  }

  @override
  String youOweName(String name) {
    return 'Tu dois à $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name te doit';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Payé par $name · $date';
  }

  @override
  String get balanceTitle => 'Solde';

  @override
  String get markSettled => 'Marquer comme réglé';

  @override
  String couldNotSettle(String error) {
    return 'Impossible de régler : $error';
  }

  @override
  String get titleFieldLabel => 'Titre';

  @override
  String get amountLabel => 'Montant';

  @override
  String get paidByLabel => 'Payé par';

  @override
  String get splitEqual => 'Égal';

  @override
  String get splitShares => 'Parts';

  @override
  String get splitExact => 'Exact';

  @override
  String get splitBetweenLabel => 'Répartir entre';

  @override
  String get fullyAssigned => 'Entièrement réparti';

  @override
  String remainingToAssign(String amount) {
    return 'Reste à répartir : $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Renseigne un titre, un montant et au moins un participant.';

  @override
  String get enterExactAmountForEveryone =>
      'Indique un montant exact pour chaque personne sélectionnée.';

  @override
  String get exactAmountsMustAddUp =>
      'Les montants exacts doivent correspondre au total.';

  @override
  String get deleteExpenseTitle => 'Supprimer cette dépense ?';

  @override
  String get deleteExpenseBody =>
      'Elle sera retirée du solde pour tout le monde. Cette action est irréversible.';

  @override
  String get editTripTitle => 'Modifier le trip';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Ajoute jusqu\'à $max photos.';
  }

  @override
  String get titleIsRequired => 'Le titre est obligatoire';

  @override
  String get locationIsRequired => 'Le lieu est obligatoire';

  @override
  String get dateIsRequired => 'La date est obligatoire';

  @override
  String get meetingTimeLabel => 'Heure de rendez-vous';

  @override
  String get meetingTimeIsRequired => 'L\'heure de rendez-vous est obligatoire';

  @override
  String get endDateOptionalLabel =>
      'Date de fin (optionnel, trips de plusieurs jours)';

  @override
  String get meetingPointOptionalLabel => 'Point de rendez-vous (optionnel)';

  @override
  String get descriptionOptionalLabel => 'Description (optionnel)';

  @override
  String get requiredLevelLabel => 'Niveau requis';

  @override
  String get openToAll => 'Ouvert à tous';

  @override
  String get minDepthMLabel => 'Profondeur min. (m)';

  @override
  String get maxDepthMLabel => 'Profondeur max. (m)';

  @override
  String get minDivesLabel => 'Plongées min.';

  @override
  String get maxDivesLabel => 'Plongées max.';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Seulement $max photos autorisées par trip';
  }

  @override
  String get selectADate => 'Sélectionner une date';

  @override
  String get selectATime => 'Sélectionner une heure';

  @override
  String get enterBookingCodeTitle => 'Entrer le code de réservation';

  @override
  String get bookingCodeDialogBody =>
      'Tu as réservé un trip auprès d\'un centre de plongée sur son propre site ? Entre le code qu\'on t\'a donné pour rejoindre son Bubble ici.';

  @override
  String get bookingCodeLabel => 'Code de réservation';

  @override
  String get bookingCodeHint => 'par ex. 8XK2NPQ4';

  @override
  String get managePhotos => 'Photos';

  @override
  String get editButtonLabel => 'Modifier';

  @override
  String get peopleTabLabel => 'Participants';

  @override
  String get mediaTabLabel => 'Médias';

  @override
  String get filesTabLabel => 'Fichiers';

  @override
  String get linksTabLabel => 'Liens';

  @override
  String get meetingPointSectionLabel => 'POINT DE RENDEZ-VOUS';

  @override
  String get aboutThisDive => 'À propos de cette plongée';

  @override
  String get levelSectionLabel => 'NIVEAU';

  @override
  String get depthSectionLabel => 'PROFONDEUR';

  @override
  String get divesSectionLabel => 'PLONGÉES';

  @override
  String get durationSectionLabel => 'DURÉE';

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
    return 'Jusqu\'à $max m';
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
      other: '$n plongées',
      one: '$n plongée',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max plongées';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'Jusqu\'à $max plongées';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return '$min+ plongées';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Centre de plongée';

  @override
  String get bookNowLabel => 'Réserver';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Réserver — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'J\'ai un code de réservation';

  @override
  String get privateTripAskOrganizer =>
      'Ce trip est privé — demande à l\'organisateur un code ou un lien d\'invitation.';

  @override
  String get iHaveAnInviteCode => 'J\'ai un code d\'invitation';

  @override
  String get inviteCodeSectionLabel => 'CODE D\'INVITATION';

  @override
  String get shareInviteTooltip => 'Partager l\'invitation';

  @override
  String get shareInviteLink => 'Partager le lien d\'invitation';

  @override
  String get copyInviteLink => 'Copier le lien d\'invitation';

  @override
  String get copyBookingCode => 'Copier le code de réservation';

  @override
  String get unmute => 'Réactiver le son';

  @override
  String get mute => 'Couper le son';

  @override
  String get tripCancelledSnackbar => 'Trip annulé';

  @override
  String get diveInToBubble => 'Aller au Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes inscrites',
      one: '$count personne inscrite',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes sur $max inscrites',
      one: '$count personne sur $max inscrite',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Organisme';

  @override
  String get websiteLabel => 'Site web';

  @override
  String get phoneLabel => 'Téléphone';

  @override
  String get emailLabel => 'E-mail';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (par défaut du système)';
  }

  @override
  String get chooseYourLanguageTitle => 'Choisis ta langue';

  @override
  String get chooseYourLanguageBody =>
      'Tu pourras toujours changer ça plus tard dans les réglages du profil.';

  @override
  String get loadDivesAction => 'Charger';

  @override
  String get recordDiveAction => 'Noter';

  @override
  String get recentDivesTitle => 'Dernières plongées';

  @override
  String get seeAllAction => 'Toutes';

  @override
  String get allDivesTitle => 'Toutes les plongées';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'plongées',
      one: 'plongée',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pays',
      one: 'pays',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'sous l’eau';

  @override
  String get deepestLabel => 'prof. max.';

  @override
  String hoursShort(int count) {
    return '$count h';
  }

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String diveNumberTitle(int number) {
    return 'Plongée n° $number';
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
  String get avgDepthShort => 'Moyenne';

  @override
  String get diveTimeLabel => 'Durée';

  @override
  String get gasLabel => 'Gaz';

  @override
  String get gasAir => 'Air';

  @override
  String get decoLabel => 'Déco';

  @override
  String get decoNone => 'Non';

  @override
  String get ndlDecoTab => 'NDL / Déco';

  @override
  String ndlReadout(int minutes) {
    return 'NDL $minutes min';
  }

  @override
  String decoReadout(String depth) {
    return 'déco $depth';
  }

  @override
  String newDiveTitle(int number) {
    return 'Nouvelle plongée n° $number';
  }

  @override
  String get startTimeLabel => 'Début';

  @override
  String get siteLabel => 'Site';

  @override
  String get recentSitesLabel => 'Sites récents';

  @override
  String get depthMetersLabel => 'Profondeur, m';

  @override
  String get diveTimeMinutesLabel => 'Durée, min';

  @override
  String get minTempFieldLabel => 'Temp. min, °C';

  @override
  String get gasOther => 'Autre';

  @override
  String get addPhotoAction => 'Photo';

  @override
  String get addBuddyAction => 'Buddy';

  @override
  String get buddiesTitle => 'Buddies';

  @override
  String get checkNumberError => 'Vérifie ce nombre';

  @override
  String get waitingToUpload =>
      'Enregistrée sur le téléphone, en attente d\'envoi';

  @override
  String diveNotUploaded(String reason) {
    return 'Non envoyée : $reason';
  }

  @override
  String get offlineNotice =>
      'Tu es hors ligne. Les nouvelles plongées sont enregistrées sur le téléphone.';

  @override
  String get chooseFromLibrary => 'Choisir dans la galerie';

  @override
  String get takeAPhoto => 'Prendre une photo';

  @override
  String get recentBuddiesLabel => 'Plongées récentes';

  @override
  String get frequentBuddiesLabel => 'Le plus souvent';

  @override
  String get otherBuddiesLabel => 'Tous les autres';

  @override
  String get searchOrAddBuddyHint => 'Chercher ou ajouter un nom';

  @override
  String addBuddyNamed(String name) {
    return 'Ajouter « $name »';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées',
      one: '$count plongée',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Charger les plongées';

  @override
  String get searchingComputerTitle => 'Recherche de ton ordinateur';

  @override
  String get searchingComputerBody =>
      'Active le Bluetooth sur ton Shearwater et garde-le près du téléphone';

  @override
  String get foundNearbyLabel => 'Trouvé à proximité';

  @override
  String get tapToLoad => 'Touche pour charger les plongées';

  @override
  String lastLoadedOn(String date) {
    return 'Dernier chargement le $date';
  }

  @override
  String get anotherComputerTitle => 'Un autre ordinateur';

  @override
  String get importFileAction => 'Importer un fichier';

  @override
  String get computerNotFoundAction => 'Il ne trouve pas mon Shearwater';

  @override
  String get whatToCheck => 'Quoi vérifier';

  @override
  String get cantSeeComputerTitle => 'Shearwater introuvable';

  @override
  String get couldNotConnectComputerTitle => 'Connexion impossible';

  @override
  String get computerConnectionLostTitle => 'La connexion a été perdue';

  @override
  String get bluetoothOffTitle => 'Le Bluetooth est désactivé sur ce téléphone';

  @override
  String get bluetoothNotAllowedTitle => 'Le Bluetooth n\'est pas autorisé';

  @override
  String get bluetoothNotSupportedTitle =>
      'Ce téléphone n\'a pas de Bluetooth pour les ordinateurs de plongée';

  @override
  String get oneOfThreeHelps => 'L\'une de ces trois solutions aide en général';

  @override
  String get tipTurnOnTitle =>
      'Active le Bluetooth dans le menu de l\'ordinateur';

  @override
  String get tipTurnOnBody => 'Il se coupe tout seul au bout d\'un moment';

  @override
  String get tipCloseAppsTitle => 'Ferme les autres applis de plongée';

  @override
  String get tipCloseAppsBody =>
      'L\'ordinateur ne parle qu\'à une appli à la fois';

  @override
  String get tipAllowTitle => 'Vérifie le Bluetooth du téléphone';

  @override
  String get tipAllowBody =>
      'Il doit être activé et autorisé pour DiveBubble dans les réglages du téléphone';

  @override
  String get openSettingsAction => 'Ouvrir les réglages';

  @override
  String get stillStuckTitle => 'Ça n\'a pas marché ?';

  @override
  String get fromComputersAppBody => 'Depuis l\'appli de ton ordinateur';

  @override
  String get recordByHandAction => 'Saisir à la main';

  @override
  String get computerDataLaterBody =>
      'Les données de l\'ordinateur peuvent être ajoutées plus tard';

  @override
  String get searchAgainAction => 'Chercher à nouveau';

  @override
  String connectingTo(String name) {
    return 'Connexion à $name';
  }

  @override
  String get readingDivesTitle => 'Lecture des plongées';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées lues',
      one: '$count plongée lue',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Garde l\'ordinateur près du téléphone. Compte environ 10 secondes par plongée.';

  @override
  String get firstLoadHint =>
      'Les plongées les plus récentes arrivent en premier, tu peux arrêter à tout moment.';

  @override
  String get stopReadingAction => 'Arrêter';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles plongées',
      one: '$count nouvelle plongée',
      zero: 'Aucune nouvelle plongée',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées à compléter',
      one: '$count plongée à compléter',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog =>
      'Les autres sont déjà dans ton carnet, on les ignore';

  @override
  String get allDivesInLog =>
      'Tout ce qui est sur cet ordinateur est déjà dans ton carnet';

  @override
  String get readingStoppedNotice =>
      'Tu as arrêté avant la fin. Voici ce qui a été lu.';

  @override
  String get connectionLostNotice =>
      'La connexion a été perdue. Voici ce qui a été lu, recharge pour avoir le reste.';

  @override
  String get inLogWithoutChart => 'Dans ton carnet, mais sans profil';

  @override
  String completesYourDive(int number) {
    return 'Complète ta plongée n° $number';
  }

  @override
  String get completeDiveNote =>
      'On ajoute le profil et les données de l\'ordinateur. Le site, la photo, les buddies et les notes restent les tiens.';

  @override
  String saveCount(int count) {
    return 'Enregistrer : $count';
  }

  @override
  String get checkAllDivesAction =>
      'Vérifier toutes les plongées de l\'ordinateur';

  @override
  String get divesSavedTitle => 'Plongées enregistrées';

  @override
  String get whereDidYouDive =>
      'Où as-tu plongé ? Tu peux aussi le remplir plus tard.';

  @override
  String get siteNameHint => 'Nom';

  @override
  String get qrPageTitle => 'Plongé ensemble';

  @override
  String get qrShowTab => 'Montrer le QR';

  @override
  String get qrScanTab => 'Scanner';

  @override
  String get qrOtherDive => 'Autre';

  @override
  String get qrHint =>
      'Un seul code pour tout le groupe.\nFonctionne aussi sans internet.';

  @override
  String get qrAlreadyInDive => 'Déjà dans cette plongée';

  @override
  String get sendLinkAction => 'Envoyer le lien';

  @override
  String get qrNoDivesYet =>
      'Enregistre d\'abord une plongée, puis montre son QR à tes buddies.';

  @override
  String get qrScanPrompt => 'Vise le QR de ton buddy avec la caméra';

  @override
  String get qrScanSubtitle => 'Un QR de plongée ou de profil fonctionne';

  @override
  String get qrNotOurs => 'Ce QR ne vient pas de DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Autorise l\'accès à la caméra dans Réglages pour scanner un QR.';

  @override
  String get chooseDiveTitle => 'Choisir une plongée';

  @override
  String get diveFromBuddyTitle => 'Plongée d\'un buddy';

  @override
  String sharesDiveWithYou(String name) {
    return '$name partage une plongée avec toi';
  }

  @override
  String get looksLikeSameDive => 'On dirait la même plongée';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Deviendra ta plongée n° $number';
  }

  @override
  String get sharedDiveEditHint =>
      'Tu pourras ajuster la profondeur et la durée plus tard : chaque plongeur a les siennes.';

  @override
  String get sharedDivePrivacy =>
      'Les plongeurs de cette plongée verront ton profil et cette plongée : site, date, profondeur, durée, profil et photo. Toi seul vois tes notes.';

  @override
  String linkDivesBody(String name) {
    return 'Tes données ne changent pas. $name reçoit une demande de buddy, et une fois acceptée vous apparaissez dans les buddies l\'un de l\'autre.';
  }

  @override
  String get compareYours => 'La tienne';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Début';

  @override
  String get compareDepth => 'Profondeur';

  @override
  String get compareTime => 'Durée';

  @override
  String get linkDivesAction => 'Lier les plongées';

  @override
  String get differentDiveAction => 'C\'est une autre plongée';

  @override
  String get addToMyLogAction => 'Ajouter à mon carnet';

  @override
  String get declineAction => 'Refuser';

  @override
  String get ownDiveScanned => 'C\'est ta propre plongée.';

  @override
  String get ownProfileScanned => 'C\'est ton propre code.';

  @override
  String get diveAlreadyInLog => 'Cette plongée est déjà liée dans ton carnet.';

  @override
  String couldNotOpenDive(String error) {
    return 'Impossible d\'ouvrir la plongée : $error';
  }

  @override
  String get diveAddedFromBuddy => 'Plongée ajoutée à ton carnet';

  @override
  String get divesLinked => 'Plongées liées';

  @override
  String buddyTaggedYou(String name) {
    return '$name t\'a identifié sur une plongée';
  }

  @override
  String get viewAction => 'Voir';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes de buddy',
      one: '1 demande de buddy',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Buddies';

  @override
  String get addToListAction => 'Ajouter';

  @override
  String wantsToBeBuddy(String name) {
    return '$name veut t\'ajouter comme buddy';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Demande du $date';
  }

  @override
  String get acceptBuddyAction => 'Ajouter';

  @override
  String get divedTogetherSection => 'Plongé ensemble';

  @override
  String get notDivedYetSection => 'Pas encore plongé ensemble';

  @override
  String get namedBuddiesSection => 'Ajoutés par nom';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées ensemble',
      one: '1 plongée ensemble',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Inviter';

  @override
  String inviteMessage(String link) {
    return 'Tenons nos carnets dans DiveBubble et lions nos plongées. Ajoute-moi comme buddy : $link';
  }

  @override
  String get noBuddiesYet => 'Pas encore de buddies';

  @override
  String get noBuddiesBody =>
      'Après une plongée, montre son QR à tes buddies ou partage ton code buddy.';

  @override
  String get diverProfileTitle => 'Profil de plongeur';

  @override
  String get notDivedTogetherYet => 'Vous n\'avez pas encore plongé ensemble';

  @override
  String get addBuddyStep1Title => 'Tu envoies une demande';

  @override
  String addBuddyStep1Body(String name) {
    return '$name reçoit une notification';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name confirme';
  }

  @override
  String get addBuddyStep2Body => 'Ensuite, vous voyez vos profils';

  @override
  String get addBuddyStep3Title => 'Plongez et identifiez-vous';

  @override
  String get addBuddyStep3Body => 'Choisis dans ta liste, sans QR';

  @override
  String get logStaysClosed =>
      'Ton carnet reste fermé tant que chacun ne l\'a pas ouvert.';

  @override
  String get addToBuddiesAction => 'Ajouter aux buddies';

  @override
  String get buddyRequestSent => 'Demande envoyée';

  @override
  String buddyAdded(String name) {
    return '$name fait partie de tes buddies';
  }

  @override
  String get buddyCodeHint =>
      'Tes buddies t\'ajoutent avec ce QR.\nTu confirmes chaque demande.';

  @override
  String get scanBuddyQrAction => 'Scanner le QR d\'un buddy';

  @override
  String buddyCodeShareText(String link) {
    return 'Ajoute-moi comme buddy sur DiveBubble : $link';
  }

  @override
  String diveShareText(String link) {
    return 'Notre plongée dans DiveBubble : $link';
  }

  @override
  String get removeBuddyAction => 'Retirer des buddies';

  @override
  String removeBuddyConfirm(String name) {
    return 'Retirer $name de tes buddies ? Les plongées liées restent liées.';
  }

  @override
  String get leaveDiveAction => 'Quitter cette plongée';

  @override
  String get leaveDiveConfirm =>
      'La plongée reste dans ton carnet, mais elle ne sera plus liée aux entrées de tes buddies.';

  @override
  String get yourBuddiesLabel => 'Tes buddies';

  @override
  String get getsDiveSuggested => 'Recevra la plongée en suggestion';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
      zero: 'Personne pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes',
      one: '1 demande',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours h';
  }

  @override
  String showAllCount(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String get suggestedLabel => 'Suggéré';

  @override
  String get showProfileAction => 'Montrer le profil';

  @override
  String get addLevelRow => 'Ajouter ton niveau';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Rien pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Qui voit quoi';

  @override
  String get privacyRowSubtitle => 'Profil, carnet et nom dans les liens';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsRowSubtitle => 'Langue, notifications, compte';

  @override
  String get privacyProfileSection => 'Mon profil par lien';

  @override
  String get privacyBuddiesOption => 'Buddies';

  @override
  String get privacyProfileBuddiesHint =>
      'La page n\'affiche que ton nom ; tes buddies voient ton profil dans l\'app';

  @override
  String get privacyAnyoneWithLink => 'Toute personne avec le lien';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Ton profil et tes stats de plongée sur la page. Pratique pour le montrer à un centre de plongée';

  @override
  String get privacyLogSection => 'Mon carnet';

  @override
  String get privacyOnlyMe => 'Moi seul';

  @override
  String get privacyOnlyMeHint =>
      'Les buddies ne voient que les plongées faites ensemble';

  @override
  String get privacyLogBuddiesHint => 'Toutes mes plongées, sans les notes';

  @override
  String get linkNameLabel => 'Nom dans les liens';

  @override
  String get linkNameHint =>
      'Les personnes à qui tu donnes un lien ou un QR le voient dans un navigateur. Un surnom marche aussi.';

  @override
  String get couldNotSave =>
      'Impossible d\'enregistrer. Vérifie la connexion et réessaie.';

  @override
  String get openInBrowserTitle => 'Ouvrir dans un navigateur';

  @override
  String get openInBrowserSubtitle =>
      'Pour montrer ton profil à un centre de plongée';

  @override
  String get browserShowsTitle => 'Ce qu\'affiche le navigateur';

  @override
  String get browserShowsProfile =>
      'Nom des liens, ville, langues, niveau, certifications, nombre de plongées, profondeur max et date de la dernière plongée. Ton carnet et les numéros de certification restent cachés.';

  @override
  String get browserShowsName =>
      'Seulement le nom des liens et une invitation à installer l\'appli.';

  @override
  String get seeHowItLooks => 'Voir le rendu';

  @override
  String buddyLogSection(String name) {
    return 'Carnet de $name';
  }

  @override
  String get shareDiveTitle => 'Partager la plongée';

  @override
  String get shareCardPhoto => 'Photo';

  @override
  String get shareCardChart => 'Profil';

  @override
  String get buddyNamesOnCard => 'Noms des buddies sur la carte';

  @override
  String get hiddenByDefault => 'Masqués par défaut';

  @override
  String get shareImageAction => 'Partager l\'image';

  @override
  String get divedTogetherShowQr => 'Plongé ensemble ? Montrer le QR';

  @override
  String get cardDepthLabel => 'profondeur';

  @override
  String get cardTimeLabel => 'durée';

  @override
  String get cardWaterLabel => 'eau';

  @override
  String cardTogether(String names) {
    return 'Ensemble : $names';
  }

  @override
  String get garminImportTitle => 'Plongées d\'une montre Garmin';

  @override
  String get garminImportBody =>
      'Ouvre la plongée sur connect.garmin.com dans un navigateur, clique sur l\'engrenage et choisis Exporter l\'original. Importe ensuite le fichier ici, ou partage-le vers DiveBubble depuis ton téléphone.';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get storedOnThisPhoneNotice =>
      'Enregistré uniquement sur ce téléphone';

  @override
  String get signInToKeepReason =>
      'C\'est gratuit. Les plongées de ce téléphone passent dans ton compte.';

  @override
  String get signInToLinkReason =>
      'Pour lier des plongées avec tes buddies, il faut un compte. C\'est gratuit, et les plongées du téléphone y passent.';

  @override
  String get signInToImportReason =>
      'Pour importer un fichier, il faut un compte. C\'est gratuit, et les plongées du téléphone y passent.';

  @override
  String get savedOnThisPhoneTitle => 'Enregistré sur ce téléphone';

  @override
  String get savedOnThisPhoneBody =>
      'Sans compte, tes plongées restent seulement ici : elles ne passent pas sur un nouveau téléphone et disparaissent si tu supprimes l\'appli. Connecte-toi pour les garder dans ton compte, c\'est gratuit.';

  @override
  String get continueWithoutAccount => 'Continuer sans compte';

  @override
  String get anotherComputerBody =>
      'En Bluetooth, seul Shearwater marche pour l\'instant. Dis-nous lequel tu as, pour savoir quoi ajouter ensuite';

  @override
  String get tellComputerTitle => 'Quel ordinateur as-tu ?';

  @override
  String get tellComputerHint => 'par ex. Suunto D5';

  @override
  String get tellComputerThanks =>
      'Merci ! Ça nous aide à choisir les prochains ordinateurs à ajouter.';

  @override
  String get sendAction => 'Envoyer';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées sont seulement sur ce téléphone',
      one: '1 plongée est seulement sur ce téléphone',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Ton carnet reste sur ce téléphone';

  @override
  String get guestAccountBody =>
      'Un compte gratuit les garde quand tu changes de téléphone, et te permet de lier des plongées avec tes buddies, montrer ton QR et partager ton profil.';

  @override
  String get importNeedsConnection =>
      'Pas de connexion. Les fichiers sont lus sur notre serveur, l\'import a donc besoin d\'internet. Réessaie une fois en ligne.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Sites : $country';
  }

  @override
  String get chooseDivesToLoadTitle => 'Quelles plongées charger ?';

  @override
  String get chooseDivesToLoadBody =>
      'Les nouvelles plongées depuis le dernier chargement sont cochées. Celles déjà dans ton carnet sont indiquées.';

  @override
  String get inLogLabel => 'Dans le carnet';

  @override
  String get updateChartLabel => 'Mettre à jour le profil';

  @override
  String get pickAllAction => 'Tout sélectionner';

  @override
  String get pickNoneAction => 'Tout désélectionner';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Charger $count plongées',
      one: 'Charger $count plongée',
      zero: 'Choisis des plongées',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Autre nitrox…';

  @override
  String get trimixAction => 'Trimix…';

  @override
  String get nitroxTitle => 'Nitrox';

  @override
  String get trimixTitle => 'Trimix';

  @override
  String get oxygenLabel => 'Oxygène';

  @override
  String get heliumLabel => 'Hélium';

  @override
  String get nitroxRule => 'De 21 à 100%';

  @override
  String get trimixRule =>
      'Oxygène dès 5%, hélium dès 1%, ensemble jusqu\'à 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées du carnet ont reçu un profil',
      one: '$count plongée du carnet a reçu un profil',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name quitte tes buddies et ne peut plus t\'envoyer de demandes ni te suggérer de plongées. Tu peux annuler cela dans Utilisateurs bloqués.';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spécialités',
      one: '$count spécialité',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'Nouveautés';

  @override
  String get whatsNewBody =>
      'Un nouveau profil de plongée avec plus de données de ton ordinateur. Pour l\'avoir sur les plongées chargées avant :';

  @override
  String get whatsNewLoadAgain => 'Charge les plongées depuis ton ordinateur';

  @override
  String get whatsNewImportAgain => 'Importe à nouveau le fichier';

  @override
  String get whatsNewNoDuplicates =>
      'Tes plongées ne seront pas dupliquées, seules leurs données seront mises à jour.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plongées mises à jour',
      one: '$count plongée mise à jour',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Masquer le clavier';
}
