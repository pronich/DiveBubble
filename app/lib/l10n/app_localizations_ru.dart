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
      'Простой дайв-лог. Загружайте дайвы с компьютера и связывайте их с бадди.';

  @override
  String get diveIn => 'Войти';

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
      'Глубина, время и температура пришли с вашего компьютера, здесь их не изменить.';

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
  String get importFormatsSubtitle =>
      'Shearwater Cloud, Garmin (FIT), UDDF, CSV или экспорт Diving Log 6';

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
  String get dragToInspectHint => 'Ведите по графику';

  @override
  String get analyzeChartAction => 'Анализ';

  @override
  String get depthAxisLegend => 'Глубина, м';

  @override
  String get decoStopLegend => 'Деко-стоп';

  @override
  String get chartGridToggle => 'Сетка';

  @override
  String get chartZoomHint =>
      'Масштаб и сдвиг двумя пальцами, двойной тап сбрасывает';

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
    return 'Новый дайв № $number';
  }

  @override
  String get startTimeLabel => 'Начало';

  @override
  String get siteLabel => 'Место';

  @override
  String get recentSitesLabel => 'Недавние места';

  @override
  String get depthMetersLabel => 'Глубина, м';

  @override
  String get diveTimeMinutesLabel => 'Время, мин';

  @override
  String get minTempFieldLabel => 'Мин. темп., °C';

  @override
  String get gasOther => 'Другой';

  @override
  String get addPhotoAction => 'Фото';

  @override
  String get addBuddyAction => 'Бадди';

  @override
  String get buddiesTitle => 'Бадди';

  @override
  String get checkNumberError => 'Проверьте число';

  @override
  String get waitingToUpload => 'Сохранено на телефоне, ждёт отправки';

  @override
  String diveNotUploaded(String reason) {
    return 'Не отправлено: $reason';
  }

  @override
  String get offlineNotice =>
      'Нет интернета. Новые дайвы сохраняются на телефоне.';

  @override
  String get chooseFromLibrary => 'Выбрать из галереи';

  @override
  String get takeAPhoto => 'Сделать фото';

  @override
  String get recentBuddiesLabel => 'Недавние дайвы';

  @override
  String get frequentBuddiesLabel => 'Чаще всего';

  @override
  String get otherBuddiesLabel => 'Все остальные';

  @override
  String get searchOrAddBuddyHint => 'Найти или добавить имя';

  @override
  String addBuddyNamed(String name) {
    return 'Добавить «$name»';
  }

  @override
  String diveCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дайва',
      many: '$count дайвов',
      few: '$count дайва',
      one: '$count дайв',
    );
    return '$_temp0';
  }

  @override
  String get loadDivesTitle => 'Загрузить дайвы';

  @override
  String get searchingComputerTitle => 'Ищем ваш компьютер';

  @override
  String get searchingComputerBody =>
      'Включите Bluetooth на Shearwater и держите его рядом с телефоном';

  @override
  String get foundNearbyLabel => 'Рядом';

  @override
  String get tapToLoad => 'Нажмите, чтобы загрузить дайвы';

  @override
  String lastLoadedOn(String date) {
    return 'Последняя загрузка $date';
  }

  @override
  String get anotherComputerTitle => 'Другой компьютер';

  @override
  String get importFileAction => 'Импортировать файл';

  @override
  String get computerNotFoundAction => 'Не находит мой Shearwater';

  @override
  String get whatToCheck => 'Что проверить';

  @override
  String get cantSeeComputerTitle => 'Shearwater не виден';

  @override
  String get couldNotConnectComputerTitle => 'Не удалось подключиться';

  @override
  String get computerConnectionLostTitle => 'Связь прервалась';

  @override
  String get bluetoothOffTitle => 'На телефоне выключен Bluetooth';

  @override
  String get bluetoothNotAllowedTitle => 'Нет доступа к Bluetooth';

  @override
  String get bluetoothNotSupportedTitle =>
      'У этого телефона нет Bluetooth для дайв-компьютеров';

  @override
  String get oneOfThreeHelps => 'Обычно помогает одно из трёх';

  @override
  String get tipTurnOnTitle => 'Включите Bluetooth в меню компьютера';

  @override
  String get tipTurnOnBody => 'Через какое-то время он выключается сам';

  @override
  String get tipCloseAppsTitle => 'Закройте другие дайв-приложения';

  @override
  String get tipCloseAppsBody =>
      'Компьютер работает только с одним приложением сразу';

  @override
  String get tipAllowTitle => 'Проверьте Bluetooth на телефоне';

  @override
  String get tipAllowBody =>
      'Он должен быть включён и разрешён для DiveBubble в настройках телефона';

  @override
  String get openSettingsAction => 'Открыть настройки';

  @override
  String get stillStuckTitle => 'Не получилось?';

  @override
  String get fromComputersAppBody => 'Из приложения вашего компьютера';

  @override
  String get recordByHandAction => 'Записать вручную';

  @override
  String get computerDataLaterBody => 'Данные компьютера можно добавить потом';

  @override
  String get searchAgainAction => 'Искать снова';

  @override
  String connectingTo(String name) {
    return 'Подключаемся к $name';
  }

  @override
  String get readingDivesTitle => 'Читаем дайвы';

  @override
  String divesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прочитано $count дайва',
      many: 'Прочитано $count дайвов',
      few: 'Прочитано $count дайва',
      one: 'Прочитан $count дайв',
    );
    return '$_temp0';
  }

  @override
  String get keepComputerNear =>
      'Держите компьютер рядом с телефоном. Примерно 10 секунд на дайв.';

  @override
  String get firstLoadHint =>
      'Сначала идут новые дайвы, остановить можно в любой момент.';

  @override
  String get stopReadingAction => 'Остановить';

  @override
  String newDivesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых дайва',
      many: '$count новых дайвов',
      few: '$count новых дайва',
      one: '$count новый дайв',
      zero: 'Новых дайвов нет',
    );
    return '$_temp0';
  }

  @override
  String divesToCompleteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дайва дополнить',
      many: '$count дайвов дополнить',
      few: '$count дайва дополнить',
      one: '$count дайв дополнить',
    );
    return '$_temp0';
  }

  @override
  String get restAlreadyInLog => 'Остальные уже в логе, их пропускаем';

  @override
  String get allDivesInLog => 'Всё с этого компьютера уже в вашем логе';

  @override
  String get readingStoppedNotice =>
      'Вы остановили чтение раньше. Вот что успели прочитать.';

  @override
  String get connectionLostNotice =>
      'Связь прервалась. Вот что успели прочитать, загрузите ещё раз, чтобы получить остальное.';

  @override
  String get inLogWithoutChart => 'Есть в логе, но без графика';

  @override
  String completesYourDive(int number) {
    return 'Дополнит ваш дайв № $number';
  }

  @override
  String get completeDiveNote =>
      'Добавим график и данные компьютера. Место, фото, бадди и заметки останутся вашими.';

  @override
  String saveCount(int count) {
    return 'Сохранить: $count';
  }

  @override
  String get checkAllDivesAction => 'Проверить все дайвы на компьютере';

  @override
  String get divesSavedTitle => 'Дайвы сохранены';

  @override
  String get whereDidYouDive => 'Где вы ныряли? Можно заполнить и потом.';

  @override
  String get siteNameHint => 'Название';

  @override
  String get qrPageTitle => 'Нырнули вместе';

  @override
  String get qrShowTab => 'Показать QR';

  @override
  String get qrScanTab => 'Сканировать';

  @override
  String get qrOtherDive => 'Другой';

  @override
  String get qrHint => 'Один код на всю группу.\nРаботает и без интернета.';

  @override
  String get qrAlreadyInDive => 'Уже в этом дайве';

  @override
  String get sendLinkAction => 'Отправить ссылку';

  @override
  String get qrNoDivesYet =>
      'Сначала запишите дайв, потом покажите его QR бадди.';

  @override
  String get qrScanPrompt => 'Наведите камеру на QR бадди';

  @override
  String get qrScanSubtitle => 'Подойдёт QR дайва или профиля';

  @override
  String get qrNotOurs => 'Это QR не из DiveBubble';

  @override
  String get qrCameraUnavailable =>
      'Разрешите доступ к камере в Настройках, чтобы сканировать QR.';

  @override
  String get chooseDiveTitle => 'Выберите дайв';

  @override
  String get diveFromBuddyTitle => 'Дайв от бадди';

  @override
  String sharesDiveWithYou(String name) {
    return '$name делится с вами дайвом';
  }

  @override
  String get looksLikeSameDive => 'Похоже, это один и тот же дайв';

  @override
  String willBecomeDiveNumber(int number) {
    return 'Станет вашим дайвом № $number';
  }

  @override
  String get sharedDiveEditHint =>
      'Глубину и время можно поправить потом: у каждого дайвера свои.';

  @override
  String get sharedDivePrivacy =>
      'Участники дайва увидят ваш профиль и этот дайв: место, дату, глубину, время, график и фото. Заметки видите только вы.';

  @override
  String linkDivesBody(String name) {
    return 'Ваши данные не изменятся. $name получит запрос в бадди, и после подтверждения вы появитесь в бадди друг у друга.';
  }

  @override
  String get compareYours => 'У вас';

  @override
  String compareTheirs(String name) {
    return '$name';
  }

  @override
  String get compareStart => 'Начало';

  @override
  String get compareDepth => 'Глубина';

  @override
  String get compareTime => 'Время';

  @override
  String get linkDivesAction => 'Связать дайвы';

  @override
  String get differentDiveAction => 'Это другой дайв';

  @override
  String get addToMyLogAction => 'Добавить в мой лог';

  @override
  String get declineAction => 'Отклонить';

  @override
  String get ownDiveScanned => 'Это ваш собственный дайв.';

  @override
  String get ownProfileScanned => 'Это ваш собственный код.';

  @override
  String get diveAlreadyInLog => 'Этот дайв уже связан в вашем логе.';

  @override
  String couldNotOpenDive(String error) {
    return 'Не удалось открыть дайв: $error';
  }

  @override
  String get diveAddedFromBuddy => 'Дайв добавлен в лог';

  @override
  String get divesLinked => 'Дайвы связаны';

  @override
  String buddyTaggedYou(String name) {
    return 'Вас отметили в дайве: $name';
  }

  @override
  String get viewAction => 'Посмотреть';

  @override
  String buddyRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса в бадди',
      many: '$count запросов в бадди',
      few: '$count запроса в бадди',
      one: '$count запрос в бадди',
    );
    return '$_temp0';
  }

  @override
  String get buddiesPageTitle => 'Бадди';

  @override
  String get addToListAction => 'Добавить';

  @override
  String wantsToBeBuddy(String name) {
    return '$name хочет добавить вас в бадди';
  }

  @override
  String buddyRequestSentOn(String date) {
    return 'Запрос от $date';
  }

  @override
  String get acceptBuddyAction => 'Добавить';

  @override
  String get divedTogetherSection => 'Ныряли вместе';

  @override
  String get notDivedYetSection => 'Ещё не ныряли вместе';

  @override
  String get namedBuddiesSection => 'Вписаны по имени';

  @override
  String divesTogether(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дайва вместе',
      many: '$count дайвов вместе',
      few: '$count дайва вместе',
      one: '$count дайв вместе',
    );
    return '$_temp0';
  }

  @override
  String get inviteAction => 'Пригласить';

  @override
  String inviteMessage(String link) {
    return 'Давай вести логи в DiveBubble и связывать наши дайвы. Добавь меня в бадди: $link';
  }

  @override
  String get noBuddiesYet => 'Бадди пока нет';

  @override
  String get noBuddiesBody =>
      'После дайва покажите его QR бадди или отправьте свой код бадди.';

  @override
  String get diverProfileTitle => 'Профиль дайвера';

  @override
  String get notDivedTogetherYet => 'Вы ещё не ныряли вместе';

  @override
  String get addBuddyStep1Title => 'Вы отправляете запрос';

  @override
  String addBuddyStep1Body(String name) {
    return '$name получит уведомление';
  }

  @override
  String addBuddyStep2Title(String name) {
    return '$name подтверждает';
  }

  @override
  String get addBuddyStep2Body => 'Тогда вы видите профили друг друга';

  @override
  String get addBuddyStep3Title => 'Ныряйте и отмечайте друг друга';

  @override
  String get addBuddyStep3Body => 'Выбор из списка, без QR';

  @override
  String get logStaysClosed =>
      'Ваш лог закрыт, пока каждый из вас сам его не откроет.';

  @override
  String get addToBuddiesAction => 'Добавить в бадди';

  @override
  String get buddyRequestSent => 'Запрос отправлен';

  @override
  String buddyAdded(String name) {
    return '$name теперь в ваших бадди';
  }

  @override
  String get buddyCodeHint =>
      'По этому QR вас добавят в бадди.\nКаждый запрос вы подтверждаете сами.';

  @override
  String get scanBuddyQrAction => 'Сканировать QR бадди';

  @override
  String buddyCodeShareText(String link) {
    return 'Добавь меня в бадди в DiveBubble: $link';
  }

  @override
  String diveShareText(String link) {
    return 'Наш дайв в DiveBubble: $link';
  }

  @override
  String get removeBuddyAction => 'Удалить из бадди';

  @override
  String removeBuddyConfirm(String name) {
    return 'Удалить $name из бадди? Связанные дайвы останутся связанными.';
  }

  @override
  String get leaveDiveAction => 'Выйти из дайва';

  @override
  String get leaveDiveConfirm =>
      'Дайв останется в вашем логе, но больше не будет связан с записями бадди.';

  @override
  String get yourBuddiesLabel => 'Ваши бадди';

  @override
  String get getsDiveSuggested => 'Получит предложение дайва';

  @override
  String get qrAction => 'QR';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
      zero: 'Пока никого',
    );
    return '$_temp0';
  }

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса',
      many: '$count запросов',
      few: '$count запроса',
      one: '$count запрос',
    );
    return '$_temp0';
  }

  @override
  String buddyHoursTogether(String dives, String hours) {
    return '$dives · $hours ч';
  }

  @override
  String showAllCount(int count) {
    return 'Показать все $count';
  }

  @override
  String get suggestedLabel => 'Предложено';

  @override
  String get showProfileAction => 'Показать профиль';

  @override
  String get addLevelRow => 'Добавить уровень';

  @override
  String gearItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count предмета',
      many: '$count предметов',
      few: '$count предмета',
      one: '$count предмет',
      zero: 'Пока ничего',
    );
    return '$_temp0';
  }

  @override
  String get privacyTitle => 'Кто что видит';

  @override
  String get privacyRowSubtitle => 'Профиль, лог и имя в ссылках';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsRowSubtitle => 'Язык, уведомления, аккаунт';

  @override
  String get privacyProfileSection => 'Мой профиль по ссылке';

  @override
  String get privacyBuddiesOption => 'Бадди';

  @override
  String get privacyProfileBuddiesHint =>
      'На странице только ваше имя, профиль видят бадди в приложении';

  @override
  String get privacyAnyoneWithLink => 'Все, у кого есть ссылка';

  @override
  String get privacyAnyoneWithLinkHint =>
      'Профиль и статистика дайвов на странице. Удобно показать дайв-центру';

  @override
  String get privacyLogSection => 'Мой лог';

  @override
  String get privacyOnlyMe => 'Только я';

  @override
  String get privacyOnlyMeHint => 'Бадди видят только общие дайвы';

  @override
  String get privacyLogBuddiesHint => 'Все мои дайвы, без заметок';

  @override
  String get linkNameLabel => 'Имя в ссылках';

  @override
  String get linkNameHint =>
      'Его видят в браузере те, кому вы дали ссылку или QR. Можно вписать ник.';

  @override
  String get couldNotSave =>
      'Не удалось сохранить. Проверьте связь и попробуйте ещё раз.';

  @override
  String get openInBrowserTitle => 'Открывать в браузере';

  @override
  String get openInBrowserSubtitle => 'Чтобы показать профиль дайв-центру';

  @override
  String get browserShowsTitle => 'Что видно в браузере';

  @override
  String get browserShowsProfile =>
      'Имя из ссылок, город, языки, уровень, сертификаты, число дайвов, макс. глубина и дата последнего дайва. Лог и номера сертификатов скрыты.';

  @override
  String get browserShowsName =>
      'Только имя из ссылок и приглашение установить приложение.';

  @override
  String get seeHowItLooks => 'Посмотреть, как это выглядит';

  @override
  String buddyLogSection(String name) {
    return 'Лог: $name';
  }

  @override
  String get shareDiveTitle => 'Поделиться дайвом';

  @override
  String get shareCardPhoto => 'Фото';

  @override
  String get shareCardChart => 'График';

  @override
  String get buddyNamesOnCard => 'Имена бадди на карточке';

  @override
  String get hiddenByDefault => 'По умолчанию скрыты';

  @override
  String get shareImageAction => 'Поделиться картинкой';

  @override
  String get divedTogetherShowQr => 'Ныряли вместе? Показать QR';

  @override
  String get cardDepthLabel => 'глубина';

  @override
  String get cardTimeLabel => 'время';

  @override
  String get cardWaterLabel => 'вода';

  @override
  String cardTogether(String names) {
    return 'Вместе: $names';
  }

  @override
  String get garminImportTitle => 'Дайвы с часов Garmin';

  @override
  String get garminImportBody =>
      'Откройте дайв на connect.garmin.com в браузере, нажмите на шестерёнку и выберите «Экспорт оригинала». Потом импортируйте скачанный файл здесь или отправьте его в DiveBubble через «Поделиться» на телефоне.';

  @override
  String get openSourceLicenses => 'Лицензии открытого ПО';

  @override
  String get storedOnThisPhoneNotice => 'Хранится только на этом телефоне';

  @override
  String get signInToKeepReason =>
      'Это бесплатно. Дайвы с этого телефона перейдут в ваш аккаунт.';

  @override
  String get signInToLinkReason =>
      'Чтобы связывать дайвы с бадди, нужен аккаунт. Это бесплатно, дайвы с телефона перейдут в него.';

  @override
  String get signInToImportReason =>
      'Чтобы импортировать файл, нужен аккаунт. Это бесплатно, дайвы с телефона перейдут в него.';

  @override
  String get savedOnThisPhoneTitle => 'Сохранено на этом телефоне';

  @override
  String get savedOnThisPhoneBody =>
      'Без аккаунта дайвы хранятся только здесь: на новый телефон они не перейдут и пропадут, если удалить приложение. Войдите, чтобы сохранить их в аккаунте, это бесплатно.';

  @override
  String get continueWithoutAccount => 'Продолжить без аккаунта';

  @override
  String get anotherComputerBody =>
      'По Bluetooth пока только Shearwater. Расскажите, какой у вас, чтобы мы знали, что добавить дальше';

  @override
  String get tellComputerTitle => 'Какой у вас компьютер?';

  @override
  String get tellComputerHint => 'Например, Suunto D5';

  @override
  String get tellComputerThanks =>
      'Спасибо! Это поможет выбрать, какие компьютеры добавить дальше.';

  @override
  String get sendAction => 'Отправить';

  @override
  String guestDivesOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дайва только на этом телефоне',
      many: '$count дайвов только на этом телефоне',
      few: '$count дайва только на этом телефоне',
      one: '$count дайв только на этом телефоне',
    );
    return '$_temp0';
  }

  @override
  String get guestLogOnPhone => 'Ваш лог хранится на этом телефоне';

  @override
  String get guestAccountBody =>
      'Бесплатный аккаунт сохранит их при смене телефона, а ещё позволит связывать дайвы с бадди, показывать QR и делиться профилем.';

  @override
  String get importNeedsConnection =>
      'Нет соединения. Файлы читаются на нашем сервере, поэтому для импорта нужен интернет. Попробуйте, когда будете онлайн.';

  @override
  String sitesInCountryLabel(String country) {
    return 'Места: $country';
  }

  @override
  String get chooseDivesToLoadTitle => 'Какие дайвы загрузить?';

  @override
  String get chooseDivesToLoadBody =>
      'Новые дайвы с прошлой загрузки уже отмечены. Дайвы, которые есть в логбуке, помечены.';

  @override
  String get inLogLabel => 'В логбуке';

  @override
  String get updateChartLabel => 'Обновить график';

  @override
  String get pickAllAction => 'Выбрать все';

  @override
  String get pickNoneAction => 'Снять все';

  @override
  String loadPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Загрузить $count дайва',
      many: 'Загрузить $count дайвов',
      few: 'Загрузить $count дайва',
      one: 'Загрузить $count дайв',
      zero: 'Выберите дайвы',
    );
    return '$_temp0';
  }

  @override
  String get otherNitroxAction => 'Другой нитрокс…';

  @override
  String get trimixAction => 'Тримикс…';

  @override
  String get nitroxTitle => 'Нитрокс';

  @override
  String get trimixTitle => 'Тримикс';

  @override
  String get oxygenLabel => 'Кислород';

  @override
  String get heliumLabel => 'Гелий';

  @override
  String get nitroxRule => 'От 21 до 100%';

  @override
  String get trimixRule => 'Кислород от 5%, гелий от 1%, вместе не больше 100%';

  @override
  String chartsAddedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'К $count дайвам в логбуке добавлены графики',
      many: 'К $count дайвам в логбуке добавлены графики',
      few: 'К $count дайвам в логбуке добавлены графики',
      one: 'К $count дайву в логбуке добавлен график',
    );
    return '$_temp0';
  }

  @override
  String blockBuddyBody(String name) {
    return '$name пропадёт из ваших бадди и не сможет присылать запросы и предлагать дайвы. Отменить можно в разделе «Заблокированные».';
  }

  @override
  String specialtiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count специализации',
      many: '$count специализаций',
      few: '$count специализации',
      one: '$count специализация',
    );
    return '$_temp0';
  }

  @override
  String get whatsNewTitle => 'Что нового';

  @override
  String get whatsNewBody =>
      'Новый график дайва, на нём больше данных с компьютера. Чтобы он появился у загруженных раньше дайвов:';

  @override
  String get whatsNewLoadAgain => 'Загрузите дайвы с компьютера';

  @override
  String get whatsNewImportAgain => 'Импортируйте файл ещё раз';

  @override
  String get whatsNewNoDuplicates =>
      'Дайвы не продублируются, у них обновятся данные.';

  @override
  String diveImportUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обновлено $count дайва',
      many: 'Обновлено $count дайвов',
      few: 'Обновлено $count дайва',
      one: 'Обновлён $count дайв',
    );
    return '$_temp0';
  }

  @override
  String get hideKeyboard => 'Скрыть клавиатуру';
}
