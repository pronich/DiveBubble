// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'Crea viajes de buceo, conoce a tus buddies y organiza la logística juntos.';

  @override
  String get diveIn => 'Entrar';

  @override
  String get skipForNow => 'Omitir por ahora';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get enterYourEmail => 'Introduce tu correo';

  @override
  String get enterCodeSentToYou => 'Introduce el código que te enviamos';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get continueWithEmail => 'Continuar con correo';

  @override
  String enterCodeSentTo(String email) {
    return 'Introduce el código enviado a $email';
  }

  @override
  String get verify => 'Verificar';

  @override
  String get useADifferentEmail => 'Usar otro correo';

  @override
  String get email => 'Correo electrónico';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get useADifferentSignInMethod =>
      'Usar otro método de inicio de sesión';

  @override
  String get stayInTheLoop => 'Mantente al tanto';

  @override
  String get pushPermissionBody =>
      'Recibe avisos sobre nuevos mensajes, cambios en los viajes y quién se une a tus trayectos. Puedes desactivarlo cuando quieras en los ajustes del perfil.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get notNow => 'Ahora no';

  @override
  String get addYourCertifications => 'Añade tus certificaciones';

  @override
  String get certificationsOnboardingBody =>
      'Tu nivel muestra a otros buceadores que estás listo para un viaje, y algunos viajes requieren un nivel mínimo para unirse. Puedes añadirlo o cambiarlo cuando quieras desde tu perfil.';

  @override
  String get level => 'Nivel';

  @override
  String get pleaseSelectALevel => 'Selecciona un nivel';

  @override
  String get selectLevel => 'Selecciona el nivel';

  @override
  String get agencyOptional => 'Agencia (opcional)';

  @override
  String get notSet => 'Sin definir';

  @override
  String get certificationNumberOptional =>
      'Número de certificación (opcional)';

  @override
  String get saveAndContinue => 'Guardar y continuar';

  @override
  String errorWithMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get you => 'Tú';

  @override
  String get diver => 'Buceador';

  @override
  String get searchBubbles => 'Buscar Bubbles';

  @override
  String get noMatches => 'Sin coincidencias.';

  @override
  String get share => 'Compartir';

  @override
  String get documentFallbackName => 'Documento.pdf';

  @override
  String get copiedToClipboard => 'Copiado';

  @override
  String get deleteThisMessageTitle => '¿Eliminar este mensaje?';

  @override
  String get deleteThisMessageBody =>
      'Esto no se puede deshacer: se eliminará para todos en este Bubble.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'No se pudo eliminar el mensaje: $error';
  }

  @override
  String couldNotReact(String error) {
    return 'No se pudo reaccionar: $error';
  }

  @override
  String get reply => 'Responder';

  @override
  String get copyText => 'Copiar texto';

  @override
  String get report => 'Reportar';

  @override
  String get removeDocumentFirst =>
      'Elimina primero el documento para añadir fotos.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'Solo se permiten $max archivos adjuntos por mensaje.';
  }

  @override
  String get documentOnlyOnItsOwn => 'Un documento solo se puede enviar solo.';

  @override
  String get someFilesTooLarge => 'Algunos archivos son demasiado grandes.';

  @override
  String couldNotSendAttachment(String error) {
    return 'No se pudo enviar el archivo adjunto: $error';
  }

  @override
  String get noMessagesYet => 'Aún no hay mensajes';

  @override
  String get tripCancelledReadOnly =>
      'Este viaje ha sido cancelado; el chat es de solo lectura.';

  @override
  String replyingTo(String name) {
    return 'Respondiendo a $name';
  }

  @override
  String get captionOptional => 'Descripción (opcional)';

  @override
  String get messageHint => 'Mensaje';

  @override
  String get messageDeleted => 'Mensaje eliminado';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count archivos adjuntos';
  }

  @override
  String get photoLabel => '📷 Foto';

  @override
  String get videoLabel => '🎬 Vídeo';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'Nuevos mensajes';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Reportar mensaje';

  @override
  String get detailsOptional => 'Detalles (opcional)';

  @override
  String get sendReport => 'Enviar reporte';

  @override
  String get reportSentThankYou => 'Reporte enviado, gracias.';

  @override
  String couldNotSendReport(String error) {
    return 'No se pudo enviar el reporte: $error';
  }

  @override
  String get thankYou => '¡Gracias!';

  @override
  String get giveFeedback => 'Dar tu opinión';

  @override
  String get howUsefulQuestion =>
      '¿Qué tan útil fue DiveBubble para este viaje?';

  @override
  String get whatDidHelpQuestion => '¿En qué te ayudó DiveBubble?';

  @override
  String get whatShouldImproveQuestion => '¿Qué deberíamos mejorar?';

  @override
  String get optionalHintText => 'Opcional';

  @override
  String get canContactAboutFeedback =>
      '¿Podemos contactarte sobre tu opinión?';

  @override
  String get submitFeedback => 'Enviar opinión';

  @override
  String couldNotSendFeedback(String error) {
    return 'No se pudo enviar la opinión: $error';
  }

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Acoso';

  @override
  String get reportReasonInappropriateContent => 'Contenido inapropiado';

  @override
  String get reportReasonOther => 'Otro';

  @override
  String get helpedWithTripInformation => 'Información del viaje';

  @override
  String get helpedWithChattingWithParticipants =>
      'Chatear con los participantes';

  @override
  String get helpedWithFindingTransport => 'Encontrar transporte';

  @override
  String get helpedWithFindingBuddy => 'Encontrar buddy';

  @override
  String get helpedWithNothingYet => 'Nada aún';

  @override
  String couldNotSharePhoto(String error) {
    return 'No se pudo compartir la foto: $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'No se pudo compartir el vídeo: $error';
  }

  @override
  String get couldNotLoadVideo => 'No se pudo cargar el vídeo';

  @override
  String couldNotLoadMedia(String error) {
    return 'No se pudo cargar el contenido multimedia: $error';
  }

  @override
  String get noPhotosOrVideosSharedYet =>
      'Aún no se han compartido fotos ni vídeos';

  @override
  String couldNotLoadFiles(String error) {
    return 'No se pudieron cargar los archivos: $error';
  }

  @override
  String get noFilesSharedYet => 'Aún no se han compartido archivos';

  @override
  String couldNotLoadLinks(String error) {
    return 'No se pudieron cargar los enlaces: $error';
  }

  @override
  String get noLinksSharedYet => 'Aún no se han compartido enlaces';

  @override
  String get shareToABubble => 'Compartir en un Bubble';

  @override
  String get noBubblesYet => 'Aún no hay Bubbles';

  @override
  String get joinATripToShareInto =>
      'Únete a un viaje para tener un Bubble en el que compartir.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Bitácora';

  @override
  String get profileTabTitle => 'Perfil';

  @override
  String get signInToSeeYourTrips => 'Inicia sesión para ver tus viajes';

  @override
  String get logInToViewTripsBody =>
      'Inicia sesión para ver los viajes a los que te has unido y sus chats grupales.';

  @override
  String get startYourFirstBubble => 'Crea tu primer Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Crea un viaje o únete con un código: chat, transporte y detalles del viaje en un solo lugar.';

  @override
  String get createTrip => 'Crear viaje';

  @override
  String get joinTrip => 'Unirse';

  @override
  String get chatTabLabel => 'Chat';

  @override
  String get transportTabLabel => 'Transporte';

  @override
  String get buddyTabLabel => 'Buddy';

  @override
  String get expensesTabLabel => 'Gastos';

  @override
  String get archive => 'Archivar';

  @override
  String get unarchive => 'Desarchivar';

  @override
  String get cancelTrip => 'Cancelar viaje';

  @override
  String get leave => 'Salir';

  @override
  String couldNotArchive(String error) {
    return 'No se pudo archivar: $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'No se pudo desarchivar: $error';
  }

  @override
  String get leaveBubbleTitle => '¿Salir de este Bubble?';

  @override
  String get leaveBubbleBody =>
      'Perderás tu plaza y podrás volver a unirte más adelante si hay sitio.';

  @override
  String couldNotLeave(String error) {
    return 'No se pudo salir: $error';
  }

  @override
  String get cancelTripTitle => '¿Cancelar este viaje?';

  @override
  String get cancelTripBody =>
      'Todos los participantes conservan el Bubble para ver el historial del chat, pero nadie, ni siquiera tú, podrá enviar mensajes, unirse ni organizar transporte. Esto no se puede deshacer.';

  @override
  String get neverMind => 'No, gracias';

  @override
  String couldNotCancel(String error) {
    return 'No se pudo cancelar: $error';
  }

  @override
  String get cancelledStatus => 'Cancelado';

  @override
  String get pastStatus => 'Pasado';

  @override
  String get activeStatus => 'Activo';

  @override
  String get archivedChats => 'Chats archivados';

  @override
  String get noArchivedChats => 'No hay chats archivados';

  @override
  String get archivedChatsEmptyBody =>
      'Los Bubbles que archives aparecerán aquí; desliza o desarchívalos para recuperarlos.';

  @override
  String get typeOfferRide => 'Ofrezco un viaje en coche';

  @override
  String get typeShareRental => 'Comparto un alquiler';

  @override
  String get carCancelledByOrganizer =>
      'Este coche fue cancelado por el organizador.';

  @override
  String get noTransportWasArranged => 'No se organizó transporte';

  @override
  String get beFirstToShareTransport => 'Sé el primero en compartir transporte';

  @override
  String get tripCancelledSimple => 'Este viaje ha sido cancelado.';

  @override
  String get offerRideOrShareRental =>
      'Ofrece un viaje en coche o comparte un alquiler para que otros se unan.';

  @override
  String get addTransportInfo => 'Añadir transporte';

  @override
  String seatsTakenLabel(int joined, int total) {
    return '$joined de $total plazas ocupadas';
  }

  @override
  String get joinedStatus => 'Unido';

  @override
  String get fullStatus => 'Completo';

  @override
  String get organizerLabel => 'Organizador';

  @override
  String get organizerYou => 'Organizador · Tú';

  @override
  String get joinedDivers => 'Buceadores unidos';

  @override
  String get noOneHasJoinedYet => 'Nadie se ha unido aún';

  @override
  String get cancelCarOffer => 'Cancelar coche';

  @override
  String get leaveCar => 'Salir del coche';

  @override
  String get join => 'Unirse';

  @override
  String get seatsOptional => 'Plazas (opcional)';

  @override
  String get detailsTimePickupOptional =>
      'Detalles: hora, punto de recogida (opcional)';

  @override
  String get add => 'Añadir';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'Este grupo de buddy fue cancelado por el organizador.';

  @override
  String get noBuddyRequestsWereMade => 'No se hicieron solicitudes de buddy';

  @override
  String get beFirstToLookForBuddy => 'Sé el primero en buscar un buddy';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Solicita un buddy para que otros puedan unirse a ti en esta inmersión.';

  @override
  String get requestABuddy => 'Buscar buddy';

  @override
  String get buddyRequestTitle => 'Solicitud de buddy';

  @override
  String divesCountLabel(int count) {
    return '$count inmersiones';
  }

  @override
  String get creatorLabel => 'Creador';

  @override
  String get creatorYou => 'Creador · Tú';

  @override
  String get groupLabel => 'Grupo';

  @override
  String get cancelBuddyRequest => 'Cancelar solicitud';

  @override
  String get leaveBuddyGroup => 'Salir del grupo';

  @override
  String get otherDiversWillSeeRequest =>
      'Otros buceadores de este viaje verán tu solicitud y podrán unirse.';

  @override
  String get request => 'Enviar';

  @override
  String get about => 'Acerca de';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get gearLockerTitle => 'Equipo';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total en el equipo';
  }

  @override
  String get clearCacheTitle => '¿Borrar caché?';

  @override
  String get clearCacheBody =>
      'Esto elimina las fotos y archivos descargados de este dispositivo. No se elimina nada de los chats de viaje: los archivos simplemente se volverán a descargar la próxima vez que los abras.';

  @override
  String get clear => 'Borrar';

  @override
  String get cacheCleared => 'Caché borrada.';

  @override
  String couldNotClearCache(String error) {
    return 'No se pudo borrar la caché: $error';
  }

  @override
  String get storageTitle => 'Almacenamiento';

  @override
  String get clearCacheRow => 'Borrar caché';

  @override
  String get clearCacheSubtitle =>
      'Elimina las fotos y archivos de chat descargados de este dispositivo';

  @override
  String couldNotUnblock(String error) {
    return 'No se pudo desbloquear: $error';
  }

  @override
  String get blockedUsersTitle => 'Usuarios bloqueados';

  @override
  String get noBlockedUsers => 'No hay usuarios bloqueados.';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get copyEmailAddress => 'Copiar dirección de correo';

  @override
  String get emailAddressCopied => 'Dirección de correo copiada';

  @override
  String get legalTitle => 'Legal';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get contactSupport => 'Contactar con soporte';

  @override
  String get addADive => 'Añadir inmersión';

  @override
  String get updateLevelTitle => 'Actualizar nivel';

  @override
  String get save => 'Guardar';

  @override
  String get addSpeciality => 'Añadir especialidad';

  @override
  String get specialityName => 'Nombre de la especialidad';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get pushNotificationsLabel => 'Notificaciones push';

  @override
  String get pushDisabledInSystemSettings =>
      'Desactivadas en los ajustes del sistema; activa antes las notificaciones de DiveBubble allí';

  @override
  String get tapToEnableNotifications => 'Toca para activar las notificaciones';

  @override
  String get newMessagesTripUpdatesEtc =>
      'Nuevos mensajes, cambios en los viajes y más';

  @override
  String get verified => 'Verificado';

  @override
  String get addCertificate => 'Añadir certificado';

  @override
  String get blockThisUserTitle => '¿Bloquear a este usuario?';

  @override
  String get blockUserBody =>
      'Ya no verás sus mensajes en los chats de viaje compartidos. Puedes deshacer esto desde Perfil → Usuarios bloqueados.';

  @override
  String get block => 'Bloquear';

  @override
  String get blockUserTooltip => 'Bloquear usuario';

  @override
  String get blockedManageBody =>
      'Bloqueado. Gestiónalo en Perfil → Usuarios bloqueados.';

  @override
  String couldNotBlockUser(String error) {
    return 'No se pudo bloquear al usuario: $error';
  }

  @override
  String get bioLabel => 'Biografía';

  @override
  String get divesLabel => 'Inmersiones';

  @override
  String get languagesLabel => 'Idiomas';

  @override
  String get memberSinceLabel => 'Miembro desde';

  @override
  String get editProfileTitle => 'Editar perfil';

  @override
  String get displayNameLabel => 'Nombre visible';

  @override
  String get displayNameHelper =>
      'Se muestra a otros buceadores en lugar de tu nombre real';

  @override
  String get pleaseEnterDisplayName => 'Introduce un nombre visible';

  @override
  String get locationLabel => 'Ubicación';

  @override
  String get useCurrentLocationTooltip => 'Usar ubicación actual';

  @override
  String get unloggedDivesLabel => 'Inmersiones sin registrar';

  @override
  String get unloggedDivesHelper =>
      'Inmersiones que no has añadido a tu bitácora — se muestran junto a ella en tu total';

  @override
  String get allDivesAreLogged => 'Todas mis inmersiones están registradas';

  @override
  String get selectLanguages => 'Selecciona idiomas';

  @override
  String get zeroOutUnloggedDivesTitle =>
      '¿Poner a cero las inmersiones sin registrar?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'Esto pone a 0 el número de arriba. Tus entradas de la bitácora no se ven afectadas — solo cambia el número introducido manualmente.';

  @override
  String get zeroOut => 'Poner a cero';

  @override
  String get editDiveTitle => 'Editar inmersión';

  @override
  String get addDiveTitle => 'Añadir inmersión';

  @override
  String get computerDataLockedNotice =>
      'Depth, time and temperature came from your dive computer and can\'t be changed here.';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get timeLabel => 'Hora';

  @override
  String get maxDepthLabel => 'Profundidad máx.';

  @override
  String get avgDepthLabel => 'Profundidad media';

  @override
  String get durationLabel => 'Duración';

  @override
  String get minTemperatureLabel => 'Temperatura mín.';

  @override
  String get minTempLabel => 'Temp. mín.';

  @override
  String get maxTempLabel => 'Temp. máx.';

  @override
  String get countryLabel => 'País';

  @override
  String get diveSiteLabel => 'Punto de inmersión';

  @override
  String get notesLabel => 'Notas';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get deleteThisDiveTitle => '¿Eliminar esta inmersión?';

  @override
  String get cantBeUndone => 'Esto no se puede deshacer.';

  @override
  String get gearEssentialSection => 'ESENCIAL';

  @override
  String get gearAdditionalSection => 'ADICIONAL';

  @override
  String get addItem => 'Añadir artículo';

  @override
  String get gearOwned => 'Tengo';

  @override
  String get gearMissing => 'Falta';

  @override
  String get gearUsuallyRent => 'Suelo alquilar';

  @override
  String get addItemSheetBody =>
      'Para cualquier cosa más allá de lo esencial: linterna, cámara de acción, boya...';

  @override
  String get itemNameLabel => 'Nombre del artículo';

  @override
  String get gearItemBoots => 'Botas';

  @override
  String get gearItemFins => 'Aletas';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Traje shorty 5mm';

  @override
  String get gearItemWetsuit5mm => 'Traje de neopreno 5mm';

  @override
  String get gearItemWetsuit7mm => 'Traje de neopreno 7mm';

  @override
  String get gearItemWetsuit9mm => 'Traje de neopreno 9mm';

  @override
  String get gearItemSemidrySuit => 'Traje semiseco';

  @override
  String get gearItemDrySuit => 'Traje seco';

  @override
  String get gearItemHelmet => 'Casco';

  @override
  String get gearItemGloves => 'Guantes';

  @override
  String get gearItemRegulator => 'Regulador';

  @override
  String get gearItemComputer => 'Ordenador de buceo';

  @override
  String get gearItemMask => 'Máscara';

  @override
  String get shareToBubble => 'Compartir en Bubble';

  @override
  String get sourceLabel => 'Origen';

  @override
  String get importedValue => 'Importado';

  @override
  String get manualValue => 'Manual';

  @override
  String diveOnDate(String date) {
    return 'Inmersión el $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get sharedToBubble => 'Compartido en Bubble';

  @override
  String couldNotShare(String error) {
    return 'No se pudo compartir: $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'Aún no te has unido a ningún Bubble.';

  @override
  String selectedCountLabel(int count) {
    return '$count seleccionadas';
  }

  @override
  String get noDivesLoggedYet => 'Aún no hay inmersiones registradas';

  @override
  String get addDiveOrImportBody =>
      'Añade una inmersión a mano o importa un archivo de bitácora.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count inmersiones?',
      one: '¿Eliminar $count inmersión?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron eliminar $count inmersiones: $error',
      one: 'No se pudo eliminar $count inmersión: $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String get addADiveManually => 'Añadir una inmersión manualmente';

  @override
  String get importADiveLogFile => 'Importar un archivo de bitácora';

  @override
  String get importFormatsSubtitle =>
      'UDDF, CSV o una exportación de Diving Log 6';

  @override
  String get csvColumnFormatTitle => 'Formato de columnas CSV';

  @override
  String get csvColumnFormatBody =>
      'La primera fila debe ser un encabezado con estos nombres de columna (en cualquier orden, solo \"date\" es obligatoria):\n\ndate (AAAA-MM-DD)\ntime (HH:MM)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Entendido';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones importadas',
      one: '$count inmersión importada',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones nuevas importadas, $skipped ya registradas',
      one: '$count inmersión nueva importada, $skipped ya registrada',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'No se pudo importar: $error';
  }

  @override
  String get unknownError => 'error desconocido';

  @override
  String get updateUnloggedCountPromptBody =>
      'Si alguna de estas ya estaba contada en tu perfil, actualízalo en Editar perfil.';

  @override
  String get editProfileAction => 'Editar perfil';

  @override
  String get depthLabel => 'Profundidad';

  @override
  String get temperatureLabel => 'Temperatura';

  @override
  String get dragToInspectHint => 'Desliza por el gráfico';

  @override
  String get done => 'Listo';

  @override
  String get searchLanguages => 'Buscar idiomas';

  @override
  String get languageSettingsTitle => 'Idioma';

  @override
  String get guest => 'Invitado';

  @override
  String get certificationsSectionTitle => 'Certificaciones';

  @override
  String get update => 'Actualizar';

  @override
  String get specialtiesSectionTitle => 'Especialidades';

  @override
  String get gearSectionTitle => 'Equipo';

  @override
  String get couldNotUploadPhoto => 'No se pudo subir la foto';

  @override
  String get couldNotRemovePhoto => 'No se pudo eliminar la foto';

  @override
  String get changePhoto => 'Cambiar foto';

  @override
  String get removePhoto => 'Eliminar foto';

  @override
  String get diveOut => 'Salir';

  @override
  String get deleteAccountTitle => '¿Eliminar cuenta?';

  @override
  String get deleteAccountBody =>
      'Esto anonimiza tu cuenta de forma permanente y cancela cualquier viaje que organices. Esto no se puede deshacer.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'No se pudo eliminar la cuenta: $error';
  }

  @override
  String get deleteAccountRow => 'Eliminar cuenta';

  @override
  String get noExpensesYet => 'Aún no hay gastos';

  @override
  String get logSharedCostBody =>
      'Registra un gasto compartido para que todos sepan cuánto deben.';

  @override
  String get addExpenseCta => 'Añadir gasto';

  @override
  String get addExpenseTitle => 'Añadir gasto';

  @override
  String get editExpenseTitle => 'Editar gasto';

  @override
  String get allSettledUp => 'Todo saldado';

  @override
  String get allSettledUpPeriod => 'Todo saldado.';

  @override
  String youAreOwedAmount(String amount) {
    return 'Te deben $amount';
  }

  @override
  String youOweAmount(String amount) {
    return 'Debes $amount';
  }

  @override
  String youOweName(String name) {
    return 'Le debes a $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name te debe';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Pagado por $name · $date';
  }

  @override
  String get balanceTitle => 'Balance';

  @override
  String get markSettled => 'Marcar como pagado';

  @override
  String couldNotSettle(String error) {
    return 'No se pudo saldar: $error';
  }

  @override
  String get titleFieldLabel => 'Título';

  @override
  String get amountLabel => 'Importe';

  @override
  String get paidByLabel => 'Pagado por';

  @override
  String get splitEqual => 'Igual';

  @override
  String get splitShares => 'Partes';

  @override
  String get splitExact => 'Exacto';

  @override
  String get splitBetweenLabel => 'Dividir entre';

  @override
  String get fullyAssigned => 'Completamente asignado';

  @override
  String remainingToAssign(String amount) {
    return 'Pendiente de asignar: $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Indica un título, un importe y al menos un participante.';

  @override
  String get enterExactAmountForEveryone =>
      'Introduce un importe exacto para cada seleccionado.';

  @override
  String get exactAmountsMustAddUp =>
      'Los importes exactos deben sumar el total.';

  @override
  String get deleteExpenseTitle => '¿Eliminar este gasto?';

  @override
  String get deleteExpenseBody =>
      'Se eliminará del balance para todos. Esto no se puede deshacer.';

  @override
  String get editTripTitle => 'Editar viaje';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Sube hasta $max fotos.';
  }

  @override
  String get titleIsRequired => 'El título es obligatorio';

  @override
  String get locationIsRequired => 'La ubicación es obligatoria';

  @override
  String get dateIsRequired => 'La fecha es obligatoria';

  @override
  String get meetingTimeLabel => 'Hora de encuentro';

  @override
  String get meetingTimeIsRequired => 'La hora de encuentro es obligatoria';

  @override
  String get endDateOptionalLabel =>
      'Fecha de fin (opcional, viajes de varios días)';

  @override
  String get meetingPointOptionalLabel => 'Punto de encuentro (opcional)';

  @override
  String get descriptionOptionalLabel => 'Descripción (opcional)';

  @override
  String get requiredLevelLabel => 'Nivel requerido';

  @override
  String get openToAll => 'Abierto a todos';

  @override
  String get minDepthMLabel => 'Profundidad mín. (m)';

  @override
  String get maxDepthMLabel => 'Profundidad máx. (m)';

  @override
  String get minDivesLabel => 'Inmersiones mín.';

  @override
  String get maxDivesLabel => 'Inmersiones máx.';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Solo se permiten $max fotos por viaje';
  }

  @override
  String get selectADate => 'Selecciona una fecha';

  @override
  String get selectATime => 'Selecciona una hora';

  @override
  String get enterBookingCodeTitle => 'Introduce el código de reserva';

  @override
  String get bookingCodeDialogBody =>
      '¿Reservaste un viaje con un centro de buceo en su propio sitio? Introduce el código que te dieron para unirte a su Bubble aquí.';

  @override
  String get bookingCodeLabel => 'Código de reserva';

  @override
  String get bookingCodeHint => 'p. ej. 8XK2NPQ4';

  @override
  String get managePhotos => 'Gestionar fotos';

  @override
  String get editButtonLabel => 'Editar';

  @override
  String get peopleTabLabel => 'Personas';

  @override
  String get mediaTabLabel => 'Multimedia';

  @override
  String get filesTabLabel => 'Archivos';

  @override
  String get linksTabLabel => 'Enlaces';

  @override
  String get meetingPointSectionLabel => 'PUNTO DE ENCUENTRO';

  @override
  String get aboutThisDive => 'Sobre esta inmersión';

  @override
  String get levelSectionLabel => 'NIVEL';

  @override
  String get depthSectionLabel => 'PROFUNDIDAD';

  @override
  String get divesSectionLabel => 'INMERSIONES';

  @override
  String get durationSectionLabel => 'DURACIÓN';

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
    return 'Hasta $max m';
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
      other: '$n inmersiones',
      one: '$n inmersión',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max inmersiones';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'Hasta $max inmersiones';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return '$min+ inmersiones';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Centro de buceo';

  @override
  String get bookNowLabel => 'Reservar ahora';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Reservar ahora — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'Tengo un código de reserva';

  @override
  String get privateTripAskOrganizer =>
      'Este es un viaje privado; pide al organizador un código o enlace de invitación.';

  @override
  String get iHaveAnInviteCode => 'Tengo un código de invitación';

  @override
  String get inviteCodeSectionLabel => 'CÓDIGO DE INVITACIÓN';

  @override
  String get shareInviteTooltip => 'Compartir invitación';

  @override
  String get shareInviteLink => 'Compartir enlace de invitación';

  @override
  String get copyInviteLink => 'Copiar enlace de invitación';

  @override
  String get copyBookingCode => 'Copiar código de reserva';

  @override
  String get unmute => 'Activar sonido';

  @override
  String get mute => 'Silenciar';

  @override
  String get tripCancelledSnackbar => 'Viaje cancelado';

  @override
  String get diveInToBubble => 'Entrar al Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas unidas',
      one: '$count persona unida',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas de $max unidas',
      one: '$count persona de $max unida',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Agencia';

  @override
  String get websiteLabel => 'Sitio web';

  @override
  String get phoneLabel => 'Teléfono';

  @override
  String get emailLabel => 'Correo';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (predeterminado del sistema)';
  }

  @override
  String get chooseYourLanguageTitle => 'Elige tu idioma';

  @override
  String get chooseYourLanguageBody =>
      'Siempre puedes cambiarlo más tarde en los ajustes del perfil.';

  @override
  String get loadDivesAction => 'Cargar';

  @override
  String get recordDiveAction => 'Anotar';

  @override
  String get recentDivesTitle => 'Últimas inmersiones';

  @override
  String get seeAllAction => 'Todas';

  @override
  String get allDivesTitle => 'Todas las inmersiones';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'inmersiones',
      one: 'inmersión',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'países',
      one: 'país',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'bajo el agua';

  @override
  String get deepestLabel => 'prof. máx.';

  @override
  String hoursShort(int count) {
    return '$count h';
  }

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String diveNumberTitle(int number) {
    return 'Inmersión n.º $number';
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
  String get avgDepthShort => 'Media';

  @override
  String get diveTimeLabel => 'Tiempo';

  @override
  String get gasLabel => 'Gas';

  @override
  String get gasAir => 'Aire';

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
      'Keep the computer next to the phone. It takes about 10 seconds a dive.';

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
    return 'Your data won\'t change. $name will appear in your buddies, and you in theirs.';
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
  String get myBuddyCodeTitle => 'My buddy code';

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
  String sharedByLabel(String name) {
    return 'From $name';
  }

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
  String get privacyProfileSection => 'My profile';

  @override
  String get privacyBuddiesOption => 'Buddies';

  @override
  String get privacyProfileBuddiesHint => 'Everyone in your buddy list';

  @override
  String get privacyAnyoneWithLink => 'Anyone with the link';

  @override
  String get privacyAnyoneWithLinkHint => 'Handy for showing a dive center';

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
}
