// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get account => 'Счёт';

  @override
  String get accounts => 'Счета';

  @override
  String get ackBackedUp =>
      'Вы уверены, что вы сохранили резервную копию вашей seed-фразы?';

  @override
  String get add => 'Добавить';

  @override
  String get addAccount => 'Добавить аккаунт';

  @override
  String get addContact => 'Добавить контакт';

  @override
  String get addNode => 'Добавить ноду';

  @override
  String get addNodeFailed => 'Не удалось добавить ноду Hoosat';

  @override
  String addNodeFailedMessage(String error) {
    return 'Не удалось: $error';
  }

  @override
  String get addNodeSuccess => 'Нода добавлена успешно';

  @override
  String get addingNodeMessage =>
      'Дождитесь, пожалуйста, установления связи с нодой';

  @override
  String get addingNodeTitle => 'Добавление ноды';

  @override
  String get address => 'Адрес';

  @override
  String get addressCopied => 'Адрес скопирован';

  @override
  String get addressCopiedFailed => 'Не удалось скопировать адрес';

  @override
  String get addressHint => 'Введите адрес';

  @override
  String get addressMising => 'Пожалуйста, введите адрес';

  @override
  String get addressShare => 'Поделиться адресом';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'Дополнительно';

  @override
  String get amount => 'Количество';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Количество $amount $coin';
  }

  @override
  String get amountMissing => 'Пожалуйста, введите сумму';

  @override
  String get amountZero => 'Сумма не может быть нулевой';

  @override
  String get areYouSure => 'Вы уверены?';

  @override
  String get authBiometricMessage =>
      'Аутентифицируйтесь, чтобы добавить кошелек';

  @override
  String get authMethod => 'Метод аутентификации';

  @override
  String get authPinMessage => 'Введите PIN-код, чтобы добавить кошелек';

  @override
  String get autoLockHeader => 'Блокировать автоматически';

  @override
  String get available => 'Доступно';

  @override
  String get back => 'Назад';

  @override
  String get backupConfirmButton => 'Я сделал резервную копию';

  @override
  String get backupSecretPhrase => 'Сделать резервную копию seed-фразы';

  @override
  String get missingSecretPhrase => 'Секретная фраза отсутствует';

  @override
  String get biometricsMethod => 'Биометрия';

  @override
  String get blockExplorer => 'Обозреватель блоков';

  @override
  String get cancel => 'Отмена';

  @override
  String get change => 'Сдача';

  @override
  String get changeAddress => 'Адрес сдачи';

  @override
  String get changeAddressCopied => 'Адрес сдачи скопирован';

  @override
  String get changeIndex => 'Индекс сдачи';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Адрес сдачи $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Проверьте, пожалуйста, права на использование камеры';

  @override
  String get clipboardEmpty => 'Буфер обмена пуст';

  @override
  String get close => 'Закрыть';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get confirmPasswordHint => 'Подтвердите пароль';

  @override
  String confirmations(String confirmations) {
    return '$confirmations подтверждений';
  }

  @override
  String get confirmed => 'подтверждено';

  @override
  String get confirmedMaturing => 'подтверждено · созревает';

  @override
  String get confirming => 'подтверждается';

  @override
  String contactAdded(String contactName) {
    return '$contactName добавлен в контакты';
  }

  @override
  String contactAddressCopied(String address) {
    return 'Адрес $address скопирован';
  }

  @override
  String get contactExists => 'Контакт уже существует';

  @override
  String get contactHeader => 'Контакт';

  @override
  String get contactInvalid => 'Недопустимое имя контакта';

  @override
  String get contactNameHint => 'Введите имя @';

  @override
  String get contactNameMissing => 'Выберите имя для контакта';

  @override
  String contactRemoved(String contactName) {
    return '$contactName удален из контактов!';
  }

  @override
  String get contactsHeader => 'Контакты';

  @override
  String get contactsImportErr => 'Не удалось импортировать контакты';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Успешно импортировано контактов: $noContacts';
  }

  @override
  String get copied => 'Скопировано';

  @override
  String get copy => 'Копировать';

  @override
  String get copyAddress => 'Копировать адрес';

  @override
  String get copyErrorButton => 'Ошибка копирования';

  @override
  String get createAPasswordHeader => 'Создать пароль.';

  @override
  String get createPasswordFirstParagraph =>
      'Вы можете создать пароль для дополнительной безопасности кошелька.';

  @override
  String get createPasswordHint => 'Создать пароль';

  @override
  String get createPasswordSecondParagraph =>
      'Пароль не является обязательным, ваш кошелек будет защищен PIN-кодом или биометрической информацией и без пароля.';

  @override
  String get createPasswordSheetHeader => 'Создать';

  @override
  String get currency => 'Валюта';

  @override
  String get currencyPoweredBy => 'С поддержкой CoinGecko';

  @override
  String get defaultAccountName => 'Адрес 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Адрес получения $addressIndex';
  }

  @override
  String get defaultWalletName => 'Мой кошелек';

  @override
  String get disablePasswordSheetHeader => 'Отключить';

  @override
  String get disablePasswordSuccess => 'Пароль был отключен';

  @override
  String get disableWalletPassword => 'Отключить пароль';

  @override
  String get doContinue => 'Продолжить';

  @override
  String get donate => 'Пожертвовать';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'Не показывать снова';

  @override
  String get emptyCardIntroUtxos =>
      'Это вкладка с выходом неизрасходованных транзакций - UTXO. Здесь будут отображаться все UTXO вашего кошелька.';

  @override
  String get emptyResult => 'Пустой результат';

  @override
  String get emptyWalletName => 'Имя кошелька не может быть пустым';

  @override
  String get encryptionFailedError => 'Не удалось установить пароль к кошельку';

  @override
  String get enterAddress => 'Введите адрес';

  @override
  String get enterAmount => 'Введите сумму';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Введите примечание';

  @override
  String get enterPasswordHint => 'Введите свой пароль';

  @override
  String get errorMessageCopied =>
      'Сообщение об ошибке скопировано в буфер обмена';

  @override
  String get exampleCardIntro =>
      'Это - вкладка с транзакциями. При получении или отправке транзакции она будет отображаться здесь.';

  @override
  String get export => 'Экспорт';

  @override
  String get fee => 'Комиссия';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Комиссия $amount $coin';
  }

  @override
  String get feeTitle => 'КОМИССИЯ';

  @override
  String get fetchingTransactions => 'Получение списка транзакций';

  @override
  String get fingerprintSeedBackup =>
      'Аутентификация для резервного копирования seed-фразы.';

  @override
  String get goBackButton => 'Назад';

  @override
  String get gotItButton => 'Готово!';

  @override
  String get import => 'Импорт';

  @override
  String get importSecretPhrase => 'Импортировать секретную фразу';

  @override
  String get importSecretPhraseHint =>
      'Пожалуйста, введите вашу секретную фразу из 24 слов ниже. Каждое слово должно быть разделено пробелом.';

  @override
  String get importSecretPhraseHintCombo =>
      'Пожалуйста, введите свою секретную фразу из 12 или 24 слов ниже.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Пожалуйста, введите свою секретную фразу из 12 слов ниже.';

  @override
  String get importWallet => 'Импортировать';

  @override
  String get importWalletDescription => 'Пожалуйста, выберите вариант ниже.';

  @override
  String get instantly => 'Мгновенно';

  @override
  String get insufficientBalance => 'Недостаточный баланс';

  @override
  String get insufficientBalanceDetails =>
      'У вас не хватает HTN для этой транзакции';

  @override
  String get invalidAddress => 'Введен неверный адрес';

  @override
  String get invalidAmount => 'Недопустимое количество';

  @override
  String get invalidChecksumMessage =>
      'Удостоверьтесь, пожалуйста, что секретная фраза\nвведена корректно!';

  @override
  String get invalidKpubMessage =>
      'Проверьте, пожалуйста, правильность ввода расширенного публичного ключа!';

  @override
  String get invalidDestinationAddress => 'Неверный адрес назначения';

  @override
  String get invalidPassword => 'Неправильный пароль';

  @override
  String get hoosatDevFund => 'Фонд разработки Каспы';

  @override
  String get hoosatMobile => 'Кошелёк Hoosat Mobile';

  @override
  String get language => 'Язык';

  @override
  String get loadingTransactions => 'Загрузка переводов...';

  @override
  String get lockAppSetting => 'Аутентификация при запуске';

  @override
  String get locked => 'Заблокировано';

  @override
  String get loggingOutMessage => 'Выход из аккаунта...';

  @override
  String get logout => 'Выход';

  @override
  String get logoutDialogContent => 'Вы уверены, что хотите выйти из кошелька?';

  @override
  String get logoutOrSwitchWallet => 'Выйти / Сменить кошелёк';

  @override
  String get manage => 'Управление';

  @override
  String get manualEntry => 'Ручной ввод';

  @override
  String get networkHeader => 'Сеть';

  @override
  String get newAddress => 'Новый адрес';

  @override
  String get newWallet => 'Новый кошелёк';

  @override
  String get nextButton => 'Далее';

  @override
  String get no => 'Нет';

  @override
  String get noContactsExport => 'Нет контактов для экспорта';

  @override
  String get noContactsImport => 'Нет контактов для импорта';

  @override
  String get noQrCodeFound => 'QR-код не обнаружен';

  @override
  String get noSkipButton => 'Нет, пропустить';

  @override
  String get noUppercase => 'Нет';

  @override
  String get nodeAddress => 'Нода Hoosat';

  @override
  String get nodeDeleteMessage => 'Вы уверены, что хотите удалить?';

  @override
  String get nodeDeleteTitle => 'Удалить конфигурацию ноды Hoosat?';

  @override
  String get nodeNameEmpty => 'Имя ноды не может быть пустым';

  @override
  String get nodeNameHint => 'Введите имя ноды';

  @override
  String get nodeUrlHint => 'Введите URL-адрес ноды';

  @override
  String get nodeUrlInvalid => 'Неверный URL-адрес ноды';

  @override
  String get nodesSheetTitle => 'Ноды Hoosat';

  @override
  String get off => 'Выкл.';

  @override
  String get on => 'Вкл.';

  @override
  String get paperWallet => 'Бумажный кошелёк';

  @override
  String get passwordBlank => 'Пароль не может быть пустым';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Вам больше не понадобится пароль, чтобы открыть этот кошелек.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Этот пароль будет нужен, чтобы открыть даный кошелёк.';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get pasteMnemonicError =>
      'Содержимое буфера обмена не является корректной seed-фразой';

  @override
  String get pending => 'в ожидании';

  @override
  String get pinConfirmError => 'PIN-коды не совпадают';

  @override
  String get pinConfirmTitle => 'Подтвердите PIN-код';

  @override
  String get pinCreateTitle => 'Создайте 6-значный PIN-код';

  @override
  String get pinEnterTitle => 'Введите PIN-код';

  @override
  String get pinInvalid => 'Введён неверный PIN-код';

  @override
  String get pinMethod => 'PIN-код';

  @override
  String get pinSeedBackup =>
      'Введите PIN-код, чтобы выполнить резервное копирование seed-фразы';

  @override
  String get preferences => 'Предпочтения';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get qrInvalidAddress => 'QR-код не содержит корректного адреса';

  @override
  String get qrInvalidSeed =>
      'QR-код не содержит корректной seed-фразы или приватного ключа';

  @override
  String get qrMnemonicError => 'QR-код не содержит корректной seed-фразы';

  @override
  String get receive => 'Получить';

  @override
  String get receiveAddress => 'Адрес получения';

  @override
  String get receiveAddressCopied => 'Адрес получения скопирован';

  @override
  String get receiveIndex => 'Индекс адреса получения';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Адрес получения $addressIndex';
  }

  @override
  String get received => 'Получено';

  @override
  String get removeContact => 'Удалить контакт';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Вы уверены, что хотите удалить $contactName?';
  }

  @override
  String get removeWalletAction => 'Удалить кошелек';

  @override
  String get removeWalletBiometricsMessage =>
      'Аутентифицируйтесь, чтобы удалить кошелек';

  @override
  String get removeWalletDetail =>
      'Удаление кошелька удалит с этого устройства seed-фразу кошелька и все относящиеся к нему данные. Если вы не создали и сохранили резервную копию seed-фразы в надежном месте - вы больше никогда не сможете получить доступ к своим средствам.';

  @override
  String get removeWalletPinMessage => 'Введите PIN-код, чтобы удалить кошелек';

  @override
  String get removeWalletReassurance =>
      'Если вы сохранили seed-фразу в безопасном месте - вам не о чем беспокоиться.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Требовать пароль для открытия кошелька?';

  @override
  String get restartSetupButton => 'Перезапустить установку';

  @override
  String get scanQrCode => 'Сканировать QR-код';

  @override
  String get scanQrCodeError => 'Не удалось распознать содержимое QR-кода';

  @override
  String get scanFromImage => 'Сканировать из изображения';

  @override
  String get toggleFlash => 'Включить/выключить фонарик';

  @override
  String get riskDisclosureHeader => 'Прежде чем начать';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet — некастодиальный кошелёк. Ваша секретная фраза и закрытые ключи создаются и хранятся только на этом устройстве — мы никогда их не видим, не храним ни на каких серверах и не можем восстановить их для вас.';

  @override
  String get riskDisclosureWarning =>
      'Если вы потеряете секретную фразу, сброса пароля не существует, и никакая служба поддержки не сможет вернуть ваши средства. Вы несёте полную ответственность за её сохранность.';

  @override
  String get riskDisclosureAccept => 'Я понимаю, продолжить';

  @override
  String get secretInfo =>
      'На следующем экране вы увидите свою seed-фразу. Она - ключ для управления вашими средствами. Крайне важно, чтобы вы создали ее резервную копию и никогда никому ee не передавали.';

  @override
  String get secretInfoHeader => 'Безопасность прежде всего!';

  @override
  String get secretPhrase => 'Секретная фраза';

  @override
  String get verifyBackupTitle => 'Проверьте резервную копию';

  @override
  String get verifyBackupInstruction =>
      'Выберите правильное слово для каждой позиции, чтобы подтвердить, что вы сохранили секретную фразу.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Какое слово №$index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Не совсем верно. Проверьте резервную копию и попробуйте снова.';

  @override
  String get secretPhrase12Words => '12 слов';

  @override
  String get secretPhrase24Words => '24 слова';

  @override
  String get secretWarning =>
      'Если вы потеряете свое устройство или удалите приложение, вам понадобится ваша секретная seed фраза - чтобы вернуть свои средства!';

  @override
  String get securityHeader => 'Безопасность';

  @override
  String get securitySettingsBiometrics =>
      'Подтвердите личность для доступа к настройкам безопасности';

  @override
  String get securitySettingsPin =>
      'Введите PIN-код для доступа к настройкам безопасности';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Подписать сообщение';

  @override
  String get signMessageCopySignature => 'Копировать подпись';

  @override
  String get signMessageDescription =>
      'Подпишите сообщение одним из адресов вашего кошелька';

  @override
  String get signMessageHint => 'Введите сообщение для подписи';

  @override
  String get signMessageSignatureCopied => 'Подпись скопирована';

  @override
  String get signMessageSigned => 'Сообщение подписано';

  @override
  String get signMessageTooLong => 'Сообщение слишком длинное';

  @override
  String get seedInvalid => 'Некорректная seed-фраза';

  @override
  String get nodeUnreachable =>
      'Не удаётся связаться с вашим узлом. Балансы могут быть устаревшими.';

  @override
  String get nodeUnreachableRetry => 'Повторить';

  @override
  String get send => 'Отправить';

  @override
  String get sendConfirm => 'Отправить';

  @override
  String get sendError => 'Произошла ошибка. Попробуйте позже.';

  @override
  String get sendNote => 'ЗАМЕТКА';

  @override
  String get sendToAddressTitle => 'На';

  @override
  String get sendTxProgressDescription =>
      'Пожалуйста, подождите, пока транзакция будет отправлена';

  @override
  String get sendTxProgressTitle => 'Отправка транзакции';

  @override
  String get sending => 'Отправить';

  @override
  String get sent => 'Отправлено';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Установить пароль';

  @override
  String get setPasswordSuccess => 'Пароль был успешно установлен';

  @override
  String get setWalletPassword => 'Установить пароль кошелька';

  @override
  String get settingsHeader => 'Настройки';

  @override
  String get settingsTransfer => 'Загрузить с бумажного кошелька';

  @override
  String get setupFailedMessage => 'Что-то пошло не так';

  @override
  String get shareHoosatMobile => 'Поделиться Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Попробуйте кошелёк Hoosat Mobile';

  @override
  String get shareHoosatMobileText =>
      'Попробуйте Hoosat Mobile - мобильный кошелёк Hoosat.\nВеб-сайт - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Что-то пошло не так';

  @override
  String get systemDefault => 'По умолчанию';

  @override
  String get tapToHide => 'Нажмите, чтобы скрыть';

  @override
  String get tapToReveal => 'Нажмите, чтобы показать';

  @override
  String get themeDark => 'Темная тема';

  @override
  String get themeHeader => 'Тема';

  @override
  String get themeLight => 'Светлая тема';

  @override
  String get toggleTheme => 'Сменить тему';

  @override
  String get thisWallet => '#Этот кошелек';

  @override
  String get to => 'На';

  @override
  String get toAddress => 'На адрес';

  @override
  String get tooManyFailedAttempts => 'Много неудачных попыток разблокировки.';

  @override
  String get totalValue => 'Общая сумма';

  @override
  String get transactionId => 'Идентификатор транзакции';

  @override
  String get transactionsUppercase => 'ТРАНЗАКЦИИ';

  @override
  String get transfer => 'Отправить';

  @override
  String get transferClose => 'Нажмите в любом месте, чтобы закрыть окно.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN успешно переведено в кошелёк Hoosat Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Обнаружен кошелёк с балансом $amount HTN.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Для перевода средств нажмите кнопку \'подтвердить\'.\n';

  @override
  String get transferConfirmInfoThird =>
      'Перевод может занять несколько секунд.';

  @override
  String get transferError =>
      'Во время передачи произошла ошибка. Пожалуйста, попробуйте позже.';

  @override
  String get transferHeader => 'Перевод средств';

  @override
  String transferIntro(String button) {
    return 'Этот процесс переведёт средства с бумажного кошелька на ваш кошелёк Hoosat Mobile.\n\nНажмите кнопку \"$button\" чтобы начать.';
  }

  @override
  String get transferLoading => 'Переводиться';

  @override
  String get transferManualHint => 'Пожалуйста, введите вашу seed-фразу ниже.';

  @override
  String get transferNoFunds => 'Эта seed-фраза не имеет HTN.';

  @override
  String get transferQrScanError =>
      'Этот QR-код не содержит достоверной seed-фразы.';

  @override
  String get transferQrScanHint =>
      'Сканировать seed-фразу \nHoosat или приватный ключ';

  @override
  String get unconfirmed => 'неподтверждено';

  @override
  String get notAccepted => 'не принято';

  @override
  String get accepted => 'принято';

  @override
  String get unknown => 'неизвестно';

  @override
  String get unlock => 'Разблокировать';

  @override
  String get unlockBiometrics =>
      'Аутентифицируйтесь для разблокировки кошелька';

  @override
  String get unlockPin => 'Введите PIN-код для разблокировки кошелька';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Посмотреть адрес';

  @override
  String get viewTransaction => 'Посмотреть транзакцию';

  @override
  String get walletAddresses => 'Адреса кошелька';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Имя кошелька';

  @override
  String get walletNameDescription => 'Введите имя своего кошелька';

  @override
  String get walletNameHint => 'Имя кошелька';

  @override
  String get walletSetupAddressDiscovery => 'Выполняется обнаружение адресов';

  @override
  String get walletSetupMessage => 'Создание кошелька';

  @override
  String get walletsTitle => 'Кошельки';

  @override
  String get warning => 'Предупреждение';

  @override
  String welcomeMessage(String version) {
    return 'Добро пожаловать!\n\nЭто версия $version Hoosat Mobile - мобильного кошелька Hoosat';
  }

  @override
  String get welcomeText =>
      'Добро пожаловать в Hoosat Mobile. Вы можете создать новый кошелек или импортировать уже существующий.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString минут',
      one: '1 минуту',
    );
    return 'Через $_temp0.';
  }

  @override
  String get yes => 'Да';

  @override
  String get yesButton => 'Да';

  @override
  String get yesUppercase => 'ДА';

  @override
  String get nodeNotSyncedException => 'Нода не синхронизирована';

  @override
  String get nodeNoUTXOIndexException => 'Нода не имеет индекса UTXO ';

  @override
  String get nodeSecureConnection => 'Безопасное соединение';

  @override
  String get hoosatUriInvalid => 'Недействительный URI Hoosat';

  @override
  String get compoundUtxos => 'Сложить транзакции';

  @override
  String get compoundRequired => 'Консолидация мелких UTXO';

  @override
  String get compoundRequiredDescription =>
      'У вас много небольших непотраченных выходов (UTXO). Консолидация объединит их в меньшее количество крупных UTXO, чтобы будущие переводы выполнялись быстрее и, возможно, стоили дешевле. Это создаст одну или несколько транзакций и повлечёт сетевые комиссии.';

  @override
  String get compoundUtxosDescription => 'Сложить несколько UTXO в один';

  @override
  String get compoundUtxosConfirmation => 'Сложить транзакции?';

  @override
  String get compoundingUtxos => 'Сложение транзакций';

  @override
  String get compoundingMessage => 'Пожалуйста, подождите...';

  @override
  String get compoundSuccess => 'Сложение успешно';

  @override
  String get compoundFailure => 'Не удалось сложить транзакции';

  @override
  String get fundsStillConfirmingTitle => 'Средства ещё подтверждаются';

  @override
  String get fundsStillConfirmingBody =>
      'Часть средств на этом счёте поступила слишком недавно, чтобы их можно было отправить — сети нужно короткое время на созревание, обычно несколько минут. Вы можете подождать и повторить попытку или отправить с другого счёта, на котором есть созревшие средства.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Сменить счёт';

  @override
  String get compoundTooFewUtxos => 'Необходимо наличие не менее двух UTXO';

  @override
  String get moveToMain => 'Собрать на Основной';

  @override
  String get moveToMainDescription =>
      'Перевести балансы всех остальных адресов на основной адрес';

  @override
  String get moveToMainConfirmation => 'Перевести всё на Основной?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Это переведёт $amount $symbol с $count других адресов на ваш основной адрес. Будет создана одна или несколько транзакций, за которые взимается комиссия сети.';
  }

  @override
  String get moveToMainNothingToMove => 'Баланс всех адресов уже на Основном';

  @override
  String get movingToMain => 'Сбор на Основной';

  @override
  String get moveToMainSuccess => 'Перевод на Основной выполнен';

  @override
  String get moveToMainFailure => 'Не удалось перевести на Основной';

  @override
  String get moveToMainUppercased => 'ПЕРЕВЕСТИ';

  @override
  String get manageAccounts => 'Счета';

  @override
  String get manageAccountsDescription =>
      'Добавляйте адреса с именами и управляйте ими';

  @override
  String get mainAccountLabel => 'Основной';

  @override
  String get archiveAction => 'Архивировать';

  @override
  String get restoreAction => 'Восстановить';

  @override
  String get archivedAccountsHeader => 'В архиве';

  @override
  String get noAdditionalAccountsYet => 'Дополнительных счетов пока нет';

  @override
  String get renameAccount => 'Переименовать счёт';

  @override
  String get accountLabelHint => 'Название счёта';

  @override
  String get saveUppercased => 'СОХРАНИТЬ';

  @override
  String get addUppercased => 'ДОБАВИТЬ';

  @override
  String get sendFromLabel => 'Откуда';

  @override
  String get sendFromAny => 'Любой';

  @override
  String get home => 'Главная';

  @override
  String get activity => 'Активность';

  @override
  String get totalBalance => 'Общий баланс';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Доступно сейчас $spendable · Ещё поступает $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Поступающие монеты принадлежат вам и скоро будут доступны.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Поступающие монеты можно будет потратить через $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Доступно сейчас $amount. Остальное можно потратить через $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Доступно сейчас $amount. Остальное ещё поступает.';
  }

  @override
  String get txTagWaiting => 'ожидает принятия';

  @override
  String get txTagStatusUnknown => 'статус неизвестен';

  @override
  String get txTagNotAccepted => 'не принято';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'подтверждение $n / $total';
  }

  @override
  String get submittedTo => 'Отправлено на';

  @override
  String get testConnection => 'Проверить соединение';

  @override
  String get accountsOtherWalletHeader =>
      'Сохранено из другого кошелька (только просмотр)';

  @override
  String get accountsOtherWalletNote =>
      'Этот кошелёк не может тратить эти средства, поэтому они не учитываются в его общем балансе. Откройте кошелёк, которому они принадлежат, чтобы воспользоваться ими.';

  @override
  String get noActivityTitle => 'Пока нет операций';

  @override
  String get txTypeSent => 'Отправлено';

  @override
  String get txTypeReceived => 'Получено';

  @override
  String get txTypeThisWallet => 'Внутри кошелька';

  @override
  String get txTypeMerged => 'Объединённые монеты';

  @override
  String get noActivityMessage =>
      'Когда вы отправите или получите HTN, это появится здесь.';

  @override
  String get seeAll => 'Показать все';

  @override
  String get show => 'Показать';

  @override
  String get myAccounts => 'Мои счета';

  @override
  String homeGreeting(String walletName) {
    return 'Привет, $walletName';
  }

  @override
  String get balance => 'Баланс';

  @override
  String get maxSend => 'Отправить максимум';

  @override
  String get compoundUppercased => 'СЛОЖИТЬ';

  @override
  String get closeUppercased => 'ЗАКРЫТЬ';

  @override
  String get scanMoreAddresses => 'Сканировать дополнительные адреса';

  @override
  String get addressDiscovery => 'Обнаружение адресов';

  @override
  String get scanningTitle => 'Сканирование';

  @override
  String get scanningDescription => 'Сканирование для поиска новых адресов...';

  @override
  String get scanMore => 'СКАНИРОВАТЬ БОЛЬШЕ';

  @override
  String get scanFailedMessage =>
      'Сканирование не удалось, повторите попытку позже';

  @override
  String get indexHeader => 'Индекс';

  @override
  String get currentIndex => 'Текущий';

  @override
  String get scannedIndex => 'Отсканировано';

  @override
  String get newIndex => 'Новый';

  @override
  String get addressFilterDialogTitle => 'Фильтр адресов';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Просмотреть все адреса';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Просмотреть адреса с балансом';

  @override
  String get importOption24WordsTitle =>
      'Импортировать секретную фразу из 24 слов';

  @override
  String get importOption24WordsDescription =>
      'Совместим с кошельком командной строки CLI и Ledger';

  @override
  String get importOption12WordsTitle =>
      'Импортировать секретную фразу из 12 слов';

  @override
  String get importOption12WordsDescription =>
      'Совместим с кошельком командной строки CLI и Ledger';

  @override
  String get importOptionStandardWalletTitle => 'Импорт стандартного кошелька';

  @override
  String get importOptionStandardWalletDescription =>
      'Кошельки со стандартной деривацией на 12 или 24 слова, с необязательной парольной фразой BIP39';

  @override
  String get importOptionLegacyWalletTitle => 'Импорт старого кошелька';

  @override
  String get importOptionLegacyWalletDescription =>
      'Кошельки со старой деривацией на 12 слов, совместимые со старым Web Wallet и KDX';

  @override
  String get importOptionKpubTitle =>
      'Импортировать кошелек только для просмотра';

  @override
  String get importOptionKpubDescription =>
      'Наблюдать за балансом и транзакциями кошелька с помощью расширенного публичного ключа';

  @override
  String get importKpub => 'Импортировать кошелек только для просмотра';

  @override
  String get importKpubHint =>
      'Пожалуйста, введите свой расширенный публичный ключ.';

  @override
  String get importKpubClipboardError =>
      'Содержимое буфера обмена не является действительным расширенным публичным ключом';

  @override
  String get importKpubQrCodeError =>
      'QR-код не содержит действительного расширенного публичного ключа';

  @override
  String get importKpubInvalidMessage =>
      'Проверьте, пожалуйста, правильность ввода расширенного публичного ключа!';

  @override
  String get receiveAddressListEmpty => 'Список адресов для получения пуст';

  @override
  String get changeAddressListEmpty => 'Список адресов для сдачи пуст';

  @override
  String get hintAddressListEmpty =>
      'Проверьте фильтр адресов в правом верхнем углу';

  @override
  String get invalidSecretPhrase => 'Invalid Secret Phrase';

  @override
  String get invalidSecretPhraseDetails =>
      'The Secret Phrase you entered has an invalid checksum.';

  @override
  String get invalidSecretPhraseConfirmation => 'I know what I\'m doing';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Note:';

  @override
  String get optionalLabel => '(Optional)';

  @override
  String get buyHoosatSubtitle => 'Via Topper by Uphold';

  @override
  String get buyHoosatTitle => 'Buy Hoosat';

  @override
  String get buyHoosatMessage => 'Buy \$HTN quickly & easily.';

  @override
  String get buyHoosatMessageSecondary =>
      'Service provided by Topper, Uphold\'s fiat-to-crypto onramp.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get aboutTopperTitle => 'About Topper';

  @override
  String get aboutTopperDescription =>
      'Topper by Uphold is an easy to use fiat-to-crypto onramp that allows users to buy cryptocurencies using a credit/debit card or with a bank account.';

  @override
  String get moreInfo => 'More Info';

  @override
  String get selectAddress => 'Select Address';

  @override
  String get kpubTitle => 'Extended Public Key';

  @override
  String get kpubAuth => 'View Extended Public Key';

  @override
  String get kpubDescription =>
      'The extended public key can be used to import your wallet as a \'watch only\' wallet.';

  @override
  String get copyKpub => 'Copy Kpub';

  @override
  String get kpubCopied => 'Extended Public Key Copied';

  @override
  String get kpubCopyFailed => 'Failed to copy Extended Public Key';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Wallet $addressType Addresses Copied to Clipboard';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Failed to Copy Wallet $addressType Addresses';
  }

  @override
  String get txReport => 'Transaction Report';

  @override
  String get txReportSubtitle => 'Get CSV file with transaction history';

  @override
  String get txReportDetails =>
      'Generate a transaction report, in CSV format, that contains all the wallet\'s transaction history.';

  @override
  String get txReportOptionIgnoreCompound => 'Ignore compound transactions';

  @override
  String get txReportOptionIgnoreSelfTxs => 'Ignore transactions sent to self';

  @override
  String get txReportOptionRefreshTxs => 'Refresh transactions';

  @override
  String get txReportGenerate => 'Generate';

  @override
  String get txReportStatusRefreshing => 'Refreshing transactions';

  @override
  String get txReportStatusLoading => 'Loading transactions';

  @override
  String get txReportStatusReady => 'Transaction report is ready!';

  @override
  String get txReportGetReport => 'Get Report';

  @override
  String get txReportDate => 'Date';

  @override
  String get txReportSentAmount => 'Sent Amount';

  @override
  String get txReportSentCurrency => 'Sent Currency';

  @override
  String get txReportReceivedAmount => 'Received Amount';

  @override
  String get txReportReceivedCurrency => 'Received Currency';

  @override
  String get txReportFeeAmount => 'Fee Amount';

  @override
  String get txReportFeeCurrency => 'Fee Currency';

  @override
  String get txReportLabel => 'Label';

  @override
  String get txReportDescription => 'Description';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Note';

  @override
  String get txReportLabelCost => 'cost';

  @override
  String get txReportFeeForCompound => 'Fee for Compound Transaction';

  @override
  String get txReportFeeForSelfSend => 'Fee to send to own addresses';

  @override
  String get txReportError => 'Error generating report';

  @override
  String txReportNoTxs(int numberOf) {
    return 'Found $numberOf transactions.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs of $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Transaction Filter';

  @override
  String get txFilterDialogOptionAllTxs => 'Show All Transactions';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Hide Not Accepted Coinbase Transactions';

  @override
  String get changeAddressModeTitle => 'Поведение адреса сдачи';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Каждый адрес хранит свой баланс, а сдача остаётся на месте';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Каждый раз используется новый адрес (приватно, баланс распределяется)';

  @override
  String get changeAddressModeDialogTitle => 'Поведение адреса сдачи';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Хранить балансы на каждом адресе';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Приватный';

  @override
  String get requestPasswordHeader => 'Запрашивать пароль';

  @override
  String get requestPasswordAtLaunch => 'При запуске';

  @override
  String get requestPasswordWhenLocked => 'При блокировке';

  @override
  String get requestPasswordWhenSigning => 'При подписи';

  @override
  String get importWalletAdvancedOptions => 'Дополнительные параметры';

  @override
  String get bip39Passphrase => 'Парольная фраза BIP39';

  @override
  String get bip39PassphraseWarning =>
      'ВНИМАНИЕ: это не пароль кошелька. Разные парольные фразы BIP39 открывают разные кошельки.';

  @override
  String get bip39PassphraseEnter => 'Введите парольную фразу';

  @override
  String get bip39PassphraseConfirm => 'Подтвердите парольную фразу';

  @override
  String get bip39PassphraseMismatch => 'Парольные фразы не совпадают!';

  @override
  String get bip39PassphraseNote => 'Кошелёк с парольной фразой BIP39.';

  @override
  String get feePriorityHint => 'Введите приоритетную комиссию';

  @override
  String get feeBaseUppercase => 'БАЗОВАЯ КОМИССИЯ';

  @override
  String get feePriorityUppsercase => 'ПРИОРИТЕТНАЯ КОМИССИЯ';

  @override
  String get feeUpdateAddressError => 'Не удалось распознать адрес получателя';

  @override
  String get feeUpdateRebuildError => 'Не удалось пересобрать транзакцию';

  @override
  String get feeUpdateRebuildError2 =>
      'Не удалось пересобрать транзакцию с новой комиссией';

  @override
  String get feeUpdateError => 'Не удалось обновить комиссию';

  @override
  String get feeUpdate => 'Обновить комиссию';

  @override
  String get feeUpdateTitle => 'Обновление комиссии';

  @override
  String get feeSheetRecommendedPriority =>
      'Рекомендуемые приоритетные комиссии';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Новая приоритетная комиссия должна быть не менее $amount $symbol';
  }

  @override
  String get txPending => 'ОЖИДАНИЕ';

  @override
  String get txPendingMessage => 'Эта транзакция ожидает подтверждения';

  @override
  String get txPendingTitle => 'Ожидающая транзакция';

  @override
  String get txPendingContent => 'В мемпуле есть ожидающие транзакции.';

  @override
  String get txPendingActionUpdateFee => 'Обновить комиссию транзакции';

  @override
  String get txPendingActionRbf => 'Заменить комиссией (RBF)';

  @override
  String get txInMempool => 'в мемпуле';

  @override
  String get utxoSelectionTitle => 'Выбор UTXO';

  @override
  String get utxoSelectionHint => 'Пожалуйста, выберите больше UTXO';

  @override
  String get quantumSafeBadge => 'Квантово-безопасный';

  @override
  String get receiveQuantumNote =>
      'У этого адреса есть дополнительный уровень защиты. Некоторые кошельки и биржи пока не могут отправлять на него средства. Если платёж не проходит, используйте обычный адрес.';

  @override
  String get receiveUseStandard => 'Использовать обычный адрес';

  @override
  String get receiveUseQuantum => 'Использовать квантово-безопасный адрес';

  @override
  String get receiveStandardWarning =>
      'Обычный адрес работает везде, но у него нет дополнительного уровня защиты. Монеты, полученные здесь, остаются на обычном адресе, пока вы их не обновите.';

  @override
  String get upgradeQuantumTitle => 'Добавьте кошельку дополнительную защиту';

  @override
  String get upgradeQuantumCardText =>
      'Дайте своим монетам дополнительный уровень защиты. Одно нажатие, остальное приложение сделает само.';

  @override
  String get upgradeQuantumButton => 'Обновить';

  @override
  String get upgradeQuantumContinue => 'Продолжить';

  @override
  String get upgradeQuantumStop => 'Стоп';

  @override
  String get upgradeQuantumExplain =>
      'Квантово-безопасные адреса добавляют вашим монетам дополнительный уровень защиты. При обновлении ваши монеты переносятся с обычных адресов на ваш собственный квантово-безопасный адрес. Это необязательно, и всё это время монеты остаются под вашим контролем.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Каждая перемещённая монета стоит небольшую комиссию сети (около 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Это может занять несколько минут. Не закрывайте приложение.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count монет ($amount $symbol) на обычных адресах';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count монет на вашем квантово-безопасном адресе';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'У всех ваших монет есть дополнительный уровень защиты.';

  @override
  String get upgradeQuantumDone =>
      'Готово. Теперь у ваших монет есть дополнительный уровень защиты.';

  @override
  String get upgradeQuantumMoreOptions => 'Другие параметры';

  @override
  String get upgradeQuantumAmountLabel =>
      'Обновить только примерно такую сумму (необязательно)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Этот кошелёк использует дополнительное секретное слово (парольную фразу), поэтому квантово-безопасное обновление для него недоступно: другие кошельки Hoosat не смогли бы открыть эти монеты. Ваши монеты в безопасности, а кошелёк работает как раньше. Чтобы добавить дополнительную защиту, создайте новый кошелёк и отправьте в него свои монеты.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Это кошелёк только для просмотра, поэтому его нельзя обновить.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Этот более старый тип кошелька нельзя обновить. Чтобы добавить дополнительную защиту, создайте новый кошелёк и отправьте в него свои монеты.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Не удалось подготовить адреса для дополнительной защиты. Ни одна монета не была перемещена. Пожалуйста, проверьте подключение и повторите попытку через минуту.';

  @override
  String get standardFirstTitle => 'Сначала показывать обычные адреса';

  @override
  String get standardFirstOn =>
      'Включено. Экраны получения открываются с обычным адресом. Квантово-безопасные адреса остаются доступны, и вы можете переключиться в любой момент.';

  @override
  String get standardFirstOff =>
      'Выключено. Экраны получения открываются с квантово-безопасным адресом, с переключателем на обычный адрес.';

  @override
  String get upgradeQuantumNoDestination =>
      'Не удалось найти, куда переместить ваши монеты. Ни одна монета не была перемещена. Пожалуйста, закройте это окно и повторите попытку через минуту.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Осталось переместить $left из $total монет';
  }

  @override
  String get walletSetupQuantum => 'Настройка квантово-безопасных адресов…';

  @override
  String get newStandardWalletAdvanced =>
      'Дополнительно: создать обычный кошелёк';

  @override
  String get newStandardWalletNote =>
      'У обычного кошелька нет дополнительного уровня защиты. Вы можете обновить его в любой момент.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Каждый ваш счёт переходит в квантово-безопасный счёт с тем же названием.';

  @override
  String get upgradeQuantumChooseCoins => 'Выберите монеты для обновления';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return 'Выбрано монет: $count';
  }

  @override
  String get scopeMainStandard => 'Основной (Стандартный)';

  @override
  String get scopeMainQuantum => 'Основной (квантово-безопасный)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Стандартный)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (квантово-безопасный)';
  }

  @override
  String get accountsTabQuantum => 'Квантово-безопасный';

  @override
  String get accountsTabStandard => 'Стандартный';

  @override
  String get accountsQuantumIntro =>
      'У этих счетов есть дополнительный уровень защиты (квантово-безопасные адреса).';

  @override
  String get accountsStandardIntro =>
      'Эти счета используют обычные адреса. Вы можете обновить их, чтобы получить дополнительный уровень защиты.';

  @override
  String get accountsUpgradeStandard => 'Перейти на квантово-безопасный';

  @override
  String get accountsQuantumNotReady =>
      'У этого кошелька пока нет квантово-безопасных адресов.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Ваши квантово-безопасные адреса готовы. Переносить было нечего.';
}
