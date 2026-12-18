// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'DiveBubble';

  @override
  String get introSubtitle =>
      'Создавайте дайв-трипы, знакомьтесь с бадди и планируйте логистику вместе.';

  @override
  String get diveIn => 'Погнали';

  @override
  String get skipForNow => 'Пропустить';

  @override
  String get signIn => 'Войти';

  @override
  String get enterYourEmail => 'Введите вашу почту';

  @override
  String get enterCodeSentToYou => 'Введите код, который мы отправили';

  @override
  String get continueWithGoogle => 'Продолжить с Google';

  @override
  String get continueWithApple => 'Продолжить с Apple';

  @override
  String get continueWithEmail => 'Продолжить с почтой';

  @override
  String enterCodeSentTo(String email) {
    return 'Введите код, отправленный на $email';
  }

  @override
  String get verify => 'Подтвердить';

  @override
  String get useADifferentEmail => 'Использовать другую почту';

  @override
  String get email => 'Почта';

  @override
  String get sendCode => 'Отправить код';

  @override
  String get useADifferentSignInMethod => 'Использовать другой способ входа';

  @override
  String get stayInTheLoop => 'Будьте в курсе';

  @override
  String get pushPermissionBody =>
      'Получайте уведомления о новых сообщениях, изменениях в трипах и о том, кто присоединяется к поездке. Это можно отключить в любой момент в настройках профиля.';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get addYourCertifications => 'Добавьте сертификации';

  @override
  String get certificationsOnboardingBody =>
      'Уровень показывает другим дайверам, что вы готовы к трипу, а для некоторых трипов требуется минимальный уровень. Изменить это можно в любой момент в профиле.';

  @override
  String get level => 'Уровень';

  @override
  String get pleaseSelectALevel => 'Пожалуйста, выберите уровень';

  @override
  String get selectLevel => 'Выберите уровень';

  @override
  String get agencyOptional => 'Агентство (необязательно)';

  @override
  String get notSet => 'Не указано';

  @override
  String get certificationNumberOptional => 'Номер сертификата (необязательно)';

  @override
  String get saveAndContinue => 'Сохранить и продолжить';

  @override
  String errorWithMessage(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get you => 'Вы';

  @override
  String get diver => 'Дайвер';

  @override
  String get searchBubbles => 'Поиск по Bubbles';

  @override
  String get noMatches => 'Совпадений нет.';

  @override
  String get share => 'Поделиться';

  @override
  String get documentFallbackName => 'Документ.pdf';

  @override
  String get copiedToClipboard => 'Скопировано';

  @override
  String get deleteThisMessageTitle => 'Удалить это сообщение?';

  @override
  String get deleteThisMessageBody =>
      'Это необратимо — сообщение будет удалено для всех в этом Bubble.';

  @override
  String couldNotDeleteMessage(String error) {
    return 'Не удалось удалить сообщение: $error';
  }

  @override
  String couldNotReact(String error) {
    return 'Не удалось поставить реакцию: $error';
  }

  @override
  String get reply => 'Ответить';

  @override
  String get copyText => 'Скопировать текст';

  @override
  String get report => 'Пожаловаться';

  @override
  String get removeDocumentFirst =>
      'Сначала удалите документ, чтобы добавить фото.';

  @override
  String onlyNAttachmentsAllowed(int max) {
    return 'В одном сообщении можно отправить не более $max вложений.';
  }

  @override
  String get documentOnlyOnItsOwn =>
      'Документ можно отправить только отдельно.';

  @override
  String get someFilesTooLarge => 'Некоторые файлы слишком большие.';

  @override
  String couldNotSendAttachment(String error) {
    return 'Не удалось отправить вложение: $error';
  }

  @override
  String get noMessagesYet => 'Пока нет сообщений';

  @override
  String get tripCancelledReadOnly =>
      'Этот трип отменён — чат доступен только для чтения.';

  @override
  String replyingTo(String name) {
    return 'Ответ для $name';
  }

  @override
  String get captionOptional => 'Подпись (необязательно)';

  @override
  String get messageHint => 'Сообщение';

  @override
  String get messageDeleted => 'Сообщение удалено';

  @override
  String attachmentsCountLabel(int count) {
    return '📎 $count вложений';
  }

  @override
  String get photoLabel => '📷 Фото';

  @override
  String get videoLabel => '🎬 Видео';

  @override
  String get pdfLabel => '📄 PDF';

  @override
  String get newMessages => 'Новые сообщения';

  @override
  String get productObserver => 'Product Observer';

  @override
  String get reportMessageTitle => 'Пожаловаться на сообщение';

  @override
  String get detailsOptional => 'Подробности (необязательно)';

  @override
  String get sendReport => 'Отправить жалобу';

  @override
  String get reportSentThankYou => 'Жалоба отправлена — спасибо.';

  @override
  String couldNotSendReport(String error) {
    return 'Не удалось отправить жалобу: $error';
  }

  @override
  String get thankYou => 'Спасибо!';

  @override
  String get giveFeedback => 'Оставить отзыв';

  @override
  String get howUsefulQuestion =>
      'Насколько полезен был DiveBubble для этого трипа?';

  @override
  String get whatDidHelpQuestion => 'В чём вам помог DiveBubble?';

  @override
  String get whatShouldImproveQuestion => 'Что нам стоит улучшить?';

  @override
  String get optionalHintText => 'Необязательно';

  @override
  String get canContactAboutFeedback =>
      'Можем ли мы связаться с вами по поводу отзыва?';

  @override
  String get submitFeedback => 'Отправить отзыв';

  @override
  String couldNotSendFeedback(String error) {
    return 'Не удалось отправить отзыв: $error';
  }

  @override
  String get reportReasonSpam => 'Спам';

  @override
  String get reportReasonHarassment => 'Домогательства';

  @override
  String get reportReasonInappropriateContent => 'Неприемлемый контент';

  @override
  String get reportReasonOther => 'Другое';

  @override
  String get helpedWithTripInformation => 'Информация о трипе';

  @override
  String get helpedWithChattingWithParticipants => 'Общение с участниками';

  @override
  String get helpedWithFindingTransport => 'Поиск транспорта';

  @override
  String get helpedWithFindingBuddy => 'Поиск бадди';

  @override
  String get helpedWithNothingYet => 'Пока ничего';

  @override
  String couldNotSharePhoto(String error) {
    return 'Не удалось поделиться фото: $error';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Не удалось поделиться видео: $error';
  }

  @override
  String get couldNotLoadVideo => 'Не удалось загрузить видео';

  @override
  String couldNotLoadMedia(String error) {
    return 'Не удалось загрузить медиа: $error';
  }

  @override
  String get noPhotosOrVideosSharedYet => 'Пока нет фото или видео';

  @override
  String couldNotLoadFiles(String error) {
    return 'Не удалось загрузить файлы: $error';
  }

  @override
  String get noFilesSharedYet => 'Пока нет файлов';

  @override
  String couldNotLoadLinks(String error) {
    return 'Не удалось загрузить ссылки: $error';
  }

  @override
  String get noLinksSharedYet => 'Пока нет ссылок';

  @override
  String get shareToABubble => 'Поделиться в Bubble';

  @override
  String get noBubblesYet => 'Пока нет Bubbles';

  @override
  String get joinATripToShareInto =>
      'Присоединитесь к трипу, чтобы получить Bubble, в который можно поделиться.';

  @override
  String get bubblesTabTitle => 'Bubbles';

  @override
  String get diveLogTabTitle => 'Логбук';

  @override
  String get profileTabTitle => 'Профиль';

  @override
  String get signInToSeeYourTrips => 'Войдите, чтобы увидеть свои трипы';

  @override
  String get logInToViewTripsBody =>
      'Войдите, чтобы увидеть трипы, к которым вы присоединились, и их групповые чаты.';

  @override
  String get startYourFirstBubble => 'Начните свой первый Bubble';

  @override
  String get startYourFirstBubbleBody =>
      'Создайте трип или присоединитесь по коду — чат, транспорт и детали трипа в одном месте.';

  @override
  String get createTrip => 'Создать трип';

  @override
  String get joinTrip => 'Присоединиться';

  @override
  String get chatTabLabel => 'Чат';

  @override
  String get transportTabLabel => 'Транспорт';

  @override
  String get buddyTabLabel => 'Бадди';

  @override
  String get expensesTabLabel => 'Расходы';

  @override
  String get archive => 'В архив';

  @override
  String get unarchive => 'Из архива';

  @override
  String get cancelTrip => 'Отменить трип';

  @override
  String get leave => 'Покинуть';

  @override
  String couldNotArchive(String error) {
    return 'Не удалось архивировать: $error';
  }

  @override
  String couldNotUnarchive(String error) {
    return 'Не удалось разархивировать: $error';
  }

  @override
  String get leaveBubbleTitle => 'Покинуть этот Bubble?';

  @override
  String get leaveBubbleBody =>
      'Вы потеряете своё место и сможете присоединиться позже, если будут места.';

  @override
  String couldNotLeave(String error) {
    return 'Не удалось покинуть: $error';
  }

  @override
  String get cancelTripTitle => 'Отменить этот трип?';

  @override
  String get cancelTripBody =>
      'У всех участников останется доступ к истории чата, но никто — включая вас — не сможет отправлять сообщения, присоединяться или организовывать транспорт. Это необратимо.';

  @override
  String get neverMind => 'Не сейчас';

  @override
  String couldNotCancel(String error) {
    return 'Не удалось отменить: $error';
  }

  @override
  String get cancelledStatus => 'Отменён';

  @override
  String get pastStatus => 'Прошёл';

  @override
  String get activeStatus => 'Активен';

  @override
  String get archivedChats => 'Архивные чаты';

  @override
  String get noArchivedChats => 'Нет архивных чатов';

  @override
  String get archivedChatsEmptyBody =>
      'Bubbles, которые вы архивируете, появятся здесь — смахните или разархивируйте, чтобы вернуть обратно.';

  @override
  String get typeOfferRide => 'Предлагаю место в машине';

  @override
  String get typeShareRental => 'Делюсь арендой';

  @override
  String get carCancelledByOrganizer =>
      'Эта машина была отменена организатором.';

  @override
  String get noTransportWasArranged => 'Транспорт не был организован';

  @override
  String get beFirstToShareTransport =>
      'Будьте первым, кто поделится транспортом';

  @override
  String get tripCancelledSimple => 'Этот трип отменён.';

  @override
  String get offerRideOrShareRental =>
      'Предложите место в машине или поделитесь арендой, чтобы к вам могли присоединиться.';

  @override
  String get addTransportInfo => 'Добавить транспорт';

  @override
  String seatsTakenLabel(int joined, int total) {
    return 'Занято $joined из $total мест';
  }

  @override
  String get joinedStatus => 'Участвую';

  @override
  String get fullStatus => 'Мест нет';

  @override
  String get organizerLabel => 'Организатор';

  @override
  String get organizerYou => 'Организатор · Вы';

  @override
  String get joinedDivers => 'Участники';

  @override
  String get noOneHasJoinedYet => 'Пока никто не присоединился';

  @override
  String get cancelCarOffer => 'Отменить машину';

  @override
  String get leaveCar => 'Покинуть машину';

  @override
  String get join => 'Присоединиться';

  @override
  String get seatsOptional => 'Мест (необязательно)';

  @override
  String get detailsTimePickupOptional =>
      'Детали — время, место встречи (необязательно)';

  @override
  String get add => 'Добавить';

  @override
  String get buddyGroupCancelledByOrganizer =>
      'Эта группа бадди была отменена организатором.';

  @override
  String get noBuddyRequestsWereMade => 'Запросов на бадди не было';

  @override
  String get beFirstToLookForBuddy => 'Будьте первым, кто ищет бадди';

  @override
  String get requestBuddySoOthersCanJoin =>
      'Оставьте запрос на бадди, чтобы другие могли присоединиться к вам для этого дайва.';

  @override
  String get requestABuddy => 'Найти бадди';

  @override
  String get buddyRequestTitle => 'Запрос на бадди';

  @override
  String divesCountLabel(int count) {
    return '$count погружений';
  }

  @override
  String get creatorLabel => 'Создатель';

  @override
  String get creatorYou => 'Создатель · Вы';

  @override
  String get groupLabel => 'Группа';

  @override
  String get cancelBuddyRequest => 'Отменить запрос';

  @override
  String get leaveBuddyGroup => 'Покинуть группу';

  @override
  String get otherDiversWillSeeRequest =>
      'Другие дайверы на этом трипе увидят ваш запрос и смогут присоединиться.';

  @override
  String get request => 'Отправить';

  @override
  String get about => 'О приложении';

  @override
  String versionLabel(String version) {
    return 'Версия $version';
  }

  @override
  String get gearLockerTitle => 'Снаряжение';

  @override
  String ownedOfTotalInLocker(int owned, int total) {
    return '$owned/$total в наличии';
  }

  @override
  String get clearCacheTitle => 'Очистить кэш?';

  @override
  String get clearCacheBody =>
      'Это удалит скачанные фото и файлы с этого устройства. В самих чатах трипов ничего не удаляется — файлы просто скачаются заново при следующем открытии.';

  @override
  String get clear => 'Очистить';

  @override
  String get cacheCleared => 'Кэш очищен.';

  @override
  String couldNotClearCache(String error) {
    return 'Не удалось очистить кэш: $error';
  }

  @override
  String get storageTitle => 'Хранилище';

  @override
  String get clearCacheRow => 'Очистить кэш';

  @override
  String get clearCacheSubtitle =>
      'Удаляет скачанные фото и файлы чатов с этого устройства';

  @override
  String couldNotUnblock(String error) {
    return 'Не удалось разблокировать: $error';
  }

  @override
  String get blockedUsersTitle => 'Заблокированные';

  @override
  String get noBlockedUsers => 'Нет заблокированных пользователей.';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get copyEmailAddress => 'Скопировать адрес почты';

  @override
  String get emailAddressCopied => 'Адрес почты скопирован';

  @override
  String get legalTitle => 'Правовая информация';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get contactSupport => 'Связаться с поддержкой';

  @override
  String get addADive => 'Добавить дайв';

  @override
  String get updateLevelTitle => 'Изменить уровень';

  @override
  String get save => 'Сохранить';

  @override
  String get addSpeciality => 'Добавить специализацию';

  @override
  String get specialityName => 'Название специализации';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get pushNotificationsLabel => 'Push-уведомления';

  @override
  String get pushDisabledInSystemSettings =>
      'Отключены в системных настройках — сначала включите уведомления DiveBubble там';

  @override
  String get tapToEnableNotifications => 'Нажмите, чтобы включить уведомления';

  @override
  String get newMessagesTripUpdatesEtc =>
      'Новые сообщения, изменения в трипах и многое другое';

  @override
  String get verified => 'Подтверждено';

  @override
  String get addCertificate => 'Добавить сертификат';

  @override
  String get blockThisUserTitle => 'Заблокировать этого пользователя?';

  @override
  String get blockUserBody =>
      'Вы больше не будете видеть его сообщения в общих чатах трипов. Отменить это можно в Профиль → Заблокированные.';

  @override
  String get block => 'Заблокировать';

  @override
  String get blockUserTooltip => 'Заблокировать пользователя';

  @override
  String get blockedManageBody =>
      'Заблокирован. Управление — в Профиль → Заблокированные.';

  @override
  String couldNotBlockUser(String error) {
    return 'Не удалось заблокировать пользователя: $error';
  }

  @override
  String get bioLabel => 'О себе';

  @override
  String get divesLabel => 'Погружения';

  @override
  String get languagesLabel => 'Языки';

  @override
  String get memberSinceLabel => 'В приложении с';

  @override
  String get editProfileTitle => 'Редактировать профиль';

  @override
  String get displayNameLabel => 'Отображаемое имя';

  @override
  String get displayNameHelper =>
      'Показывается другим дайверам вместо настоящего имени';

  @override
  String get pleaseEnterDisplayName => 'Пожалуйста, введите отображаемое имя';

  @override
  String get locationLabel => 'Местоположение';

  @override
  String get useCurrentLocationTooltip => 'Использовать текущее местоположение';

  @override
  String get unloggedDivesLabel => 'Незалогированные погружения';

  @override
  String get unloggedDivesHelper =>
      'Погружения, которых нет в вашем дневнике — учитываются вместе с ним в общем счёте';

  @override
  String get allDivesAreLogged => 'Все мои погружения в дневнике';

  @override
  String get selectLanguages => 'Выберите языки';

  @override
  String get zeroOutUnloggedDivesTitle =>
      'Обнулить незалогированные погружения?';

  @override
  String get zeroOutUnloggedDivesBody =>
      'Это обнулит число выше. Записи в дневнике не затрагиваются — меняется только вручную введённое число.';

  @override
  String get zeroOut => 'Обнулить';

  @override
  String get editDiveTitle => 'Изменить дайв';

  @override
  String get addDiveTitle => 'Добавить дайв';

  @override
  String get computerDataLockedNotice =>
      'Depth, time and temperature came from your dive computer and can\'t be changed here.';

  @override
  String get dateLabel => 'Дата';

  @override
  String get timeLabel => 'Время';

  @override
  String get maxDepthLabel => 'Макс. глубина';

  @override
  String get avgDepthLabel => 'Средняя глубина';

  @override
  String get durationLabel => 'Продолжительность';

  @override
  String get minTemperatureLabel => 'Мин. температура';

  @override
  String get minTempLabel => 'Мин. темп.';

  @override
  String get maxTempLabel => 'Макс. темп.';

  @override
  String get countryLabel => 'Страна';

  @override
  String get diveSiteLabel => 'Место погружения';

  @override
  String get notesLabel => 'Заметки';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get deleteThisDiveTitle => 'Удалить этот дайв?';

  @override
  String get cantBeUndone => 'Это необратимо.';

  @override
  String get gearEssentialSection => 'ОСНОВНОЕ';

  @override
  String get gearAdditionalSection => 'ДОПОЛНИТЕЛЬНОЕ';

  @override
  String get addItem => 'Добавить предмет';

  @override
  String get gearOwned => 'Есть';

  @override
  String get gearMissing => 'Нет';

  @override
  String get gearUsuallyRent => 'Обычно в аренду';

  @override
  String get addItemSheetBody =>
      'Для всего, что не входит в основной список — фонарь, экшн-камера, буй...';

  @override
  String get itemNameLabel => 'Название предмета';

  @override
  String get gearItemBoots => 'Ботинки';

  @override
  String get gearItemFins => 'Ласты';

  @override
  String get gearItemBcd => 'BCD';

  @override
  String get gearItemWetsuitShorty5mm => 'Гидрокостюм shorty 5мм';

  @override
  String get gearItemWetsuit5mm => 'Гидрокостюм 5мм';

  @override
  String get gearItemWetsuit7mm => 'Гидрокостюм 7мм';

  @override
  String get gearItemWetsuit9mm => 'Гидрокостюм 9мм';

  @override
  String get gearItemSemidrySuit => 'Полусухой костюм';

  @override
  String get gearItemDrySuit => 'Сухой костюм';

  @override
  String get gearItemHelmet => 'Шлем';

  @override
  String get gearItemGloves => 'Перчатки';

  @override
  String get gearItemRegulator => 'Регулятор';

  @override
  String get gearItemComputer => 'Компьютер';

  @override
  String get gearItemMask => 'Маска';

  @override
  String get shareToBubble => 'Поделиться в Bubble';

  @override
  String get sourceLabel => 'Источник';

  @override
  String get importedValue => 'Импортировано';

  @override
  String get manualValue => 'Вручную';

  @override
  String diveOnDate(String date) {
    return 'Дайв $date';
  }

  @override
  String labelColonValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get sharedToBubble => 'Отправлено в Bubble';

  @override
  String couldNotShare(String error) {
    return 'Не удалось поделиться: $error';
  }

  @override
  String get haventJoinedAnyBubblesYet =>
      'Вы пока не присоединились ни к одному Bubble.';

  @override
  String selectedCountLabel(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get noDivesLoggedYet => 'Пока нет записей о погружениях';

  @override
  String get addDiveOrImportBody =>
      'Добавьте дайв вручную или импортируйте файл дневника.';

  @override
  String deleteDivesConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count дайва?',
      many: 'Удалить $count дайвов?',
      few: 'Удалить $count дайва?',
      one: 'Удалить $count дайв?',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteDivesError(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось удалить $count дайва: $error',
      many: 'Не удалось удалить $count дайвов: $error',
      few: 'Не удалось удалить $count дайва: $error',
      one: 'Не удалось удалить $count дайв: $error',
    );
    return '$_temp0';
  }

  @override
  String couldNotDeleteWithError(String error) {
    return 'Не удалось удалить: $error';
  }

  @override
  String get addADiveManually => 'Добавить дайв вручную';

  @override
  String get importADiveLogFile => 'Импортировать файл дневника';

  @override
  String get importFormatsSubtitle => 'UDDF, CSV или экспорт из Diving Log 6';

  @override
  String get csvColumnFormatTitle => 'Формат столбцов CSV';

  @override
  String get csvColumnFormatBody =>
      'Первая строка должна быть заголовком с этими названиями столбцов (в любом порядке, обязательна только \"date\"):\n\ndate (ГГГГ-ММ-ДД)\ntime (ЧЧ:ММ)\ncountry\nsite\nmax_depth_m\navg_depth_m\nduration_min\nmin_temp_c\nnotes';

  @override
  String get gotIt => 'Понятно';

  @override
  String diveImportedSimple(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count дайва',
      many: 'Импортировано $count дайвов',
      few: 'Импортировано $count дайва',
      one: 'Импортирован $count дайв',
    );
    return '$_temp0';
  }

  @override
  String diveImportedWithSkipped(int count, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count новых дайва, $skipped уже в дневнике',
      many: 'Импортировано $count новых дайвов, $skipped уже в дневнике',
      few: 'Импортировано $count новых дайва, $skipped уже в дневнике',
      one: 'Импортирован $count новый дайв, $skipped уже в дневнике',
    );
    return '$_temp0';
  }

  @override
  String couldNotImport(String error) {
    return 'Не удалось импортировать: $error';
  }

  @override
  String get unknownError => 'неизвестная ошибка';

  @override
  String get updateUnloggedCountPromptBody =>
      'Если часть из этого уже учтена в вашем профиле, обновите его в разделе Редактировать профиль.';

  @override
  String get editProfileAction => 'Редактировать профиль';

  @override
  String get depthLabel => 'Глубина';

  @override
  String get temperatureLabel => 'Температура';

  @override
  String get dragToInspectHint => 'Проведите по графику';

  @override
  String get done => 'Готово';

  @override
  String get searchLanguages => 'Поиск языков';

  @override
  String get languageSettingsTitle => 'Язык';

  @override
  String get guest => 'Гость';

  @override
  String get certificationsSectionTitle => 'Сертификации';

  @override
  String get update => 'Изменить';

  @override
  String get specialtiesSectionTitle => 'Специализации';

  @override
  String get gearSectionTitle => 'Снаряжение';

  @override
  String get couldNotUploadPhoto => 'Не удалось загрузить фото';

  @override
  String get couldNotRemovePhoto => 'Не удалось удалить фото';

  @override
  String get changePhoto => 'Изменить фото';

  @override
  String get removePhoto => 'Удалить фото';

  @override
  String get diveOut => 'Выйти';

  @override
  String get deleteAccountTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountBody =>
      'Это необратимо анонимизирует ваш аккаунт и отменит все организованные вами трипы. Это необратимо.';

  @override
  String couldNotDeleteAccount(String error) {
    return 'Не удалось удалить аккаунт: $error';
  }

  @override
  String get deleteAccountRow => 'Удалить аккаунт';

  @override
  String get noExpensesYet => 'Пока нет расходов';

  @override
  String get logSharedCostBody =>
      'Запишите общий расход, чтобы все знали, сколько с кого причитается.';

  @override
  String get addExpenseCta => 'Добавить расход';

  @override
  String get addExpenseTitle => 'Добавить расход';

  @override
  String get editExpenseTitle => 'Изменить расход';

  @override
  String get allSettledUp => 'Все в расчёте';

  @override
  String get allSettledUpPeriod => 'Все в расчёте.';

  @override
  String youAreOwedAmount(String amount) {
    return 'Вам должны $amount';
  }

  @override
  String youOweAmount(String amount) {
    return 'Вы должны $amount';
  }

  @override
  String youOweName(String name) {
    return 'Вы должны $name';
  }

  @override
  String nameOwesYou(String name) {
    return '$name должен(на) вам';
  }

  @override
  String paidByAndDate(String name, String date) {
    return 'Оплатил(а) $name · $date';
  }

  @override
  String get balanceTitle => 'Баланс';

  @override
  String get markSettled => 'Отметить оплаченным';

  @override
  String couldNotSettle(String error) {
    return 'Не удалось отметить: $error';
  }

  @override
  String get titleFieldLabel => 'Название';

  @override
  String get amountLabel => 'Сумма';

  @override
  String get paidByLabel => 'Кто оплатил';

  @override
  String get splitEqual => 'Поровну';

  @override
  String get splitShares => 'По долям';

  @override
  String get splitExact => 'Точно';

  @override
  String get splitBetweenLabel => 'Разделить между';

  @override
  String get fullyAssigned => 'Вся сумма распределена';

  @override
  String remainingToAssign(String amount) {
    return 'Осталось распределить: $amount';
  }

  @override
  String get fillTitleAmountParticipant =>
      'Укажите название, сумму и хотя бы одного участника.';

  @override
  String get enterExactAmountForEveryone =>
      'Укажите точную сумму для всех выбранных участников.';

  @override
  String get exactAmountsMustAddUp =>
      'Точные суммы должны совпадать с общей суммой.';

  @override
  String get deleteExpenseTitle => 'Удалить этот расход?';

  @override
  String get deleteExpenseBody =>
      'Он будет удалён из баланса для всех. Это необратимо.';

  @override
  String get editTripTitle => 'Изменить трип';

  @override
  String uploadUpToNPhotos(int max) {
    return 'Загрузите до $max фото.';
  }

  @override
  String get titleIsRequired => 'Укажите название';

  @override
  String get locationIsRequired => 'Укажите место';

  @override
  String get dateIsRequired => 'Укажите дату';

  @override
  String get meetingTimeLabel => 'Время встречи';

  @override
  String get meetingTimeIsRequired => 'Укажите время встречи';

  @override
  String get endDateOptionalLabel =>
      'Дата окончания (необязательно, для многодневных трипов)';

  @override
  String get meetingPointOptionalLabel => 'Место встречи (необязательно)';

  @override
  String get descriptionOptionalLabel => 'Описание (необязательно)';

  @override
  String get requiredLevelLabel => 'Требуемый уровень';

  @override
  String get openToAll => 'Без ограничений';

  @override
  String get minDepthMLabel => 'Мин. глубина (м)';

  @override
  String get maxDepthMLabel => 'Макс. глубина (м)';

  @override
  String get minDivesLabel => 'Мин. дайвов';

  @override
  String get maxDivesLabel => 'Макс. дайвов';

  @override
  String onlyNPhotosAllowed(int max) {
    return 'Можно загрузить не более $max фото на трип';
  }

  @override
  String get selectADate => 'Выберите дату';

  @override
  String get selectATime => 'Выберите время';

  @override
  String get enterBookingCodeTitle => 'Введите код брони';

  @override
  String get bookingCodeDialogBody =>
      'Забронировали трип у дайв-центра на их сайте? Введите код, который вам дали, чтобы присоединиться к его Bubble.';

  @override
  String get bookingCodeLabel => 'Код брони';

  @override
  String get bookingCodeHint => 'например, 8XK2NPQ4';

  @override
  String get managePhotos => 'Фото';

  @override
  String get editButtonLabel => 'Изменить';

  @override
  String get peopleTabLabel => 'Участники';

  @override
  String get mediaTabLabel => 'Медиа';

  @override
  String get filesTabLabel => 'Файлы';

  @override
  String get linksTabLabel => 'Ссылки';

  @override
  String get meetingPointSectionLabel => 'МЕСТО ВСТРЕЧИ';

  @override
  String get aboutThisDive => 'Об этом дайве';

  @override
  String get levelSectionLabel => 'УРОВЕНЬ';

  @override
  String get depthSectionLabel => 'ГЛУБИНА';

  @override
  String get divesSectionLabel => 'ДАЙВЫ';

  @override
  String get durationSectionLabel => 'ПРОДОЛЖИТЕЛЬНОСТЬ';

  @override
  String depthExactMeters(int value) {
    return '$value м';
  }

  @override
  String depthRangeMeters(int min, int max) {
    return '$min–$max м';
  }

  @override
  String depthUpToMeters(int max) {
    return 'До $max м';
  }

  @override
  String depthMinPlusMeters(int min) {
    return 'От $min м';
  }

  @override
  String diveCountExactPlural(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дайва',
      many: '$n дайвов',
      few: '$n дайва',
      one: '$n дайв',
    );
    return '$_temp0';
  }

  @override
  String diveCountRangeDives(int min, int max) {
    return '$min–$max дайвов';
  }

  @override
  String diveCountUpToDives(int max) {
    return 'До $max дайвов';
  }

  @override
  String diveCountMinPlusDives(int min) {
    return 'От $min дайвов';
  }

  @override
  String durationDaysPlural(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return '$_temp0';
  }

  @override
  String get diveCenterLabel => 'Дайв-центр';

  @override
  String get bookNowLabel => 'Забронировать';

  @override
  String bookNowWithPrice(String price, String currency) {
    return 'Забронировать — $price $currency';
  }

  @override
  String get iHaveABookingCode => 'У меня есть код брони';

  @override
  String get privateTripAskOrganizer =>
      'Это приватный трип — попросите у организатора код или ссылку для приглашения.';

  @override
  String get iHaveAnInviteCode => 'У меня есть код приглашения';

  @override
  String get inviteCodeSectionLabel => 'КОД ПРИГЛАШЕНИЯ';

  @override
  String get shareInviteTooltip => 'Поделиться приглашением';

  @override
  String get shareInviteLink => 'Поделиться ссылкой';

  @override
  String get copyInviteLink => 'Скопировать ссылку';

  @override
  String get copyBookingCode => 'Скопировать код брони';

  @override
  String get unmute => 'Включить звук';

  @override
  String get mute => 'Отключить звук';

  @override
  String get tripCancelledSnackbar => 'Трип отменён';

  @override
  String get diveInToBubble => 'Перейти в Bubble';

  @override
  String participantsJoinedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Присоединилось $count человека',
      many: 'Присоединилось $count человек',
      few: 'Присоединилось $count человека',
      one: 'Присоединился $count человек',
    );
    return '$_temp0';
  }

  @override
  String participantsJoinedOfMaxPlural(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Присоединилось $count из $max',
      many: 'Присоединилось $count из $max',
      few: 'Присоединилось $count из $max',
      one: 'Присоединился $count из $max',
    );
    return '$_temp0';
  }

  @override
  String get agencyLabel => 'Агентство';

  @override
  String get websiteLabel => 'Сайт';

  @override
  String get phoneLabel => 'Телефон';

  @override
  String get emailLabel => 'Почта';

  @override
  String systemDefaultWithLanguage(String name) {
    return '$name (как в системе)';
  }

  @override
  String get chooseYourLanguageTitle => 'Выберите язык';

  @override
  String get chooseYourLanguageBody =>
      'Это всегда можно изменить позже в настройках профиля.';

  @override
  String get loadDivesAction => 'Загрузить';

  @override
  String get recordDiveAction => 'Записать';

  @override
  String get recentDivesTitle => 'Последние дайвы';

  @override
  String get seeAllAction => 'Все';

  @override
  String get allDivesTitle => 'Все дайвы';

  @override
  String diveWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дайва',
      many: 'дайвов',
      few: 'дайва',
      one: 'дайв',
    );
    return '$_temp0';
  }

  @override
  String countryWordPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'страны',
      many: 'стран',
      few: 'страны',
      one: 'страна',
    );
    return '$_temp0';
  }

  @override
  String get underWaterLabel => 'под водой';

  @override
  String get deepestLabel => 'макс. глубина';

  @override
  String hoursShort(int count) {
    return '$count ч';
  }

  @override
  String minutesShort(int count) {
    return '$count мин';
  }

  @override
  String get retry => 'Повторить';

  @override
  String diveNumberTitle(int number) {
    return 'Дайв № $number';
  }

  @override
  String metersShort(String value) {
    return '$value м';
  }

  @override
  String metersPerMinute(String value) {
    return '$value м/мин';
  }

  @override
  String get avgDepthShort => 'Средняя';

  @override
  String get diveTimeLabel => 'Время';

  @override
  String get gasLabel => 'Газ';

  @override
  String get gasAir => 'Воздух';

  @override
  String get decoLabel => 'Деко';

  @override
  String get decoNone => 'Нет';

  @override
  String get ndlDecoTab => 'NDL / Деко';

  @override
  String ndlReadout(int minutes) {
    return 'NDL $minutes мин';
  }

  @override
  String decoReadout(String depth) {
    return 'деко $depth';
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
