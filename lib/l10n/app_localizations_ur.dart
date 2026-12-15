// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get account => 'اکاؤنٹ';

  @override
  String get accounts => 'اکاؤنٹس';

  @override
  String get ackBackedUp =>
      'کیا آپ کو یقین ہے کہ آپ نے اپنے خفیہ جملے کا بیک اپ لیا ہے؟';

  @override
  String get add => 'شامل کریں';

  @override
  String get addAccount => 'اکاؤنٹ شامل کریں';

  @override
  String get addContact => 'رابطہ شامل کریں';

  @override
  String get addNode => 'نوڈ شامل کریں';

  @override
  String get addNodeFailed => 'کیسپا نوڈ شامل کرنے میں ناکام';

  @override
  String addNodeFailedMessage(String error) {
    return 'ناکام: $error';
  }

  @override
  String get addNodeSuccess => 'نوڈ کامیابی کے ساتھ شامل ہو گیا';

  @override
  String get addingNodeMessage => 'براہ کرم نوڈ سے رابطہ کرتے وقت انتظار کریں';

  @override
  String get addingNodeTitle => 'نوڈ شامل کیا جا رہا ہے';

  @override
  String get address => 'پتہ';

  @override
  String get addressCopied => 'پتہ کاپی کر دیا گیا ہے';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'پتہ درج کریں';

  @override
  String get addressMising => 'براہ کرم ایک پتہ درج کریں';

  @override
  String get addressShare => 'پتہ شیئر کریں';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'اعلی درجے';

  @override
  String get amount => 'رقم';

  @override
  String amountConfirm(String amount, String coin) {
    return 'رقم $amount $coin';
  }

  @override
  String get amountMissing => 'براہ کرم ایک رقم درج کریں';

  @override
  String get amountZero => 'رقم صفر نہیں ہو سکتی';

  @override
  String get areYouSure => 'کیا آپ کو یقین ہے؟';

  @override
  String get authBiometricMessage => 'والیٹ شامل کرنے کے لیے تصدیق کریں';

  @override
  String get authMethod => 'تصدیق کا طریقہ';

  @override
  String get authPinMessage => 'والیٹ شامل کرنے کے لیے PIN درج کریں';

  @override
  String get autoLockHeader => 'خودکار طور پر لاک';

  @override
  String get available => 'دستیاب';

  @override
  String get back => 'واپس';

  @override
  String get backupConfirmButton => 'میں نے اس کا بیک اپ لیا ہے';

  @override
  String get backupSecretPhrase => 'بیک اپ خفیہ جملہ';

  @override
  String get missingSecretPhrase => 'خفیہ جملہ موجود نہیں';

  @override
  String get biometricsMethod => 'بایومیٹرکس';

  @override
  String get blockExplorer => 'بلاک ایکسپلورر';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get change => ' تبدیل کریں';

  @override
  String get changeAddress => 'پتہ تبدیل کریں';

  @override
  String get changeAddressCopied => 'پتہ تبدیلی کا کاپی کیا گیا ہے';

  @override
  String get changeIndex => 'انڈیکس کو تبدیل کریں';

  @override
  String changeIndexParam(String addressIndex) {
    return '$addressIndex کو تبدیل کریں';
  }

  @override
  String get checkCameraPermission => 'براہ کرم کیمرے کی اجازتیں چیک کریں';

  @override
  String get clipboardEmpty => 'کلپ بورڈ خالی ہے';

  @override
  String get close => 'بند کریں';

  @override
  String get confirm => 'تصدیق کریں';

  @override
  String get confirmPasswordHint => 'پاس ورڈ کی تصدیق کریں';

  @override
  String confirmations(String confirmations) {
    return '$confirmations تصدیقات';
  }

  @override
  String get confirmed => 'تصدیق شدہ';

  @override
  String get confirmedMaturing => 'تصدیق شدہ · پختہ ہو رہا ہے';

  @override
  String get confirming => 'تصدیق کی جا رہی ہے';

  @override
  String contactAdded(String contactName) {
    return '$contactName کو رابطوں میں شامل کیا گیا';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address پتہ کاپی ہو گیا';
  }

  @override
  String get contactExists => 'رابطہ پہلے سے موجود ہے';

  @override
  String get contactHeader => 'رابطہ';

  @override
  String get contactInvalid => 'غلط رابطہ نام';

  @override
  String get contactNameHint => 'ایک نام درج کریں @';

  @override
  String get contactNameMissing => 'اس رابطہ کے لیے ایک نام منتخب کریں';

  @override
  String contactRemoved(String contactName) {
    return '$contactName کو رابطوں سے ہٹا دیا گیا ہے!';
  }

  @override
  String get contactsHeader => 'رابطے';

  @override
  String get contactsImportErr => 'رابطے درآمد کرنے میں ناکام';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts رابطے کامیابی کے ساتھ درآمد کیے گئے';
  }

  @override
  String get copied => 'کاپی ہو گئی';

  @override
  String get copy => 'کاپی';

  @override
  String get copyAddress => 'ایڈریس کاپی کریں';

  @override
  String get copyErrorButton => 'کاپی کی خرابی';

  @override
  String get createAPasswordHeader => 'پاس ورڈ بنائیں';

  @override
  String get createPasswordFirstParagraph =>
      'آپ اپنے بٹوے میں اضافی سیکیورٹی شامل کرنے کے لیے پاس ورڈ بنا سکتے ہیں۔';

  @override
  String get createPasswordHint => 'پاس ورڈ بنائیں';

  @override
  String get createPasswordSecondParagraph =>
      'پاس ورڈ اختیاری ہے، اور آپ کے بٹوے کو آپ کے PIN یا بایومیٹرکس سے قطع نظر محفوظ رکھا جائے گا۔';

  @override
  String get createPasswordSheetHeader => 'بنائیں';

  @override
  String get currency => 'کرنسی';

  @override
  String get currencyPoweredBy => 'CoinGecko کے ذریعہ تقویت یافتہ';

  @override
  String get defaultAccountName => 'پتہ 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'وصول کریں $addressIndex';
  }

  @override
  String get defaultWalletName => 'میرا بٹوہ';

  @override
  String get disablePasswordSheetHeader => 'غیر فعال کریں';

  @override
  String get disablePasswordSuccess => 'پاس ورڈ کو غیر فعال کر دیا گیا ہے';

  @override
  String get disableWalletPassword => 'بٹوا پاس ورڈ کو غیر فعال کریں';

  @override
  String get doContinue => 'جاری رہے';

  @override
  String get donate => 'عطیہ کریں';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'دوبارہ مت دکھانا';

  @override
  String get emptyCardIntroUtxos =>
      'یہ UTXOs ٹیب ہے۔ آپ کے بٹوے میں موجود تمام UTXO یہاں ظاہر ہوں گے۔';

  @override
  String get emptyResult => 'خالی نتیجہ';

  @override
  String get emptyWalletName => 'بٹوا نام خالی نہیں ہو سکتا';

  @override
  String get encryptionFailedError => 'بٹوا پاس ورڈ سیٹ کرنے میں ناکام';

  @override
  String get enterAddress => 'پتہ درج کریں';

  @override
  String get enterAmount => 'رقم درج کریں';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'نوٹ درج کریں';

  @override
  String get enterPasswordHint => 'اپنا پاس ورڈ درج کریں';

  @override
  String get errorMessageCopied => 'خرابی کا پیغام کلپ بورڈ پر کاپی ہو گیا';

  @override
  String get exampleCardIntro =>
      'یہ لین دین کا ٹیب ہے۔ ایک بار جب آپ کوئی لین دین بھیجتے یا وصول کرتے ہیں، تو یہ یہاں ظاہر ہوگا۔';

  @override
  String get export => 'برآمد کریں';

  @override
  String get fee => 'فیس';

  @override
  String feeConfirm(String amount, String coin) {
    return 'فیس $amount $coin';
  }

  @override
  String get feeTitle => 'فیس';

  @override
  String get fetchingTransactions => 'لین دین کی بازیافت';

  @override
  String get fingerprintSeedBackup => 'بیک اپ خفیہ جملے کی توثیق کریں۔';

  @override
  String get goBackButton => 'واپس جاو';

  @override
  String get gotItButton => 'سمجھ گیا!';

  @override
  String get import => 'درآمد کریں';

  @override
  String get importSecretPhrase => 'خفیہ جملہ درآمد کریں';

  @override
  String get importSecretPhraseHint =>
      'براہ کرم ذیل میں اپنا 24 الفاظ کا خفیہ جملہ درج کریں۔';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'بٹوا درآمد کریں';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'فوری طور پر';

  @override
  String get insufficientBalance => 'ناکافی بیلنس';

  @override
  String get insufficientBalanceDetails =>
      'آپ کے پاس اس لین دین کے لیے کافی HTN نہیں ہے';

  @override
  String get invalidAddress => 'درج کردہ پتہ غلط تھا';

  @override
  String get invalidAmount => 'غلط رقم';

  @override
  String get invalidChecksumMessage =>
      'براہ کرم چیک کریں کہ آپ کا خفیہ جملہ   درست درج کیا گیا ہے!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'غلط منزل کا پتہ';

  @override
  String get invalidPassword => 'غلط پاسورڈ';

  @override
  String get hoosatDevFund => 'کاسپا دیو فنڈ';

  @override
  String get hoosatMobile => 'کاسپیم بٹوا ';

  @override
  String get language => 'زبان';

  @override
  String get loadingTransactions => 'لین دین لوڈ ہو رہا ہے...';

  @override
  String get lockAppSetting => 'لانچ پر تصدیق کریں۔';

  @override
  String get locked => 'مقفل';

  @override
  String get loggingOutMessage => 'لاگ آؤٹ ہو رہا ہے...';

  @override
  String get logout => 'لاگ آوٹ';

  @override
  String get logoutDialogContent =>
      'کیا آپ واقعی اس بٹوے سے لاگ آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get logoutOrSwitchWallet => 'لاگ آؤٹ / سوئچ بٹوا';

  @override
  String get manage => 'انتظام کریں';

  @override
  String get manualEntry => 'دستی اندراج';

  @override
  String get networkHeader => 'نیٹ ورک';

  @override
  String get newAddress => 'نیا پتہ';

  @override
  String get newWallet => 'نیا بٹوا';

  @override
  String get nextButton => 'اگلے';

  @override
  String get no => 'نہیں';

  @override
  String get noContactsExport => 'برآمد کرنے کے لیے کوئی رابطہ نہیں ہے';

  @override
  String get noContactsImport => 'درآمد کرنے کے لیے کوئی نیا رابطہ نہیں ہے';

  @override
  String get noQrCodeFound => 'کوئی QR کوڈ نہیں ملا';

  @override
  String get noSkipButton => 'نہیں، چھوڑیں';

  @override
  String get noUppercase => 'نہیں';

  @override
  String get nodeAddress => 'کاسپا نوڈ';

  @override
  String get nodeDeleteMessage => 'کیا آپ واقعی حذف کرنا چاہتے ہیں؟';

  @override
  String get nodeDeleteTitle => 'Hoosat Node Config کو حذف کریں؟';

  @override
  String get nodeNameEmpty => 'نوڈ کا نام خالی نہیں ہو سکتا';

  @override
  String get nodeNameHint => 'نوڈ کا نام درج کریں';

  @override
  String get nodeUrlHint => 'نوڈ URL درج کریں';

  @override
  String get nodeUrlInvalid => 'غلط نوڈ URL';

  @override
  String get nodesSheetTitle => 'کاسپا نوڈس';

  @override
  String get off => 'بند';

  @override
  String get on => 'آن';

  @override
  String get paperWallet => 'کاغذی بٹوا';

  @override
  String get passwordBlank => 'پاس ورڈ خالی نہیں ہو سکتا';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'اس بٹوے کو کھولنے کے لیے آپ کو پاس ورڈ کی ضرورت نہیں ہوگی۔';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'اس بٹوا کو کھولنے کے لیے اس پاس ورڈ کی ضرورت ہوگی۔';

  @override
  String get passwordsDontMatch => 'پاس ورڈ میچ نہیں کرتے';

  @override
  String get pasteMnemonicError => 'کلپ بورڈ مواد ایک درست خفیہ جملہ نہیں ہے';

  @override
  String get pending => 'زیر التواء';

  @override
  String get pinConfirmError => 'پن میچ نہیں کرتے';

  @override
  String get pinConfirmTitle => 'اپنے PIN کی تصدیق کریں';

  @override
  String get pinCreateTitle => '6 ہندسوں کا پن بنائیں';

  @override
  String get pinEnterTitle => 'PIN درج کریں۔';

  @override
  String get pinInvalid => 'غلط PIN درج کیا گیا۔';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'خفیہ جملہ کو بیک اپ کرنے کے لیے PIN درج کریں۔';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get qrInvalidAddress => 'QR کوڈ میں درست پتہ نہیں ہے۔';

  @override
  String get qrInvalidSeed => 'QR کوڈ میں درست سیڈ یا نجی کلید نہیں ہے۔';

  @override
  String get qrMnemonicError => 'QR کوڈ میں ایک درست خفیہ جملہ نہیں ہے۔';

  @override
  String get receive => 'وصول کریں';

  @override
  String get receiveAddress => 'ایڈریس وصول کریں';

  @override
  String get receiveAddressCopied => 'کاپی شدہ ایڈریس وصول کریں۔';

  @override
  String get receiveIndex => 'انڈیکس وصول کریں';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'وصول کریں $addressIndex';
  }

  @override
  String get received => 'موصول ہوا';

  @override
  String get removeContact => 'رابطہ کو ہٹا دیں';

  @override
  String removeContactConfirmation(String contactName) {
    return 'کیا آپ واقعی $contactName کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get removeWalletAction => 'بٹوے کو ہٹا دیں';

  @override
  String get removeWalletBiometricsMessage =>
      'بٹوا کو ہٹانے کے لیے تصدیق کریں۔';

  @override
  String get removeWalletDetail =>
      'اس بٹوے کو ہٹانے سے اس ڈیوائس سے خفیہ جملہ اور بٹوے سے متعلق تمام ڈیٹا ہٹ جائے گا۔ اگر خفیہ جملے کا بیک اپ نہیں لیا جاتا ہے، تو آپ دوبارہ کبھی بھی اپنے فنڈز تک رسائی حاصل نہیں کر پائیں گے۔';

  @override
  String get removeWalletPinMessage => 'بٹوا کو ہٹانے کے لیے پن درج کریں۔';

  @override
  String get removeWalletReassurance =>
      'جب تک آپ نے خفیہ جملے کا بیک اپ لیا ہے آپ کو فکر کرنے کی کوئی ضرورت نہیں ہے۔';

  @override
  String get requireAPasswordToOpenHeader =>
      'اس بٹوا کو کھولنے کے لیے پاس ورڈ کی ضرورت ہے؟';

  @override
  String get restartSetupButton => 'سیٹ اپ دوبارہ شروع کریں۔';

  @override
  String get scanQrCode => 'کیو آر کوڈ اسکین کریں۔';

  @override
  String get scanQrCodeError => 'کیو آر کوڈ کو پارس کرنے میں ناکام';

  @override
  String get scanFromImage => 'تصویر سے اسکین کریں';

  @override
  String get toggleFlash => 'ٹارچ آن/آف کریں';

  @override
  String get riskDisclosureHeader => 'شروع کرنے سے پہلے';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet ایک نان-کسٹوڈیل بٹوا ہے۔ آپ کا خفیہ جملہ اور نجی کلیدیں صرف اسی ڈیوائس پر بنتی اور محفوظ ہوتی ہیں — ہم انہیں کبھی نہیں دیکھتے، کسی سرور پر محفوظ نہیں کرتے اور آپ کے لیے بحال نہیں کر سکتے۔';

  @override
  String get riskDisclosureWarning =>
      'اگر آپ اپنا خفیہ جملہ کھو دیتے ہیں تو پاس ورڈ ری سیٹ کی کوئی سہولت نہیں اور نہ ہی کوئی سپورٹ ٹیم آپ کے فنڈز واپس دلا سکتی ہے۔ اسے محفوظ رکھنے کی پوری ذمہ داری صرف آپ کی ہے۔';

  @override
  String get riskDisclosureAccept => 'میں سمجھتا/سمجھتی ہوں، جاری رکھیں';

  @override
  String get secretInfo =>
      'اگلی اسکرین میں، آپ کو اپنا خفیہ جملہ نظر آئے گا۔ یہ آپ کے فنڈز تک رسائی کا پاس ورڈ ہے۔ یہ بہت ضروری ہے کہ آپ اس کا بیک اپ لیں اور اسے کبھی کسی کے ساتھ شیئر نہ کریں۔';

  @override
  String get secretInfoHeader => 'پہلے حفاظت!';

  @override
  String get secretPhrase => 'خفیہ جملہ';

  @override
  String get verifyBackupTitle => 'اپنے بیک اپ کی تصدیق کریں';

  @override
  String get verifyBackupInstruction =>
      'اس بات کی تصدیق کے لیے کہ آپ نے اپنا خفیہ جملہ محفوظ کر لیا ہے، ہر مقام کے لیے درست لفظ منتخب کریں۔';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'لفظ نمبر $index کیا ہے؟';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'بالکل درست نہیں۔ اپنا بیک اپ چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get secretPhrase12Words => '12 الفاظ';

  @override
  String get secretPhrase24Words => '24 الفاظ';

  @override
  String get secretWarning =>
      'اگر آپ اپنا آلہ کھو دیتے ہیں یا ایپلیکیشن ان انسٹال کرتے ہیں، تو آپ کو اپنے فنڈز کی وصولی کے لیے اپنے خفیہ جملے کی ضرورت ہوگی!';

  @override
  String get securityHeader => 'سیکورٹی';

  @override
  String get securitySettingsBiometrics =>
      'سیکیورٹی سیٹنگز تک رسائی کے لیے تصدیق کریں';

  @override
  String get securitySettingsPin =>
      'سیکیورٹی سیٹنگز تک رسائی کے لیے PIN درج کریں';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'پیغام پر دستخط کریں';

  @override
  String get signMessageCopySignature => 'دستخط کاپی کریں';

  @override
  String get signMessageDescription =>
      'اپنے بٹوے کے کسی ایک پتے سے پیغام پر دستخط کریں';

  @override
  String get signMessageHint => 'دستخط کرنے کے لیے پیغام درج کریں';

  @override
  String get signMessageSignatureCopied => 'دستخط کاپی ہو گئے';

  @override
  String get signMessageSigned => 'پیغام پر دستخط ہو گئے';

  @override
  String get signMessageTooLong => 'پیغام بہت لمبا ہے';

  @override
  String get seedInvalid => 'سیڈ غلط ہے';

  @override
  String get nodeUnreachable =>
      'آپ کے نوڈ تک رسائی نہیں ہو پا رہی۔ بیلنس پرانے ہو سکتے ہیں۔';

  @override
  String get nodeUnreachableRetry => 'دوبارہ کوشش کریں';

  @override
  String get send => 'بھیجیں';

  @override
  String get sendConfirm => 'بھیجیں';

  @override
  String get sendError => 'ایک خرابی آگئی. دوبارہ کوشش کریں';

  @override
  String get sendNote => 'نوٹ';

  @override
  String get sendToAddressTitle => 'کو';

  @override
  String get sendTxProgressDescription =>
      'براہ کرم ٹرانزیکشن بھیجے جانے تک انتظار کریں۔';

  @override
  String get sendTxProgressTitle => 'لین دین بھیجنا';

  @override
  String get sending => 'بھیجیں';

  @override
  String get sent => 'بھیجا';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'پاس ورڈ رکھیں';

  @override
  String get setPasswordSuccess => 'والیٹ پاس ورڈ سیٹ کر دیا گیا ہے۔';

  @override
  String get setWalletPassword => 'والیٹ پاس ورڈ سیٹ کریں۔';

  @override
  String get settingsHeader => 'ترتیبات';

  @override
  String get settingsTransfer => 'کاغذی بٹوے سے لوڈ کریں۔';

  @override
  String get setupFailedMessage => 'کچھ غلط ہو گیا';

  @override
  String get shareHoosatMobile => 'Hoosat Mobile کا اشتراک کریں۔';

  @override
  String get shareHoosatMobileSubject => 'Hoosat Mobile Wallet چیک کریں۔';

  @override
  String get shareHoosatMobileText =>
      'Hoosat Mobile - Hoosat Mobile Wallet  ویب سائٹ - hoosatworld.net چیک کریں۔';

  @override
  String get somethingWentWrong => 'کچھ غلط ہو گیا';

  @override
  String get systemDefault => 'سسٹم ڈیفالٹ';

  @override
  String get tapToHide => 'چھپانے کے لئے ٹیپ';

  @override
  String get tapToReveal => 'ظاہر کرنے کے لئے ٹیپ کریں۔';

  @override
  String get themeDark => 'ڈارک تھیم';

  @override
  String get themeHeader => 'تھیم';

  @override
  String get themeLight => 'ہلکی تھیم';

  @override
  String get toggleTheme => 'تھیم تبدیل کریں';

  @override
  String get thisWallet => '#یہ بٹوا';

  @override
  String get to => 'کو';

  @override
  String get toAddress => 'وہ پتہ';

  @override
  String get tooManyFailedAttempts => 'غیر مقفل کرنے کی بہت ساری ناکام کوششیں۔';

  @override
  String get totalValue => 'کل قیمت';

  @override
  String get transactionId => 'ٹرانزیکشن ID';

  @override
  String get transactionsUppercase => 'لین دین';

  @override
  String get transfer => 'منتقلی';

  @override
  String get transferClose => 'کھڑکی کو بند کرنے کے لیے کہیں بھی ٹیپ کریں۔';

  @override
  String transferComplete(String amount) {
    return '$amount HTN کامیابی کے ساتھ آپ کے Hoosat Mobile Wallet میں منتقل ہو گیا۔\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount HTN کے بیلنس والے پرس کا پتہ چلا ہے۔';
  }

  @override
  String get transferConfirmInfoSecond =>
      'رقوم کی منتقلی کے لیے تصدیق پر ٹیپ کریں۔\n';

  @override
  String get transferConfirmInfoThird =>
      'منتقلی مکمل ہونے میں کئی سیکنڈ لگ سکتے ہیں۔';

  @override
  String get transferError =>
      'منتقلی کے دوران ایک خرابی پیش آگئی ہے۔ براہ کرم کچھ دیر بعد کوشش کریں.';

  @override
  String get transferHeader => 'فنڈز کی منتقلی';

  @override
  String transferIntro(String button) {
    return 'یہ عمل کاغذی بٹوے سے آپ کے Hoosat Mobile والیٹ میں رقم منتقل کر دے گا۔\n\n شروع کرنے کے لیے \"$button\" بٹن کو تھپتھپائیں  ۔';
  }

  @override
  String get transferLoading => 'منتقلی';

  @override
  String get transferManualHint => 'براہ کرم ذیل میں بیج درج کریں۔';

  @override
  String get transferNoFunds => 'اس سیڈ پر کوئی HTN نہیں ہے۔';

  @override
  String get transferQrScanError => 'اس QR کوڈ میں درست سیڈ نہیں ہے۔';

  @override
  String get transferQrScanHint => 'Hoosat سیڈ یا نجی کلید اسکین کریں۔';

  @override
  String get unconfirmed => 'غیر تصدیق شدہ';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'غیر تصدیق شدہ';

  @override
  String get unlock => 'غیر مقفل کریں۔';

  @override
  String get unlockBiometrics => 'بٹوا کو غیر مقفل کرنے کے لیے تصدیق کریں۔';

  @override
  String get unlockPin => 'بٹوا کو غیر مقفل کرنے کے لیے پن درج کریں۔';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'پتہ دیکھیں';

  @override
  String get viewTransaction => 'لین دین دیکھیں';

  @override
  String get walletAddresses => 'بٹوے کے پتے';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'بٹوے کا نام';

  @override
  String get walletNameDescription => 'اپنے بٹوے کے لیے ایک نام درج کریں۔';

  @override
  String get walletNameHint => 'بٹوے کا نام';

  @override
  String get walletSetupAddressDiscovery => 'ایڈریس ڈسکوری چل رہا ہے۔';

  @override
  String get walletSetupMessage => 'بٹوا لگانا';

  @override
  String get walletsTitle => 'بٹوے';

  @override
  String get warning => 'وارننگ';

  @override
  String welcomeMessage(String version) {
    return 'خوش آمدید!یہ \n\n  Hoosat Mobile کا ورژن $version ہے - Hoosat کے لیے موبائل والیٹ';
  }

  @override
  String get welcomeText =>
      'Hoosat Mobile میں خوش آمدید۔ شروع کرنے کے لیے، آپ ایک نیا پرس بنا سکتے ہیں یا پہلے سے موجود کو درآمد کر سکتے ہیں۔';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutes',
      one: '1 minute',
    );
    return 'کے بعد $_temp0';
  }

  @override
  String get yes => 'جی ہاں';

  @override
  String get yesButton => 'جی ہاں';

  @override
  String get yesUppercase => 'جی ہاں';

  @override
  String get nodeNotSyncedException => 'نوڈ مطابقت پذیر نہیں ہے';

  @override
  String get nodeNoUTXOIndexException => 'نوڈ میں UTXO انڈیکس نہیں ہے';

  @override
  String get nodeSecureConnection => 'محفوظ کنکشن';

  @override
  String get hoosatUriInvalid => 'Invalid Hoosat URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'آپ کے پاس بہت سے چھوٹے غیر خرچ شدہ آؤٹ پٹس (UTXO) ہیں۔ یکجائی انہیں کم، بڑے UTXO میں ضم کر دے گی تاکہ آئندہ بھیجنا تیز ہو اور ممکنہ طور پر کم فیس درکار ہو۔ اس سے ایک یا زیادہ ٹرانزیکشنز بنتی ہیں اور نیٹ ورک فیس لاگو ہوتی ہے۔';

  @override
  String get compoundUtxosDescription => 'Combine multiple UTXOs into one';

  @override
  String get compoundUtxosConfirmation => 'Compound transactions?';

  @override
  String get compoundingUtxos => 'Compounding transactions';

  @override
  String get compoundingMessage => 'Please wait...';

  @override
  String get compoundSuccess => 'Compound successful';

  @override
  String get compoundFailure => 'Failed to compound transactions';

  @override
  String get fundsStillConfirmingTitle => 'فنڈز کی تصدیق ابھی جاری ہے';

  @override
  String get fundsStillConfirmingBody =>
      'اس اکاؤنٹ کے کچھ فنڈز حال ہی میں موصول ہوئے ہیں اور ابھی بھیجے نہیں جا سکتے — نیٹ ورک پہلے مختصر پختگی کا وقت مانگتا ہے، عموماً چند منٹ۔ آپ انتظار کر کے دوبارہ کوشش کر سکتے ہیں، یا پختہ فنڈز والے کسی دوسرے اکاؤنٹ سے بھیج سکتے ہیں۔';

  @override
  String get fundsStillConfirmingSwitchAccount => 'اکاؤنٹ تبدیل کریں';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => 'مرکزی میں جمع کریں';

  @override
  String get moveToMainDescription =>
      'باقی تمام پتوں کا بیلنس اپنے مرکزی پتے پر منتقل کریں';

  @override
  String get moveToMainConfirmation => 'سب کچھ مرکزی میں منتقل کریں؟';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'یہ $count دوسرے پتوں سے $amount $symbol آپ کے مرکزی پتے پر منتقل کرے گا۔ ایک یا زیادہ ٹرانزیکشنز بنیں گی اور نیٹ ورک فیس لگے گی۔';
  }

  @override
  String get moveToMainNothingToMove =>
      'تمام پتوں کا بیلنس پہلے سے مرکزی میں ہے';

  @override
  String get movingToMain => 'مرکزی میں جمع کیا جا رہا ہے';

  @override
  String get moveToMainSuccess => 'مرکزی میں منتقلی کامیاب رہی';

  @override
  String get moveToMainFailure => 'مرکزی میں منتقلی ناکام رہی';

  @override
  String get moveToMainUppercased => 'منتقل کریں';

  @override
  String get manageAccounts => 'اکاؤنٹس';

  @override
  String get manageAccountsDescription =>
      'نام والے پتے شامل کریں اور ان کا انتظام کریں';

  @override
  String get mainAccountLabel => 'مرکزی';

  @override
  String get archiveAction => 'آرکائیو کریں';

  @override
  String get restoreAction => 'بحال کریں';

  @override
  String get archivedAccountsHeader => 'آرکائیو شدہ';

  @override
  String get noAdditionalAccountsYet => 'ابھی کوئی اضافی اکاؤنٹ نہیں';

  @override
  String get renameAccount => 'اکاؤنٹ کا نام تبدیل کریں';

  @override
  String get accountLabelHint => 'اکاؤنٹ کا نام';

  @override
  String get saveUppercased => 'محفوظ کریں';

  @override
  String get addUppercased => 'شامل کریں';

  @override
  String get sendFromLabel => 'از';

  @override
  String get sendFromAny => 'کوئی بھی';

  @override
  String get home => 'ہوم';

  @override
  String get activity => 'سرگرمی';

  @override
  String get totalBalance => 'کل بیلنس';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'ابھی خرچ کرنے کے قابل $spendable · ابھی آ رہا ہے $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'جو سکے ابھی آ رہے ہیں وہ آپ کے ہیں اور جلد خرچ کیے جا سکیں گے۔';

  @override
  String homeArrivingReadyIn(String time) {
    return 'جو سکے ابھی آ رہے ہیں انہیں $time میں خرچ کیا جا سکے گا۔';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'ابھی خرچ کرنے کے قابل $amount۔ باقی $time میں خرچ کیا جا سکے گا۔';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'ابھی خرچ کرنے کے قابل $amount۔ باقی ابھی آ رہا ہے۔';
  }

  @override
  String get txTagWaiting => 'قبولیت کا انتظار ہے';

  @override
  String get txTagStatusUnknown => 'حیثیت نامعلوم';

  @override
  String get txTagNotAccepted => 'قبول نہیں ہوا';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'تصدیق ہو رہی ہے $n / $total';
  }

  @override
  String get submittedTo => 'یہاں جمع کرایا گیا';

  @override
  String get testConnection => 'کنکشن ٹیسٹ کریں';

  @override
  String get accountsOtherWalletHeader =>
      'دوسرے بٹوے سے محفوظ کردہ (صرف دیکھنے کے لیے)';

  @override
  String get accountsOtherWalletNote =>
      'یہ بٹوا انہیں خرچ نہیں کر سکتا، اس لیے یہ اس کے کل میں شمار نہیں ہوتے۔ انہیں استعمال کرنے کے لیے وہ بٹوا کھولیں جس سے یہ تعلق رکھتے ہیں۔';

  @override
  String get noActivityTitle => 'ابھی کوئی سرگرمی نہیں';

  @override
  String get txTypeSent => 'بھیجا گیا';

  @override
  String get txTypeReceived => 'موصول ہوا';

  @override
  String get txTypeThisWallet => 'بٹوے کے اندر';

  @override
  String get txTypeMerged => 'ضم شدہ سکے';

  @override
  String get noActivityMessage =>
      'جب آپ HTN بھیجیں یا وصول کریں گے تو یہاں نظر آئے گا۔';

  @override
  String get seeAll => 'سب دیکھیں';

  @override
  String get show => 'دکھائیں';

  @override
  String get myAccounts => 'میرے اکاؤنٹس';

  @override
  String homeGreeting(String walletName) {
    return 'ہیلو، $walletName';
  }

  @override
  String get balance => 'Balance';

  @override
  String get maxSend => 'Max Send';

  @override
  String get compoundUppercased => 'COMPOUND';

  @override
  String get closeUppercased => 'CLOSE';

  @override
  String get scanMoreAddresses => 'Scan For More Addresses';

  @override
  String get addressDiscovery => 'Address Discovery';

  @override
  String get scanningTitle => 'Scanning';

  @override
  String get scanningDescription => 'Scanning for new addresses...';

  @override
  String get scanMore => 'SCAN MORE';

  @override
  String get scanFailedMessage => 'Scan failed, please try again later';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Current';

  @override
  String get scannedIndex => 'Scanned';

  @override
  String get newIndex => 'New';

  @override
  String get addressFilterDialogTitle => 'Address Filter';

  @override
  String get addressFilterDialogOptionAllAddresses => 'View All Addresses';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'View Addresses With Balance';

  @override
  String get importOption24WordsTitle => 'Import 24 Word Secret Phrase';

  @override
  String get importOption24WordsDescription =>
      'Compatible with Cli Wallet and Ledger';

  @override
  String get importOption12WordsTitle => 'Import 12 Word Secret Phrase';

  @override
  String get importOption12WordsDescription =>
      'Compatible with Web Wallet and KDX';

  @override
  String get importOptionStandardWalletTitle => 'معیاری بٹوا درآمد کریں';

  @override
  String get importOptionStandardWalletDescription =>
      'معیاری ڈیریویشن والے 12 یا 24 الفاظ کے بٹوے، اختیاری BIP39 پاس فریز کے ساتھ';

  @override
  String get importOptionLegacyWalletTitle => 'پرانا بٹوا درآمد کریں';

  @override
  String get importOptionLegacyWalletDescription =>
      'پرانی ڈیریویشن والے 12 الفاظ کے بٹوے، پرانے Web Wallet اور KDX کے ساتھ ہم آہنگ';

  @override
  String get importOptionKpubTitle => 'Import Watch Only Wallet';

  @override
  String get importOptionKpubDescription =>
      'Monitor the balance and transactions of a wallet using an extended public key';

  @override
  String get importKpub => 'Import Watch Only Wallet';

  @override
  String get importKpubHint => 'Please enter your extended public key.';

  @override
  String get importKpubClipboardError =>
      'Clipboard content is not a valid extended public key';

  @override
  String get importKpubQrCodeError =>
      'QR code does not contain a valid extended public key';

  @override
  String get importKpubInvalidMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get receiveAddressListEmpty => 'Receive address list is empty';

  @override
  String get changeAddressListEmpty => 'Change address list is empty';

  @override
  String get hintAddressListEmpty =>
      'Check address filter from the top right corner';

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
  String get changeAddressModeTitle => 'بقایا رقم کے پتے کا رویہ';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'ہر پتہ اپنا بیلنس رکھتا ہے اور بقایا رقم وہیں رہتی ہے';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'ہر بار نیا پتہ استعمال ہوتا ہے (نجی، بیلنس بکھر جاتا ہے)';

  @override
  String get changeAddressModeDialogTitle => 'بقایا رقم کے پتے کا رویہ';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'ہر پتے پر بیلنس رکھیں';

  @override
  String get changeAddressModeDialogOptionPrivate => 'نجی';

  @override
  String get requestPasswordHeader => 'پاس ورڈ مانگیں';

  @override
  String get requestPasswordAtLaunch => 'شروع کرتے وقت';

  @override
  String get requestPasswordWhenLocked => 'لاک ہونے پر';

  @override
  String get requestPasswordWhenSigning => 'دستخط کرتے وقت';

  @override
  String get importWalletAdvancedOptions => 'جدید اختیارات';

  @override
  String get bip39Passphrase => 'BIP39 پاس فریز';

  @override
  String get bip39PassphraseWarning =>
      'نوٹ: یہ بٹوے کا پاس ورڈ نہیں ہے؛ مختلف BIP39 پاس فریز مختلف بٹوے کھولتے ہیں۔';

  @override
  String get bip39PassphraseEnter => 'پاس فریز درج کریں';

  @override
  String get bip39PassphraseConfirm => 'پاس فریز کی تصدیق کریں';

  @override
  String get bip39PassphraseMismatch => 'پاس فریز مماثل نہیں ہیں!';

  @override
  String get bip39PassphraseNote => 'BIP39 پاس فریز والا بٹوا۔';

  @override
  String get feePriorityHint => 'ترجیحی فیس درج کریں';

  @override
  String get feeBaseUppercase => 'بنیادی فیس';

  @override
  String get feePriorityUppsercase => 'ترجیحی فیس';

  @override
  String get feeUpdateAddressError => 'منزل کا پتہ پہچانا نہیں جا سکا';

  @override
  String get feeUpdateRebuildError => 'ٹرانزیکشن دوبارہ نہیں بنائی جا سکی';

  @override
  String get feeUpdateRebuildError2 =>
      'نئی فیس کے ساتھ ٹرانزیکشن دوبارہ نہیں بنائی جا سکی';

  @override
  String get feeUpdateError => 'فیس اپ ڈیٹ نہیں ہو سکی';

  @override
  String get feeUpdate => 'فیس اپ ڈیٹ کریں';

  @override
  String get feeUpdateTitle => 'فیس اپ ڈیٹ ہو رہی ہے';

  @override
  String get feeSheetRecommendedPriority => 'تجویز کردہ ترجیحی فیسیں';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'نئی ترجیحی فیس کم از کم $amount $symbol ہونی چاہیے';
  }

  @override
  String get txPending => 'زیر التواء';

  @override
  String get txPendingMessage => 'یہ ٹرانزیکشن زیر التواء ہے';

  @override
  String get txPendingTitle => 'زیر التواء ٹرانزیکشن';

  @override
  String get txPendingContent => 'mempool میں زیر التواء ٹرانزیکشنز ہیں۔';

  @override
  String get txPendingActionUpdateFee => 'ٹرانزیکشن فیس اپ ڈیٹ کریں';

  @override
  String get txPendingActionRbf => 'فیس کے ذریعے تبدیل کریں (RBF)';

  @override
  String get txInMempool => 'mempool میں';

  @override
  String get utxoSelectionTitle => 'UTXO منتخب کریں';

  @override
  String get utxoSelectionHint => 'براہ کرم مزید UTXO منتخب کریں';

  @override
  String get quantumSafeBadge => 'کوانٹم سے محفوظ';

  @override
  String get receiveQuantumNote =>
      'اس پتے میں سیکیورٹی کی اضافی تہہ ہے۔ کچھ والٹس اور ایکسچینجز ابھی اس پر نہیں بھیج سکتے۔ اگر کوئی ادائیگی نہ جائے تو اس کی جگہ معیاری پتہ استعمال کریں۔';

  @override
  String get receiveUseStandard => 'اس کی جگہ معیاری پتہ استعمال کریں';

  @override
  String get receiveUseQuantum => 'کوانٹم سے محفوظ پتہ استعمال کریں';

  @override
  String get receiveStandardWarning =>
      'معیاری پتہ ہر جگہ کام کرتا ہے، لیکن اس میں سیکیورٹی کی اضافی تہہ نہیں ہوتی۔ یہاں موصول ہونے والے سکے آپ کے اپ گریڈ کرنے تک معیاری پتے پر ہی رہتے ہیں۔';

  @override
  String get upgradeQuantumTitle => 'اپنے والٹ میں اضافی سیکیورٹی شامل کریں';

  @override
  String get upgradeQuantumCardText =>
      'اپنے سکوں کو سیکیورٹی کی اضافی تہہ دیں۔ بس ایک ٹیپ، باقی کام ایپ کر دے گی۔';

  @override
  String get upgradeQuantumButton => 'اپ گریڈ';

  @override
  String get upgradeQuantumContinue => 'جاری رکھیں';

  @override
  String get upgradeQuantumStop => 'روکیں';

  @override
  String get upgradeQuantumExplain =>
      'کوانٹم سے محفوظ پتے آپ کے سکوں میں سیکیورٹی کی اضافی تہہ شامل کرتے ہیں۔ اپ گریڈ کرنے سے آپ کے سکے آپ کے معیاری پتوں سے آپ کے اپنے کوانٹم سے محفوظ پتے پر منتقل ہو جاتے ہیں۔ یہ اختیاری ہے، اور پورے وقت آپ کے سکوں پر کنٹرول آپ ہی کا رہتا ہے۔';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'ہر منتقل کیے گئے سکے پر نیٹ ورک کی معمولی فیس لگتی ہے (تقریباً 0.0001 $symbol)۔';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'اس میں کئی منٹ لگ سکتے ہیں۔ ایپ کھلی رکھیں۔';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return 'معیاری پتوں پر $count سکے ($amount $symbol)';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return 'آپ کے کوانٹم سے محفوظ پتے پر $count سکے';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'آپ کے تمام سکوں میں سیکیورٹی کی اضافی تہہ ہے۔';

  @override
  String get upgradeQuantumDone =>
      'ہو گیا۔ اب آپ کے سکوں میں سیکیورٹی کی اضافی تہہ ہے۔';

  @override
  String get upgradeQuantumMoreOptions => 'مزید اختیارات';

  @override
  String get upgradeQuantumAmountLabel =>
      'صرف تقریباً اتنی رقم اپ گریڈ کریں (اختیاری)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'یہ والٹ ایک اضافی خفیہ لفظ (پاس فریز) استعمال کرتا ہے، اس لیے اس کے لیے کوانٹم سے محفوظ اپ گریڈ دستیاب نہیں: دوسرے Hoosat والٹس ان سکوں کو نہیں کھول سکیں گے۔ آپ کے سکے محفوظ ہیں اور والٹ پہلے کی طرح کام کرتا ہے۔ اضافی سیکیورٹی شامل کرنے کے لیے نیا والٹ بنائیں اور اپنے سکے اس میں بھیجیں۔';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'یہ صرف دیکھنے والا والٹ ہے، اس لیے اسے اپ گریڈ نہیں کیا جا سکتا۔';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'اس پرانی قسم کے والٹ کو اپ گریڈ نہیں کیا جا سکتا۔ اضافی سیکیورٹی شامل کرنے کے لیے نیا والٹ بنائیں اور اپنے سکے اس میں بھیجیں۔';

  @override
  String get upgradeQuantumSetupFailed =>
      'آپ کے اضافی سیکیورٹی کے پتے تیار نہیں ہو سکے۔ کوئی سکہ منتقل نہیں ہوا۔ براہ کرم اپنا کنکشن چیک کریں اور ایک منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get standardFirstTitle => 'پہلے معیاری پتے دکھائیں';

  @override
  String get standardFirstOn =>
      'آن۔ وصول کریں اسکرینیں معیاری پتے کے ساتھ کھلتی ہیں۔ کوانٹم سے محفوظ پتے دستیاب رہتے ہیں، اور آپ کسی بھی وقت تبدیل کر سکتے ہیں۔';

  @override
  String get standardFirstOff =>
      'آف۔ وصول کریں اسکرینیں کوانٹم سے محفوظ پتے کے ساتھ کھلتی ہیں، اور معیاری پتے پر جانے کے لیے ایک سوئچ ہوتا ہے۔';

  @override
  String get upgradeQuantumNoDestination =>
      'یہ معلوم نہیں ہو سکا کہ آپ کے سکے کہاں منتقل کرنے ہیں۔ کوئی سکہ منتقل نہیں ہوا۔ براہ کرم یہ ونڈو بند کریں اور ایک منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$total میں سے $left سکے منتقل ہونا باقی ہیں';
  }

  @override
  String get walletSetupQuantum => 'کوانٹم سے محفوظ پتے سیٹ اپ ہو رہے ہیں…';

  @override
  String get newStandardWalletAdvanced => 'ایڈوانسڈ: معیاری والٹ بنائیں';

  @override
  String get newStandardWalletNote =>
      'معیاری والٹ میں سیکیورٹی کی اضافی تہہ نہیں ہوتی۔ آپ اسے کسی بھی وقت اپ گریڈ کر سکتے ہیں۔';

  @override
  String get upgradeQuantumAccountsNote =>
      'آپ کا ہر اکاؤنٹ اسی نام کے کوانٹم سے محفوظ اکاؤنٹ میں منتقل ہو جاتا ہے۔';

  @override
  String get upgradeQuantumChooseCoins =>
      'منتخب کریں کون سے سکے اپ گریڈ کرنے ہیں';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count سکے منتخب کیے گئے';
  }

  @override
  String get scopeMainStandard => 'مرکزی (معیاری)';

  @override
  String get scopeMainQuantum => 'مرکزی (کوانٹم سے محفوظ)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (معیاری)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (کوانٹم سے محفوظ)';
  }

  @override
  String get accountsTabQuantum => 'کوانٹم سے محفوظ';

  @override
  String get accountsTabStandard => 'معیاری';

  @override
  String get accountsQuantumIntro =>
      'ان اکاؤنٹس میں سیکیورٹی کی اضافی تہہ ہے (کوانٹم سے محفوظ پتے)۔';

  @override
  String get accountsStandardIntro =>
      'یہ اکاؤنٹس معیاری پتے استعمال کرتے ہیں۔ سیکیورٹی کی اضافی تہہ کے لیے آپ انہیں اپ گریڈ کر سکتے ہیں۔';

  @override
  String get accountsUpgradeStandard => 'کوانٹم سے محفوظ میں اپ گریڈ کریں';

  @override
  String get accountsQuantumNotReady =>
      'اس والٹ میں ابھی کوانٹم سے محفوظ پتے نہیں ہیں۔';

  @override
  String get upgradeQuantumReadyNothing =>
      'آپ کے کوانٹم سے محفوظ پتے تیار ہیں۔ منتقل کرنے کے لیے کچھ نہیں تھا۔';
}
