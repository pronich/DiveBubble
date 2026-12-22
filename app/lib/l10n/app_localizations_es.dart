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
      'Una bitácora de buceo sencilla. Carga inmersiones desde tu ordenador y vincúlalas con tus buddies.';

  @override
  String get diveIn => 'Iniciar sesión';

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
      'La profundidad, el tiempo y la temperatura vienen de tu ordenador de buceo y no se pueden cambiar aquí.';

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
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV o una exportación de Diving Log 6';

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
  String get dragToInspectHint => 'Desliza sobre el perfil';

  @override
  String get analyzeChartAction => 'Analizar';

  @override
  String get depthAxisLegend => 'Profundidad, m';

  @override
  String get decoStopLegend => 'Parada deco';

  @override
  String get chartGridToggle => 'Cuadrícula';

  @override
  String get chartZoomHint =>
      'Pellizca para ampliar, mueve con dos dedos, doble toque para volver';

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
    return 'Nueva inmersión n.º $number';
  }

  @override
  String get startTimeLabel => 'Inicio';

  @override
  String get siteLabel => 'Punto de buceo';

  @override
  String get recentSitesLabel => 'Puntos recientes';

  @override
  String get depthMetersLabel => 'Profundidad, m';

  @override
  String get diveTimeMinutesLabel => 'Tiempo, min';

  @override
  String get minTempFieldLabel => 'Temp. mín., °C';

  @override
  String get gasOther => 'Otro';

  @override
  String get addPhotoAction => 'Foto';

  @override
  String get addBuddyAction => 'Buddy';

  @override
  String get buddiesTitle => 'Buddies';

  @override
  String get checkNumberError => 'Revisa este número';

  @override
  String get waitingToUpload => 'Guardada en el teléfono, pendiente de subir';

  @override
  String diveNotUploaded(String reason) {
    return 'No subida: $reason';
  }

  @override
  String get offlineNotice =>
      'No tienes conexión. Las nuevas inmersiones se guardan en el teléfono.';

  @override
  String get chooseFromLibrary => 'Elegir de la galería';

  @override
  String get takeAPhoto => 'Hacer una foto';

  @override
  String get recentBuddiesLabel => 'Inmersiones recientes';

  @override
  String get frequentBuddiesLabel => 'Más frecuentes';

  @override
  String get otherBuddiesLabel => 'Todos los demás';

  @override
  String get searchOrAddBuddyHint => 'Busca o añade un nombre';

  @override
  String addBuddyNamed(String name) {
    return 'Añadir «$name»';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones',
      one: '$count inmersión',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Cargar inmersiones';

  @override
  String get searchingComputerTitle => 'Buscando tu ordenador';

  @override
  String get searchingComputerBody =>
      'Activa el Bluetooth de tu Shearwater y mantenlo cerca del teléfono';

  @override
  String get foundNearbyLabel => 'Encontrado cerca';

  @override
  String get tapToLoad => 'Toca para cargar inmersiones';

  @override
  String lastLoadedOn(String date) {
    return 'Última carga: $date';
  }

  @override
  String get anotherComputerTitle => 'Otro ordenador';

  @override
  String get importFileAction => 'Importar un archivo';

  @override
  String get computerNotFoundAction => 'No encuentra mi Shearwater';

  @override
  String get whatToCheck => 'Qué revisar';

  @override
  String get cantSeeComputerTitle => 'No se ve tu Shearwater';

  @override
  String get couldNotConnectComputerTitle => 'No se pudo conectar';

  @override
  String get computerConnectionLostTitle => 'Se perdió la conexión';

  @override
  String get bluetoothOffTitle =>
      'El Bluetooth está desactivado en este teléfono';

  @override
  String get bluetoothNotAllowedTitle => 'El Bluetooth no está permitido';

  @override
  String get bluetoothNotSupportedTitle =>
      'Este teléfono no tiene Bluetooth para ordenadores de buceo';

  @override
  String get oneOfThreeHelps => 'Normalmente ayuda una de estas tres cosas';

  @override
  String get tipTurnOnTitle => 'Activa el Bluetooth en el menú del ordenador';

  @override
  String get tipTurnOnBody => 'Se apaga solo al cabo de un rato';

  @override
  String get tipCloseAppsTitle => 'Cierra otras apps de buceo';

  @override
  String get tipCloseAppsBody => 'El ordenador solo habla con una app a la vez';

  @override
  String get tipAllowTitle => 'Revisa el Bluetooth del teléfono';

  @override
  String get tipAllowBody =>
      'Debe estar activado y permitido para DiveBubble en los ajustes del teléfono';

  @override
  String get openSettingsAction => 'Abrir ajustes';

  @override
  String get stillStuckTitle => '¿No ha funcionado?';

  @override
  String get fromComputersAppBody => 'Desde la app de tu ordenador';

  @override
  String get recordByHandAction => 'Anotar a mano';

  @override
  String get computerDataLaterBody =>
      'Los datos del ordenador se pueden añadir después';

  @override
  String get searchAgainAction => 'Buscar de nuevo';

  @override
  String connectingTo(String name) {
    return 'Conectando con $name';
  }

  @override
  String get readingDivesTitle => 'Leyendo inmersiones';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones leídas',
      one: '$count inmersión leída',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Mantén el ordenador cerca del teléfono. Tarda unos 10 segundos por inmersión.';

  @override
  String get firstLoadHint =>
      'Primero llegan las más recientes, así que puedes parar cuando quieras.';

  @override
  String get stopReadingAction => 'Parar';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones nuevas',
      one: '$count inmersión nueva',
      zero: 'No hay inmersiones nuevas',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones por completar',
      one: '$count inmersión por completar',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog =>
      'Las demás ya están en tu bitácora, así que las saltamos';

  @override
  String get allDivesInLog =>
      'Todo lo de este ordenador ya está en tu bitácora';

  @override
  String get readingStoppedNotice =>
      'Paraste antes del final. Esto es lo que se leyó.';

  @override
  String get connectionLostNotice =>
      'Se perdió la conexión. Esto es lo que se leyó, vuelve a cargar para obtener el resto.';

  @override
  String get inLogWithoutChart => 'En tu bitácora, pero sin perfil';

  @override
  String completesYourDive(int number) {
    return 'Completa tu inmersión n.º $number';
  }

  @override
  String get completeDiveNote =>
      'Añadiremos el perfil y los datos del ordenador. El lugar, la foto, los buddies y las notas siguen siendo tuyos.';

  @override
  String saveCount(int count) {
    return 'Guardar: $count';
  }

  @override
  String get checkAllDivesAction =>
      'Revisar todas las inmersiones del ordenador';

  @override
  String get divesSavedTitle => 'Inmersiones guardadas';

  @override
  String get whereDidYouDive =>
      '¿Dónde buceaste? También puedes rellenarlo después.';

  @override
  String get siteNameHint => 'Nombre';

  @override
  String get qrPageTitle => 'Buceamos juntos';

  @override
  String get qrShowTab => 'Mostrar QR';

  @override
  String get qrScanTab => 'Escanear';

  @override
  String get qrOtherDive => 'Otra';

  @override
  String get qrHint =>
      'Un código para todo el grupo.\nFunciona también sin internet.';

  @override
  String get qrAlreadyInDive => 'Ya en esta inmersión';

  @override
  String get sendLinkAction => 'Enviar enlace';

  @override
  String get qrNoDivesYet =>
      'Registra primero una inmersión y luego muestra su QR a tus buddies.';

  @override
  String get qrScanPrompt => 'Apunta la cámara al QR de tu buddy';

  @override
  String get qrScanSubtitle => 'Sirve un QR de inmersión o de perfil';

  @override
  String get qrNotOurs => 'Este QR no es de DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Permite el acceso a la cámara en Ajustes para escanear un QR.';

  @override
  String get chooseDiveTitle => 'Elige una inmersión';

  @override
  String get diveFromBuddyTitle => 'Inmersión de un buddy';

  @override
  String sharesDiveWithYou(String name) {
    return '$name comparte una inmersión contigo';
  }

  @override
  String get looksLikeSameDive => 'Parece la misma inmersión';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Será tu inmersión n.º $number';
  }

  @override
  String get sharedDiveEditHint =>
      'Puedes ajustar la profundidad y el tiempo después: cada buceador tiene los suyos.';

  @override
  String get sharedDivePrivacy =>
      'Quienes estuvieron en la inmersión verán tu perfil y esta inmersión: lugar, fecha, profundidad, tiempo, perfil y foto. Tus notas solo las ves tú.';

  @override
  String linkDivesBody(String name) {
    return 'Tus datos no cambian. $name recibe una solicitud de buddy y, cuando la acepte, apareceréis en los buddies del otro.';
  }

  @override
  String get compareYours => 'La tuya';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Inicio';

  @override
  String get compareDepth => 'Profundidad';

  @override
  String get compareTime => 'Tiempo';

  @override
  String get linkDivesAction => 'Vincular inmersiones';

  @override
  String get differentDiveAction => 'Es otra inmersión';

  @override
  String get addToMyLogAction => 'Añadir a mi bitácora';

  @override
  String get declineAction => 'Rechazar';

  @override
  String get ownDiveScanned => 'Es tu propia inmersión.';

  @override
  String get ownProfileScanned => 'Es tu propio código.';

  @override
  String get diveAlreadyInLog =>
      'Esta inmersión ya está vinculada en tu bitácora.';

  @override
  String couldNotOpenDive(String error) {
    return 'No se pudo abrir la inmersión: $error';
  }

  @override
  String get diveAddedFromBuddy => 'Inmersión añadida a tu bitácora';

  @override
  String get divesLinked => 'Inmersiones vinculadas';

  @override
  String buddyTaggedYou(String name) {
    return '$name te ha etiquetado en una inmersión';
  }

  @override
  String get viewAction => 'Ver';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes de buddy',
      one: '1 solicitud de buddy',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Buddies';

  @override
  String get addToListAction => 'Añadir';

  @override
  String wantsToBeBuddy(String name) {
    return '$name quiere añadirte como buddy';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Solicitud del $date';
  }

  @override
  String get acceptBuddyAction => 'Añadir';

  @override
  String get divedTogetherSection => 'Buceamos juntos';

  @override
  String get notDivedYetSection => 'Aún no habéis buceado juntos';

  @override
  String get namedBuddiesSection => 'Añadidos por nombre';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones juntos',
      one: '1 inmersión juntos',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Invitar';

  @override
  String inviteMessage(String link) {
    return 'Llevemos nuestras bitácoras en DiveBubble y vinculemos nuestras inmersiones. Añádeme como buddy: $link';
  }

  @override
  String get noBuddiesYet => 'Aún no tienes buddies';

  @override
  String get noBuddiesBody =>
      'Después de una inmersión, muestra su QR a tus buddies o comparte tu código de buddy.';

  @override
  String get diverProfileTitle => 'Perfil de buceador';

  @override
  String get notDivedTogetherYet => 'Aún no habéis buceado juntos';

  @override
  String get addBuddyStep1Title => 'Envías una solicitud';

  @override
  String addBuddyStep1Body(String name) {
    return '$name recibe una notificación';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name confirma';
  }

  @override
  String get addBuddyStep2Body => 'Entonces veis vuestros perfiles';

  @override
  String get addBuddyStep3Title => 'Bucead y etiquetaos';

  @override
  String get addBuddyStep3Body => 'Elige de tu lista, sin QR';

  @override
  String get logStaysClosed =>
      'Tu bitácora sigue cerrada hasta que cada uno la abra.';

  @override
  String get addToBuddiesAction => 'Añadir a buddies';

  @override
  String get buddyRequestSent => 'Solicitud enviada';

  @override
  String buddyAdded(String name) {
    return '$name ya está en tus buddies';
  }

  @override
  String get buddyCodeHint =>
      'Tus buddies te añaden con este QR.\nTú confirmas cada solicitud.';

  @override
  String get scanBuddyQrAction => 'Escanear el QR de un buddy';

  @override
  String buddyCodeShareText(String link) {
    return 'Añádeme como buddy en DiveBubble: $link';
  }

  @override
  String diveShareText(String link) {
    return 'Nuestra inmersión en DiveBubble: $link';
  }

  @override
  String get removeBuddyAction => 'Quitar de buddies';

  @override
  String removeBuddyConfirm(String name) {
    return '¿Quitar a $name de tus buddies? Las inmersiones vinculadas siguen vinculadas.';
  }

  @override
  String get leaveDiveAction => 'Salir de esta inmersión';

  @override
  String get leaveDiveConfirm =>
      'La inmersión sigue en tu bitácora, pero ya no estará vinculada a las de tus buddies.';

  @override
  String get yourBuddiesLabel => 'Tus buddies';

  @override
  String get getsDiveSuggested => 'Recibirá la inmersión como sugerencia';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
      zero: 'Nadie todavía',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes',
      one: '1 solicitud',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours h';
  }

  @override
  String showAllCount(int count) {
    return 'Ver las $count';
  }

  @override
  String get suggestedLabel => 'Sugerido';

  @override
  String get showProfileAction => 'Mostrar perfil';

  @override
  String get addLevelRow => 'Añade tu nivel';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Nada todavía',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Quién ve qué';

  @override
  String get privacyRowSubtitle => 'Perfil, bitácora y nombre en enlaces';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsRowSubtitle => 'Idioma, notificaciones, cuenta';

  @override
  String get privacyProfileSection => 'Mi perfil por enlace';

  @override
  String get privacyBuddiesOption => 'Buddies';

  @override
  String get privacyProfileBuddiesHint =>
      'La página muestra solo tu nombre; tus buddies ven tu perfil en la app';

  @override
  String get privacyAnyoneWithLink => 'Cualquiera con el enlace';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Tu perfil y estadísticas en la página. Útil para enseñarlo a un centro de buceo';

  @override
  String get privacyLogSection => 'Mi bitácora';

  @override
  String get privacyOnlyMe => 'Solo yo';

  @override
  String get privacyOnlyMeHint =>
      'Los buddies solo ven las inmersiones que hicisteis juntos';

  @override
  String get privacyLogBuddiesHint => 'Todas mis inmersiones, sin notas';

  @override
  String get linkNameLabel => 'Nombre en enlaces';

  @override
  String get linkNameHint =>
      'Quien recibe tu enlace o QR lo ve en el navegador. También vale un apodo.';

  @override
  String get couldNotSave =>
      'No se pudo guardar. Revisa la conexión e inténtalo de nuevo.';

  @override
  String get openInBrowserTitle => 'Abrir en el navegador';

  @override
  String get openInBrowserSubtitle =>
      'Para enseñar tu perfil en un centro de buceo';

  @override
  String get browserShowsTitle => 'Qué muestra el navegador';

  @override
  String get browserShowsProfile =>
      'Nombre de los enlaces, ciudad, idiomas, nivel, certificaciones, número de inmersiones, profundidad máxima y fecha de la última. Tu bitácora y los números de certificación quedan ocultos.';

  @override
  String get browserShowsName =>
      'Solo el nombre de los enlaces y una invitación a instalar la app.';

  @override
  String get seeHowItLooks => 'Ver cómo queda';

  @override
  String buddyLogSection(String name) {
    return 'Bitácora de $name';
  }

  @override
  String get shareDiveTitle => 'Compartir inmersión';

  @override
  String get shareCardPhoto => 'Foto';

  @override
  String get shareCardChart => 'Perfil';

  @override
  String get buddyNamesOnCard => 'Nombres de buddies en la tarjeta';

  @override
  String get hiddenByDefault => 'Ocultos por defecto';

  @override
  String get shareImageAction => 'Compartir imagen';

  @override
  String get divedTogetherShowQr => '¿Buceasteis juntos? Mostrar QR';

  @override
  String get cardDepthLabel => 'profundidad';

  @override
  String get cardTimeLabel => 'tiempo';

  @override
  String get cardWaterLabel => 'agua';

  @override
  String cardTogether(String names) {
    return 'Juntos: $names';
  }

  @override
  String get garminImportTitle => 'Inmersiones de un reloj Garmin';

  @override
  String get garminImportBody =>
      'Abre la inmersión en connect.garmin.com en el navegador, pulsa el engranaje y elige Exportar original. Luego importa el archivo aquí o compártelo con DiveBubble desde el teléfono.';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get storedOnThisPhoneNotice => 'Guardado solo en este teléfono';

  @override
  String get signInToKeepReason =>
      'Es gratis. Las inmersiones de este teléfono pasan a tu cuenta.';

  @override
  String get signInToLinkReason =>
      'Para vincular inmersiones con tus buddies necesitas una cuenta. Es gratis, y las inmersiones del teléfono pasan a ella.';

  @override
  String get signInToImportReason =>
      'Para importar un archivo necesitas una cuenta. Es gratis, y las inmersiones del teléfono pasan a ella.';

  @override
  String get savedOnThisPhoneTitle => 'Guardado en este teléfono';

  @override
  String get savedOnThisPhoneBody =>
      'Sin cuenta, tus inmersiones se quedan solo aquí: no pasan a un teléfono nuevo y se pierden si borras la app. Inicia sesión para guardarlas en tu cuenta, es gratis.';

  @override
  String get continueWithoutAccount => 'Seguir sin cuenta';

  @override
  String get anotherComputerBody =>
      'Por Bluetooth, de momento solo Shearwater. Dinos cuál tienes para saber cuál añadir después';

  @override
  String get tellComputerTitle => '¿Qué ordenador tienes?';

  @override
  String get tellComputerHint => 'p. ej. Suunto D5';

  @override
  String get tellComputerThanks =>
      '¡Gracias! Nos ayuda a elegir qué ordenadores añadir después.';

  @override
  String get sendAction => 'Enviar';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones están solo en este teléfono',
      one: '1 inmersión está solo en este teléfono',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Tu bitácora se queda en este teléfono';

  @override
  String get guestAccountBody =>
      'Una cuenta gratis las conserva al cambiar de teléfono y te permite vincular inmersiones con tus buddies, mostrar tu QR y compartir tu perfil.';

  @override
  String get importNeedsConnection =>
      'Sin conexión. Los archivos se leen en nuestro servidor, así que la importación necesita internet. Inténtalo cuando tengas conexión.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Sitios en $country';
  }

  @override
  String get chooseDivesToLoadTitle => '¿Qué inmersiones cargar?';

  @override
  String get chooseDivesToLoadBody =>
      'Las inmersiones nuevas desde la última carga ya están marcadas. Las que ya están en tu registro aparecen indicadas.';

  @override
  String get inLogLabel => 'En el registro';

  @override
  String get updateChartLabel => 'Actualizar perfil';

  @override
  String get pickAllAction => 'Seleccionar todas';

  @override
  String get pickNoneAction => 'Quitar todas';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cargar $count inmersiones',
      one: 'Cargar $count inmersión',
      zero: 'Elige inmersiones',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Otro nitrox…';

  @override
  String get trimixAction => 'Trimix…';

  @override
  String get nitroxTitle => 'Nitrox';

  @override
  String get trimixTitle => 'Trimix';

  @override
  String get oxygenLabel => 'Oxígeno';

  @override
  String get heliumLabel => 'Helio';

  @override
  String get nitroxRule => 'De 21 a 100%';

  @override
  String get trimixRule =>
      'Oxígeno desde 5%, helio desde 1%, juntos hasta 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se añadieron gráficos a $count inmersiones de tu registro',
      one: 'Se añadió el gráfico a $count inmersión de tu registro',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name sale de tus buddies y no podrá enviarte solicitudes ni sugerirte inmersiones. Puedes deshacerlo en Usuarios bloqueados.';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count especialidades',
      one: '$count especialidad',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'Novedades';

  @override
  String get whatsNewBody =>
      'Un nuevo perfil de inmersión con más datos de tu ordenador. Para tenerlo en las inmersiones cargadas antes:';

  @override
  String get whatsNewLoadAgain => 'Carga las inmersiones desde tu ordenador';

  @override
  String get whatsNewImportAgain => 'Importa el archivo de nuevo';

  @override
  String get whatsNewNoDuplicates =>
      'Tus inmersiones no se duplicarán, solo se actualizarán sus datos.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inmersiones actualizadas',
      one: '$count inmersión actualizada',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Ocultar teclado';
}
