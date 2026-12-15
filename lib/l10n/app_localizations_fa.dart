// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get account => 'حساب کاربری';

  @override
  String get accounts => 'حساب ها';

  @override
  String get ackBackedUp =>
      'آیا مطمئن هستید که از عبارت مخفی خود بکاپ گرفته اید؟';

  @override
  String get add => 'اضافه کردن';

  @override
  String get addAccount => 'اضافه کردن حساب کاربری';

  @override
  String get addContact => 'اضافه کردن مخاطب';

  @override
  String get addNode => 'اضافه کردن گره یا نود';

  @override
  String get addNodeFailed => 'ناموفق در اضافه کردن گره کسپا';

  @override
  String addNodeFailedMessage(String error) {
    return 'ناموفق: $error';
  }

  @override
  String get addNodeSuccess => 'گره با موفقیت اضافه شد';

  @override
  String get addingNodeMessage => 'لطفا تا زمان دسترسی به گره شکیبا باشید';

  @override
  String get addingNodeTitle => 'در حال اضافه کردن گره';

  @override
  String get address => 'آدرس';

  @override
  String get addressCopied => 'آدرس کپی شد';

  @override
  String get addressCopiedFailed => 'آدرس کپی نشد';

  @override
  String get addressHint => 'آدرس را وارد کنید';

  @override
  String get addressMising => 'لطفا یک آدرس را وارد کنید';

  @override
  String get addressShare => 'به اشتراک گذاری آدرس';

  @override
  String get hoosatUriCopied => 'Hoosat URI کپی شد';

  @override
  String get hoosatUriCopyFailed => 'Hoosat URI کپی نشد';

  @override
  String get advancedHeader => 'پیشرفته';

  @override
  String get amount => 'مقدار';

  @override
  String amountConfirm(String amount, String coin) {
    return 'مقدار $amount $coin';
  }

  @override
  String get amountMissing => 'لطفا مقدار را وارد کنید';

  @override
  String get amountZero => 'مقدار نمی تواند صفر باشد';

  @override
  String get areYouSure => 'آیا مطمئن هستید؟';

  @override
  String get authBiometricMessage => 'هویت سنجی برای اضافه کردن کیف پول';

  @override
  String get authMethod => 'روش هویت سنجی';

  @override
  String get authPinMessage => 'برای اضافه کردن کیف پول، پین را وارد کنید';

  @override
  String get autoLockHeader => 'قفل خودکار';

  @override
  String get available => 'در دسترس';

  @override
  String get back => 'بازگشت';

  @override
  String get backupConfirmButton => 'من آن را بکاپ گرفته ام';

  @override
  String get backupSecretPhrase => 'بکاپ گرفتن از عبارت مخفی';

  @override
  String get missingSecretPhrase => 'عبارت مخفی موجود نیست';

  @override
  String get biometricsMethod => 'بیومتریک';

  @override
  String get blockExplorer => 'کاوشگر بلاک';

  @override
  String get cancel => 'لغو';

  @override
  String get change => 'تغییر';

  @override
  String get changeAddress => 'تغییر آدرس';

  @override
  String get changeAddressCopied => 'تغییر آدرس کپی شد';

  @override
  String get changeIndex => 'تغییر شاخص';

  @override
  String changeIndexParam(String addressIndex) {
    return 'تغییر $addressIndex';
  }

  @override
  String get checkCameraPermission => 'لطفا مجوزهای دوربین را بررسی کنید';

  @override
  String get clipboardEmpty => 'کلیپ بورد خالی است';

  @override
  String get close => 'بستن';

  @override
  String get confirm => 'تایید';

  @override
  String get confirmPasswordHint => 'کلمه عبور را تایید کنید';

  @override
  String confirmations(String confirmations) {
    return '$confirmations تاییدیه ها';
  }

  @override
  String get confirmed => 'تایید شد';

  @override
  String get confirmedMaturing => 'تأیید شده · در حال بلوغ';

  @override
  String get confirming => 'در حال تایید';

  @override
  String contactAdded(String contactName) {
    return '$contactName به مخاطبین اضافه شد';
  }

  @override
  String contactAddressCopied(String address) {
    return 'آدرس $address کپی شد';
  }

  @override
  String get contactExists => 'مخاطب از قبل وجود دارد';

  @override
  String get contactHeader => 'مخاطب';

  @override
  String get contactInvalid => 'نام مخاطب نامعتبر است';

  @override
  String get contactNameHint => 'یک نام وارد کنید @';

  @override
  String get contactNameMissing => 'یک نام برای این مخاطب انتخاب کنید';

  @override
  String contactRemoved(String contactName) {
    return '$contactName از مخاطبین حذف شده است!';
  }

  @override
  String get contactsHeader => 'مخاطبین';

  @override
  String get contactsImportErr => 'وارد کردن مخاطبین انجام نشد';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'مخاطبین $noContacts با موفقیت وارد شدند';
  }

  @override
  String get copied => 'کپی شد';

  @override
  String get copy => 'کپی';

  @override
  String get copyAddress => 'کپی کردن آدرس';

  @override
  String get copyErrorButton => 'کپی کردن خطا';

  @override
  String get createAPasswordHeader => 'کلمه عبور بسازید.';

  @override
  String get createPasswordFirstParagraph =>
      'برای افزودن امنیت بیشتر به کیف پول خود، می توانید کلمه عبور ایجاد کنید.';

  @override
  String get createPasswordHint => 'کلمه عبور بسازید';

  @override
  String get createPasswordSecondParagraph =>
      'رمز عبور اختیاری است و کیف پول شما در هر صورت با پین یا بیومتریک شما محافظت می شود.';

  @override
  String get createPasswordSheetHeader => 'ایجاد';

  @override
  String get currency => 'واحد پول';

  @override
  String get currencyPoweredBy => 'ارائه شده توسط CoinGecko';

  @override
  String get defaultAccountName => 'آدرس 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'دریافت $addressIndex';
  }

  @override
  String get defaultWalletName => 'کیف پول من';

  @override
  String get disablePasswordSheetHeader => 'غیرفعال';

  @override
  String get disablePasswordSuccess => 'کلمه عبور غیرفعال شده است';

  @override
  String get disableWalletPassword => 'غیرفعال کردن کلمه عبور کیف پول';

  @override
  String get doContinue => 'ادامه';

  @override
  String get donate => 'اهدا';

  @override
  String get donateTo => 'اهدا به';

  @override
  String get dontShowAgain => 'دیگر نشان نده';

  @override
  String get emptyCardIntroUtxos =>
      'این برگه UTXO ها است. همه UTXO های کیف پول شما در اینجا ظاهر می شوند';

  @override
  String get emptyResult => 'بدون نتیجه';

  @override
  String get emptyWalletName => 'نام کیف پول نمی تواند خالی باشد';

  @override
  String get encryptionFailedError => 'رمز عبور کیف پول تنظیم نشد';

  @override
  String get enterAddress => 'آدرس را وارد کنید';

  @override
  String get enterAmount => 'مقدار را وارد کنید';

  @override
  String get enterFiatValue => 'مقدار فیات را وارد کنید';

  @override
  String get enterNote => 'یادداشت را وارد کنید';

  @override
  String get enterPasswordHint => 'کلمه عبور خود را وارد کنید';

  @override
  String get errorMessageCopied => 'پیام خطا در کلیپ بورد کپی شد';

  @override
  String get exampleCardIntro =>
      'این برگه تراکنش هاست. پس از ارسال یا دریافت، تراکنش در اینجا نمایش داده خواهد شد.';

  @override
  String get export => 'صدور';

  @override
  String get fee => 'کارمزد';

  @override
  String feeConfirm(String amount, String coin) {
    return 'کارمزد $amount $coin';
  }

  @override
  String get feeTitle => 'هزینه';

  @override
  String get fetchingTransactions => 'در حال دریافت تراکنش ها';

  @override
  String get fingerprintSeedBackup => 'هویت سنجی برای بکاپ گیری عبارت مخفی';

  @override
  String get goBackButton => 'بازگشت';

  @override
  String get gotItButton => 'فهمیدم!';

  @override
  String get import => 'وارد کردن';

  @override
  String get importSecretPhrase => 'وارد کردن عبارت مخفی';

  @override
  String get importSecretPhraseHint =>
      'لطفا عبارت مخفی 24 کلمه ای خود را در زیر وارد کنید.';

  @override
  String get importSecretPhraseHintCombo =>
      'لطفا عبارت مخفی 12 یا 24 کلمه ای خود را در زیر وارد کنید.';

  @override
  String get importSecretPhraseHintLegacy =>
      'لطفا عبارت مخفی 12 کلمه ای خود را در زیر وارد کنید.';

  @override
  String get importWallet => 'وارد کردن کیف پول';

  @override
  String get importWalletDescription =>
      'لطفاً یکی از گزینه های زیر را انتخاب کنید.';

  @override
  String get instantly => 'فورا';

  @override
  String get insufficientBalance => 'موجودی ناکافی';

  @override
  String get insufficientBalanceDetails =>
      'شما HTN کافی برای این تراکنش ندارید';

  @override
  String get invalidAddress => 'آدرس وارد شده نامعتبر بود';

  @override
  String get invalidAmount => 'مقدار نامعتبر';

  @override
  String get invalidChecksumMessage =>
      'لطفا عبارت مخفی خود را بررسی نمایید\nکه درست وارد شده است!';

  @override
  String get invalidKpubMessage =>
      'لطفاً بررسی کنید که کلید عمومی توسعه یافته شما به درستی وارد شده باشد!';

  @override
  String get invalidDestinationAddress => 'آدرس مقصد نامعتبر';

  @override
  String get invalidPassword => 'کلمه عبور نامعتبر';

  @override
  String get hoosatDevFund => 'صندوق توسعه دهندگان Hoosat';

  @override
  String get hoosatMobile => 'کیف پول Hoosat Mobile';

  @override
  String get language => 'زبان';

  @override
  String get loadingTransactions => 'در حال بارگیری تراکنش ها...';

  @override
  String get lockAppSetting => 'هویت سنجی در موقع راه اندازی';

  @override
  String get locked => 'قفل شده';

  @override
  String get loggingOutMessage => 'در حال خروج از سیستم...';

  @override
  String get logout => 'خروج';

  @override
  String get logoutDialogContent =>
      'آیا مطمئن هستید که می خواهید از این کیف پول خارج شوید؟';

  @override
  String get logoutOrSwitchWallet => 'خروج از سیستم / تغییر کیف پول';

  @override
  String get manage => 'مدیریت';

  @override
  String get manualEntry => 'ورود دستی';

  @override
  String get networkHeader => 'شبکه';

  @override
  String get newAddress => 'آدرس جدید';

  @override
  String get newWallet => 'کیف پول جدید';

  @override
  String get nextButton => 'بعدی';

  @override
  String get no => 'خیر';

  @override
  String get noContactsExport => 'هیچ مخاطبی برای صدور موجود نیست';

  @override
  String get noContactsImport => 'هیچ مخاطب جدیدی برای ورود، وجود ندارد';

  @override
  String get noQrCodeFound => 'هیچ QR کدی یافت نشد';

  @override
  String get noSkipButton => 'خیر، رد شو';

  @override
  String get noUppercase => 'خیر';

  @override
  String get nodeAddress => 'نود Hoosat';

  @override
  String get nodeDeleteMessage => 'آیا مطمئن هستید که می خواهید حذف کنید؟';

  @override
  String get nodeDeleteTitle => 'پیکربندی نود Hoosat حذف شود؟';

  @override
  String get nodeNameEmpty => 'نام نود نمی تواند خالی باشد';

  @override
  String get nodeNameHint => 'نام نود را وارد کنید';

  @override
  String get nodeUrlHint => 'آدرس نود را وارد کنید';

  @override
  String get nodeUrlInvalid => 'آدرس نود نامعتبر است';

  @override
  String get nodesSheetTitle => 'نودهای Hoosat';

  @override
  String get off => 'خاموش';

  @override
  String get on => 'روشن';

  @override
  String get paperWallet => 'کیف پول کاغذی';

  @override
  String get passwordBlank => 'کلمه عبور نمی تواند خالی باشد';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'برای باز کردن این کیف پول نیازی به کلمه عبور نخواهید داشت.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'این کلمه عبور برای باز کردن این کیف پول مورد نیاز خواهد بود.';

  @override
  String get passwordsDontMatch => 'کلمه های عبور مطابقت ندارند';

  @override
  String get pasteMnemonicError => 'محتوای کلیپ بورد، عبارت مخفی معتبر نیست';

  @override
  String get pending => 'در حال انتظار';

  @override
  String get pinConfirmError => 'پین ها مطابقت ندارند';

  @override
  String get pinConfirmTitle => 'پین خود را تایید کنید';

  @override
  String get pinCreateTitle => 'یک پین 6 رقمی ایجاد کنید';

  @override
  String get pinEnterTitle => 'پین را وارد کنید';

  @override
  String get pinInvalid => 'پین اشتباه وارد شده است';

  @override
  String get pinMethod => 'پین';

  @override
  String get pinSeedBackup => 'پین را برای بکاپ گیری عبارت مخفی وارد کنید';

  @override
  String get preferences => 'سلایق';

  @override
  String get privacyPolicy => 'سیاست حفظ حریم خصوصی';

  @override
  String get qrInvalidAddress => 'QR کد حاوی آدرس معتبری نیست';

  @override
  String get qrInvalidSeed => 'QR کدها شامل seed یا کلید خصوصی معتبر نمی باشد';

  @override
  String get qrMnemonicError => 'QR کدها شامل عبارت مخفی معتبر نمی باشد';

  @override
  String get receive => 'دریافت';

  @override
  String get receiveAddress => 'آدرس دریافتی';

  @override
  String get receiveAddressCopied => 'آدرس دریافتی کپی شد';

  @override
  String get receiveIndex => 'شاخص دریافتی';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'دریافت $addressIndex';
  }

  @override
  String get received => 'دریافت شد';

  @override
  String get removeContact => 'حذف مخاطب';

  @override
  String removeContactConfirmation(String contactName) {
    return 'آیا از حذف $contactName مطمئن هستید؟';
  }

  @override
  String get removeWalletAction => 'حذف کیف پول';

  @override
  String get removeWalletBiometricsMessage => 'هویت سنجی برای حذف کیف پول';

  @override
  String get removeWalletDetail =>
      'حذف این کیف پول عبارت مخفی و تمام داده های مربوط به کیف پول را از این دستگاه حذف می کند. اگر عبارت مخفی بکاپ گیری نشود، دیگر هرگز نمی توانید به ارزهای خود مجددا دسترسی پیدا کنید.';

  @override
  String get removeWalletPinMessage => 'جهت حذف کیف پول، پین را وارد کنید';

  @override
  String get removeWalletReassurance =>
      'تا زمانی که از عبارت مخفی بکاپ تهیه کرده باشید، نگران هیچ چیزی در این خصوص نباشید.';

  @override
  String get requireAPasswordToOpenHeader =>
      'آیا برای باز کردن این کیف پول به کلمه عبور نیاز دارید؟';

  @override
  String get restartSetupButton => 'راه اندازی مجدد';

  @override
  String get scanQrCode => 'اسکن QR کد';

  @override
  String get scanQrCodeError => 'عدم موفقیت در تفکیک QR کد';

  @override
  String get scanFromImage => 'اسکن از تصویر';

  @override
  String get toggleFlash => 'روشن/خاموش کردن چراغ قوه';

  @override
  String get riskDisclosureHeader => 'پیش از شروع';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet یک کیف پول غیرامانی (non-custodial) است. عبارت مخفی و کلیدهای خصوصی شما فقط روی همین دستگاه ساخته و ذخیره می‌شوند — ما هرگز آن‌ها را نمی‌بینیم، روی هیچ سروری ذخیره نمی‌کنیم و نمی‌توانیم برای شما بازیابی کنیم.';

  @override
  String get riskDisclosureWarning =>
      'اگر عبارت مخفی خود را گم کنید، بازنشانی رمز عبوری وجود ندارد و هیچ تیم پشتیبانی نمی‌تواند دارایی شما را بازگرداند. مسئولیت نگهداری امن آن فقط بر عهده خود شماست.';

  @override
  String get riskDisclosureAccept => 'متوجه شدم، ادامه';

  @override
  String get secretInfo =>
      'در صفحه بعدی، عبارت مخفی خود را خواهید دید. این کلمه عبور شما برای دسترسی به ارزهای شما است. بسیار ضروری است که از آن بکاپ تهیه کنید و هرگز آن را با کسی به اشتراک نگذارید.';

  @override
  String get secretInfoHeader => 'ابتدا ایمنی!';

  @override
  String get secretPhrase => 'عبارت مخفی';

  @override
  String get verifyBackupTitle => 'تأیید پشتیبان';

  @override
  String get verifyBackupInstruction =>
      'برای هر جایگاه کلمهٔ درست را انتخاب کنید تا تأیید شود که عبارت مخفی خود را ذخیره کرده‌اید.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'کلمهٔ شمارهٔ $index چیست؟';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'کاملاً درست نیست. پشتیبان خود را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get secretPhrase12Words => '12 کلمه';

  @override
  String get secretPhrase24Words => '24 کلمه';

  @override
  String get secretWarning =>
      'اگر دستگاه خود را گم کنید یا برنامه را حذف کنید، به عبارت مخفی خود برای بازیابی ارزهای خود نیاز دارید!';

  @override
  String get securityHeader => 'امنیت';

  @override
  String get securitySettingsBiometrics =>
      'برای دسترسی به تنظیمات امنیتی احراز هویت کنید';

  @override
  String get securitySettingsPin =>
      'برای دسترسی به تنظیمات امنیتی پین را وارد کنید';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'امضای پیام';

  @override
  String get signMessageCopySignature => 'کپی امضا';

  @override
  String get signMessageDescription =>
      'پیامی را با یکی از آدرس‌های کیف پول خود امضا کنید';

  @override
  String get signMessageHint => 'پیامی برای امضا وارد کنید';

  @override
  String get signMessageSignatureCopied => 'امضا کپی شد';

  @override
  String get signMessageSigned => 'پیام امضا شد';

  @override
  String get signMessageTooLong => 'پیام بیش از حد طولانی است';

  @override
  String get seedInvalid => 'Seed نامعتبر است';

  @override
  String get nodeUnreachable =>
      'دسترسی به نود شما ممکن نیست. ممکن است موجودی‌ها قدیمی باشند.';

  @override
  String get nodeUnreachableRetry => 'تلاش دوباره';

  @override
  String get send => 'ارسال';

  @override
  String get sendConfirm => 'ارسال';

  @override
  String get sendError => 'خطایی پیش آمد. لطفا مجددا تلاش کنید';

  @override
  String get sendNote => 'یادداشت';

  @override
  String get sendToAddressTitle => 'به';

  @override
  String get sendTxProgressDescription => 'لطفا تا ارسال تراکنش، شکیبا باشید';

  @override
  String get sendTxProgressTitle => 'در حال ارسال تراکنش';

  @override
  String get sending => 'ارسال';

  @override
  String get sent => 'ارسال شد';

  @override
  String get sentTo => 'ارسال به';

  @override
  String get setPassword => 'تنظیم کلمه ورود';

  @override
  String get setPasswordSuccess => 'کلمه عبور کیف پول تنظیم شد';

  @override
  String get setWalletPassword => 'تنظیم کلمه عبور کیف پول';

  @override
  String get settingsHeader => 'تنظیمات';

  @override
  String get settingsTransfer => 'بارگزاری از کیف پول کاغذی';

  @override
  String get setupFailedMessage => 'خطایی پیش آمد';

  @override
  String get shareHoosatMobile => 'اشتراک گذاری Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'بررسی کیف پول Hoosat Mobile';

  @override
  String get shareHoosatMobileText =>
      'بررسی Hoosat Mobile - کیف پول موبایلی Hoosat\nوبسایت - hoosatworld.net';

  @override
  String get somethingWentWrong => 'خطایی پیش آمد';

  @override
  String get systemDefault => 'پیش فرض سیستم';

  @override
  String get tapToHide => 'برای پنهان کردن، لمس کنید';

  @override
  String get tapToReveal => 'برای آشکار کردن، لمس کنید';

  @override
  String get themeDark => 'تم تاریک';

  @override
  String get themeHeader => 'تم';

  @override
  String get themeLight => 'تم روشن';

  @override
  String get toggleTheme => 'تغییر پوسته';

  @override
  String get thisWallet => '#این کیف پول';

  @override
  String get to => 'به';

  @override
  String get toAddress => 'به آدرس';

  @override
  String get tooManyFailedAttempts => 'تلاش های ناموفق فراوان برای گشودن قفل .';

  @override
  String get totalValue => 'ارزش کل';

  @override
  String get transactionId => 'شناسه تراکنش';

  @override
  String get transactionsUppercase => 'تراکنش ها';

  @override
  String get transfer => 'انتقال';

  @override
  String get transferClose => 'هر جایی را لمس کنید تا پنجره بسته شود.';

  @override
  String transferComplete(String amount) {
    return 'تعداد $amount HTN با موفقیت به کیف پول Hoosat Mobile شما منتقل شد.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'کیف پولی با موجودی $amount HTN شناسایی شد.';
  }

  @override
  String get transferConfirmInfoSecond => 'برای تایید انتقال وجه، لمس کنید.\n';

  @override
  String get transferConfirmInfoThird =>
      'انتقال ممکن است چند ثانیه طول بکشد تا تکمیل شود.';

  @override
  String get transferError =>
      'در حین انتقال خطایی رخ داده است. لطفا بعدا مجددا تلاش کنید.';

  @override
  String get transferHeader => 'انتقال وجه';

  @override
  String transferIntro(String button) {
    return 'این فرآیند وجوه را از کیف پول کاغذی به کیف پول Hoosat Mobile شما منتقل خواهد کرد.\n\nبرای شروع، \"$button\" را لمس کنید.';
  }

  @override
  String get transferLoading => 'در حال انتقال';

  @override
  String get transferManualHint => 'لطفا seed زیر را وارد کنید.';

  @override
  String get transferNoFunds => 'این seed شامل هیچ HTN نمی باشد';

  @override
  String get transferQrScanError => 'این QR کد شامل هیچ seed معتبری نیست.';

  @override
  String get transferQrScanHint => 'اسکن Hoosat\nseed یا کلید خصوصی';

  @override
  String get unconfirmed => 'تایید نشده';

  @override
  String get notAccepted => 'قابل قبول نیست';

  @override
  String get accepted => 'پذیرفته شد';

  @override
  String get unknown => 'نامعلوم';

  @override
  String get unlock => 'گشودن قفل';

  @override
  String get unlockBiometrics => 'هویت سنجی برای گشودن قفل کیف پول';

  @override
  String get unlockPin => 'برای گشودن قفل کیف پول، پین را وارد کنید';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'نمایش آدرس';

  @override
  String get viewTransaction => 'نمایش تراکنش';

  @override
  String get walletAddresses => 'آدرس های کیف پول';

  @override
  String get walletAddress => 'آدرس کیف پول';

  @override
  String get walletName => 'نام کیف پول';

  @override
  String get walletNameDescription => 'یک نام برای کیف پول خود انتخاب کنید';

  @override
  String get walletNameHint => 'نام کیف پول';

  @override
  String get walletSetupAddressDiscovery => 'در حال پیداکردن آدرس';

  @override
  String get walletSetupMessage => 'راه اندازی کیف پول';

  @override
  String get walletsTitle => 'کیف پول ها';

  @override
  String get warning => 'هشدار';

  @override
  String welcomeMessage(String version) {
    return 'خوش آمدید!\n\nاین نسخه شماره $version Hoosat Mobile است - کیف پول موبایلی Hoosat';
  }

  @override
  String get welcomeText =>
      'به Hoosat Mobile خوش آمدید. برای شروع، می توانید یک کیف پول جدید بسازید یا کیف پول موجود را وارد کنید.';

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
    return 'بعد از $_temp0';
  }

  @override
  String get yes => 'بله';

  @override
  String get yesButton => 'بله';

  @override
  String get yesUppercase => 'بله';

  @override
  String get nodeNotSyncedException => 'نود همگام سازی نمی شود';

  @override
  String get nodeNoUTXOIndexException => 'نود شاخص UTXO ندارد';

  @override
  String get nodeSecureConnection => 'ارتباط امن';

  @override
  String get hoosatUriInvalid =>
      ' Hoosat URI یا شناسه منبع یکپارچه Hoosat نامعتبر است';

  @override
  String get compoundUtxos => 'ترکیب تراکنش ها';

  @override
  String get compoundRequired => 'ترکیب مورد نیاز';

  @override
  String get compoundRequiredDescription =>
      'مبلغ تراکنش به تعداد زیادی UTXO نیاز دارد. ترکیب کردن، تعداد UTXO ها را کاهش می دهد.';

  @override
  String get compoundUtxosDescription => 'چندین UTXO را یکی و ترکیب کن';

  @override
  String get compoundUtxosConfirmation => 'تراکنش ها ترکیب شوند؟';

  @override
  String get compoundingUtxos => 'ترکیب تراکنش ها';

  @override
  String get compoundingMessage => 'لطفا صبر کنید...';

  @override
  String get compoundSuccess => 'ترکیب موفق بود';

  @override
  String get compoundFailure => 'ترکیب تراکنش ها ناموفق بود';

  @override
  String get fundsStillConfirmingTitle => 'وجوه هنوز در حال تأیید هستند';

  @override
  String get fundsStillConfirmingBody =>
      'بخشی از وجوه این حساب به‌تازگی دریافت شده و هنوز قابل ارسال نیست — شبکه ابتدا یک مدت کوتاه بلوغ می‌خواهد که معمولاً چند دقیقه است. می‌توانید صبر کنید و دوباره تلاش کنید، یا از حساب دیگری که وجوه بالغ دارد ارسال کنید.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'تغییر حساب';

  @override
  String get compoundTooFewUtxos => 'حداقل دو UTXO مورد نیاز است';

  @override
  String get moveToMain => 'جمع‌آوری در اصلی';

  @override
  String get moveToMainDescription =>
      'موجودی همهٔ آدرس‌های دیگر را به آدرس اصلی خود منتقل کنید';

  @override
  String get moveToMainConfirmation => 'همه چیز به اصلی منتقل شود؟';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'این کار $amount $symbol را از $count آدرس دیگر به آدرس اصلی شما منتقل می‌کند. یک یا چند تراکنش ایجاد می‌شود و کارمزد شبکه دریافت می‌شود.';
  }

  @override
  String get moveToMainNothingToMove =>
      'موجودی همهٔ آدرس‌ها هم‌اکنون در اصلی است';

  @override
  String get movingToMain => 'در حال جمع‌آوری در اصلی';

  @override
  String get moveToMainSuccess => 'انتقال به اصلی موفق بود';

  @override
  String get moveToMainFailure => 'انتقال به اصلی ناموفق بود';

  @override
  String get moveToMainUppercased => 'انتقال';

  @override
  String get manageAccounts => 'حساب‌ها';

  @override
  String get manageAccountsDescription =>
      'آدرس‌های نام‌دار را اضافه و مدیریت کنید';

  @override
  String get mainAccountLabel => 'اصلی';

  @override
  String get archiveAction => 'بایگانی';

  @override
  String get restoreAction => 'بازیابی';

  @override
  String get archivedAccountsHeader => 'بایگانی‌شده';

  @override
  String get noAdditionalAccountsYet => 'هنوز حساب اضافه‌ای وجود ندارد';

  @override
  String get renameAccount => 'تغییر نام حساب';

  @override
  String get accountLabelHint => 'نام حساب';

  @override
  String get saveUppercased => 'ذخیره';

  @override
  String get addUppercased => 'افزودن';

  @override
  String get sendFromLabel => 'از';

  @override
  String get sendFromAny => 'هر حساب';

  @override
  String get home => 'خانه';

  @override
  String get activity => 'فعالیت';

  @override
  String get totalBalance => 'موجودی کل';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'قابل خرج‌کردن اکنون $spendable · هنوز در راه $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'سکه‌هایی که هنوز در راه‌اند متعلق به شما هستند و به‌زودی قابل خرج‌کردن می‌شوند.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'سکه‌هایی که هنوز در راه‌اند تا $time دیگر قابل خرج‌کردن می‌شوند.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'قابل خرج‌کردن اکنون $amount. بقیه تا $time دیگر قابل خرج‌کردن می‌شود.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'قابل خرج‌کردن اکنون $amount. بقیه هنوز در راه است.';
  }

  @override
  String get txTagWaiting => 'در انتظار پذیرش';

  @override
  String get txTagStatusUnknown => 'وضعیت نامشخص';

  @override
  String get txTagNotAccepted => 'پذیرفته نشد';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'در حال تأیید $n / $total';
  }

  @override
  String get submittedTo => 'ارسال شده به';

  @override
  String get testConnection => 'آزمایش اتصال';

  @override
  String get accountsOtherWalletHeader =>
      'ذخیره‌شده از کیف پول دیگر (فقط مشاهده)';

  @override
  String get accountsOtherWalletNote =>
      'این کیف پول نمی‌تواند این‌ها را خرج کند، بنابراین در مجموع آن حساب نمی‌شوند. برای استفاده از آن‌ها، کیف پولی را که به آن تعلق دارند باز کنید.';

  @override
  String get noActivityTitle => 'هنوز فعالیتی نیست';

  @override
  String get txTypeSent => 'ارسال شد';

  @override
  String get txTypeReceived => 'دریافت شد';

  @override
  String get txTypeThisWallet => 'درون کیف پول';

  @override
  String get txTypeMerged => 'سکه‌های ادغام‌شده';

  @override
  String get noActivityMessage =>
      'وقتی HTN ارسال یا دریافت کنید، اینجا نمایش داده می‌شود.';

  @override
  String get seeAll => 'مشاهدهٔ همه';

  @override
  String get show => 'نمایش';

  @override
  String get myAccounts => 'حساب‌های من';

  @override
  String homeGreeting(String walletName) {
    return 'سلام، $walletName';
  }

  @override
  String get balance => 'موجودی';

  @override
  String get maxSend => 'حداکثر ارسال';

  @override
  String get compoundUppercased => 'ترکیب';

  @override
  String get closeUppercased => 'بستن';

  @override
  String get scanMoreAddresses => 'برای آدرس های بیشتر اسکن کنید';

  @override
  String get addressDiscovery => 'پیداکردن آدرس';

  @override
  String get scanningTitle => 'در حال اسکن';

  @override
  String get scanningDescription => 'در حال اسکن آدرس های جدید...';

  @override
  String get scanMore => 'اسکن بیشتر';

  @override
  String get scanFailedMessage =>
      'اسکن انجام نشد، لطفاً بعداً دوباره امتحان کنید';

  @override
  String get indexHeader => 'شاخص';

  @override
  String get currentIndex => 'جاری';

  @override
  String get scannedIndex => 'اسکن شد';

  @override
  String get newIndex => 'جدید';

  @override
  String get addressFilterDialogTitle => 'فیلتر آدرس';

  @override
  String get addressFilterDialogOptionAllAddresses => 'مشاهده همه آدرس ها';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'مشاهده آدرس ها با موجودی';

  @override
  String get importOption24WordsTitle => 'وارد کردن عبارت مخفی 24 کلمه ای ';

  @override
  String get importOption24WordsDescription => 'سازگار با کیف پول Cli و Ledger';

  @override
  String get importOption12WordsTitle => 'وارد کردن عبارت مخفی 12 کلمه ای';

  @override
  String get importOption12WordsDescription =>
      'سازگار با کیف پول KDX و Web Wallet';

  @override
  String get importOptionStandardWalletTitle => 'وارد کردن کیف پول استاندارد';

  @override
  String get importOptionStandardWalletDescription =>
      'کیف پول‌های 12 یا 24 کلمه‌ای با مشتق‌سازی استاندارد و عبارت عبور اختیاری BIP39';

  @override
  String get importOptionLegacyWalletTitle => 'وارد کردن کیف پول قدیمی';

  @override
  String get importOptionLegacyWalletDescription =>
      'کیف پول‌های 12 کلمه‌ای با مشتق‌سازی قدیمی، سازگار با Web Wallet قدیمی و KDX';

  @override
  String get importOptionKpubTitle => 'وارد کردن کیف پول Watch Only';

  @override
  String get importOptionKpubDescription =>
      'با استفاده از کلید عمومی توسعه یافته، موجودی و تراکنش های کیف پول را کنترل کنید';

  @override
  String get importKpub => 'وارد کردن کیف پول Watch Only';

  @override
  String get importKpubHint => 'لطفا کلید عمومی توسعه یافته خود را وارد کنید.';

  @override
  String get importKpubClipboardError =>
      'محتوای کلیپ بورد یک کلید عمومی توسعه یافته معتبر نیست';

  @override
  String get importKpubQrCodeError =>
      'کد QR حاوی یک کلید عمومی توسعه یافته معتبر نیست';

  @override
  String get importKpubInvalidMessage =>
      'لطفاً بررسی کنید که کلید عمومی توسعه یافته شما به درستی وارد شده باشد!';

  @override
  String get receiveAddressListEmpty => 'لیست آدرس دریافت خالی است';

  @override
  String get changeAddressListEmpty => 'لیست تغییر آدرس خالی است';

  @override
  String get hintAddressListEmpty =>
      'فیلتر آدرس را از گوشه بالا سمت راست بررسی کنید';

  @override
  String get invalidSecretPhrase => 'عبارت مخفی نامعتبر است';

  @override
  String get invalidSecretPhraseDetails =>
      'عبارت مخفی که وارد کردید دارای یک جمع کنترل نامعتبر است.';

  @override
  String get invalidSecretPhraseConfirmation =>
      'من به کاری که میکنم، واقف هستم ';

  @override
  String get contactSupport => 'تماس با پشتیبانی';

  @override
  String emailAction(String email) {
    return 'ایمیل $email';
  }

  @override
  String get noteLabel => 'یادداشت:';

  @override
  String get optionalLabel => '(اختیاری)';

  @override
  String get buyHoosatSubtitle => 'Via Topper توسط Uphold';

  @override
  String get buyHoosatTitle => 'خرید Hoosat';

  @override
  String get buyHoosatMessage => 'HTN\$ را سریع و آسان بخرید.';

  @override
  String get buyHoosatMessageSecondary =>
      'خدمات ارائه شده توسط Topper، تبدیل فیات به کریپتو Uphold';

  @override
  String get getStarted => 'شروع کنید';

  @override
  String get aboutTopperTitle => 'در مورد Topper';

  @override
  String get aboutTopperDescription =>
      'Topper by Uphold یک روش فیات به کریپتو با کاربری آسان است که به کاربران امکان می دهد با استفاده از کارت اعتباری/دبیت یا با یک حساب بانکی ارزهای دیجیتال خریداری کنند.';

  @override
  String get moreInfo => 'اطلاعات بیشتر';

  @override
  String get selectAddress => 'انتخاب آدرس';

  @override
  String get kpubTitle => 'کلید عمومی توسعه یافته';

  @override
  String get kpubAuth => 'نمایش کلید عمومی توسعه یافته';

  @override
  String get kpubDescription =>
      'کلید عمومی توسعه یافته می تواند برای وارد کردن کیف پول شما به عنوان کیف پول «صرفا رویت» استفاده شود.';

  @override
  String get copyKpub => 'کپی Kpub';

  @override
  String get kpubCopied => 'کلید عمومی توسعه یافته کپی شد';

  @override
  String get kpubCopyFailed => 'کلید عمومی توسعه یافته کپی نشد';

  @override
  String walletAddressesCopied(String addressType) {
    return 'آدرس های کیف پول $addressType در کلیپ بورد کپی شد';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'آدرس های کیف پول $addressType در کلیپ بورد کپی نشد';
  }

  @override
  String get txReport => 'گزارش معامله';

  @override
  String get txReportSubtitle => 'دریافت فایل CSV با سابقه تراکنش ها';

  @override
  String get txReportDetails =>
      'یک گزارش تراکنش در قالب CSV ایجاد کنید که شامل تمام تاریخچه تراکنش های کیف پول است.';

  @override
  String get txReportOptionIgnoreCompound => 'تراکنش های مرکب را نادیده بگیرید';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'تراکنش های ارسال شده به خود را نادیده بگیرید';

  @override
  String get txReportOptionRefreshTxs => 'تازه سازی تراکنش ها';

  @override
  String get txReportGenerate => 'ایجاد';

  @override
  String get txReportStatusRefreshing => 'در حال تازه سازی تراکنش ها';

  @override
  String get txReportStatusLoading => 'در حال بارگزاری تراکنش ها';

  @override
  String get txReportStatusReady => 'گزارش معامله آماده است!';

  @override
  String get txReportGetReport => 'گزارش گیری';

  @override
  String get txReportDate => 'تاریخ';

  @override
  String get txReportSentAmount => 'مقدار ارسالی';

  @override
  String get txReportSentCurrency => 'ارز ارسالی';

  @override
  String get txReportReceivedAmount => 'مقدار دریافتی';

  @override
  String get txReportReceivedCurrency => 'ارز دریافتی';

  @override
  String get txReportFeeAmount => 'مبلغ کارمزد';

  @override
  String get txReportFeeCurrency => 'ارز کارمزد';

  @override
  String get txReportLabel => 'برچسب';

  @override
  String get txReportDescription => 'توضیحات';

  @override
  String get txReportTxHash => 'هش تراکنش';

  @override
  String get txReportNote => 'یادداشت';

  @override
  String get txReportLabelCost => 'هزینه';

  @override
  String get txReportFeeForCompound => 'کارمزد تراکنش مرکب';

  @override
  String get txReportFeeForSelfSend => 'هزینه ارسال به آدرس های خود';

  @override
  String get txReportError => 'خطا در ایجاد گزارش';

  @override
  String txReportNoTxs(int numberOf) {
    return '$numberOf تراکنش پیدا شد.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs از $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'فیلتر تراکنش';

  @override
  String get txFilterDialogOptionAllTxs => 'نمایش تمامی تراکنش ها';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'پنهان کردن تراکنش های پذیرفته نشده Coinbase';

  @override
  String get changeAddressModeTitle => 'رفتار آدرس باقی‌مانده';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'هر آدرس موجودی خود را نگه می‌دارد و باقی‌مانده در همان‌جا می‌ماند';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'هر بار از یک آدرس جدید استفاده می‌شود (خصوصی، موجودی پخش می‌شود)';

  @override
  String get changeAddressModeDialogTitle => 'رفتار آدرس باقی‌مانده';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'نگه‌داشتن موجودی در هر آدرس';

  @override
  String get changeAddressModeDialogOptionPrivate => 'خصوصی';

  @override
  String get requestPasswordHeader => 'درخواست رمز عبور';

  @override
  String get requestPasswordAtLaunch => 'هنگام راه‌اندازی';

  @override
  String get requestPasswordWhenLocked => 'هنگام قفل بودن';

  @override
  String get requestPasswordWhenSigning => 'هنگام امضا';

  @override
  String get importWalletAdvancedOptions => 'گزینه‌های پیشرفته';

  @override
  String get bip39Passphrase => 'عبارت عبور BIP39';

  @override
  String get bip39PassphraseWarning =>
      'توجه: این رمز عبور کیف پول نیست؛ عبارت‌های عبور BIP39 متفاوت، کیف پول‌های متفاوتی را باز می‌کنند.';

  @override
  String get bip39PassphraseEnter => 'عبارت عبور را وارد کنید';

  @override
  String get bip39PassphraseConfirm => 'عبارت عبور را تأیید کنید';

  @override
  String get bip39PassphraseMismatch => 'عبارت‌های عبور مطابقت ندارند!';

  @override
  String get bip39PassphraseNote => 'کیف پول با عبارت عبور BIP39.';

  @override
  String get feePriorityHint => 'کارمزد اولویت را وارد کنید';

  @override
  String get feeBaseUppercase => 'کارمزد پایه';

  @override
  String get feePriorityUppsercase => 'کارمزد اولویت';

  @override
  String get feeUpdateAddressError => 'آدرس مقصد شناسایی نشد';

  @override
  String get feeUpdateRebuildError => 'بازسازی تراکنش ناموفق بود';

  @override
  String get feeUpdateRebuildError2 =>
      'بازسازی تراکنش با کارمزد جدید ناموفق بود';

  @override
  String get feeUpdateError => 'به‌روزرسانی کارمزد ناموفق بود';

  @override
  String get feeUpdate => 'به‌روزرسانی کارمزد';

  @override
  String get feeUpdateTitle => 'در حال به‌روزرسانی کارمزد';

  @override
  String get feeSheetRecommendedPriority => 'کارمزدهای اولویت پیشنهادی';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'کارمزد اولویت جدید باید دست‌کم $amount $symbol باشد';
  }

  @override
  String get txPending => 'در انتظار';

  @override
  String get txPendingMessage => 'این تراکنش در انتظار است';

  @override
  String get txPendingTitle => 'تراکنش در انتظار';

  @override
  String get txPendingContent => 'تراکنش‌های در انتظار در mempool وجود دارد.';

  @override
  String get txPendingActionUpdateFee => 'به‌روزرسانی کارمزد تراکنش';

  @override
  String get txPendingActionRbf => 'جایگزینی با کارمزد (RBF)';

  @override
  String get txInMempool => 'در mempool';

  @override
  String get utxoSelectionTitle => 'انتخاب UTXO';

  @override
  String get utxoSelectionHint => 'لطفاً UTXOهای بیشتری انتخاب کنید';

  @override
  String get quantumSafeBadge => 'ایمن در برابر کوانتوم';

  @override
  String get receiveQuantumNote =>
      'این آدرس لایهٔ امنیتی اضافه را دارد. برخی کیف‌پول‌ها و صرافی‌ها هنوز نمی‌توانند به آن ارسال کنند. اگر پرداختی انجام نشد، به‌جای آن از یک آدرس استاندارد استفاده کنید.';

  @override
  String get receiveUseStandard => 'به‌جای آن از آدرس استاندارد استفاده کن';

  @override
  String get receiveUseQuantum => 'از آدرس ایمن در برابر کوانتوم استفاده کن';

  @override
  String get receiveStandardWarning =>
      'آدرس استاندارد همه‌جا کار می‌کند، اما لایهٔ امنیتی اضافه را ندارد. سکه‌هایی که اینجا دریافت می‌کنید تا زمانی که ارتقا ندهید روی آدرس استاندارد می‌مانند.';

  @override
  String get upgradeQuantumTitle => 'امنیت بیشتری به کیف‌پولتان اضافه کنید';

  @override
  String get upgradeQuantumCardText =>
      'به سکه‌هایتان یک لایهٔ امنیتی اضافه بدهید. یک ضربه، و بقیه را برنامه انجام می‌دهد.';

  @override
  String get upgradeQuantumButton => 'ارتقا';

  @override
  String get upgradeQuantumContinue => 'ادامه';

  @override
  String get upgradeQuantumStop => 'توقف';

  @override
  String get upgradeQuantumExplain =>
      'آدرس‌های ایمن در برابر کوانتوم یک لایهٔ امنیتی اضافه به سکه‌هایتان می‌دهند. ارتقا، سکه‌های شما را از آدرس‌های استاندارد به آدرس ایمن در برابر کوانتوم خودتان منتقل می‌کند. این کار اختیاری است و در تمام مدت کنترل سکه‌هایتان با خودتان است.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'انتقال هر سکه کارمزد کوچکی دارد (حدود 0.0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'این کار ممکن است چند دقیقه طول بکشد. برنامه را باز نگه دارید.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count سکه ($amount $symbol) در آدرس‌های استاندارد';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count سکه در آدرس ایمن در برابر کوانتوم شما';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'همهٔ سکه‌های شما لایهٔ امنیتی اضافه را دارند.';

  @override
  String get upgradeQuantumDone =>
      'انجام شد. سکه‌های شما اکنون لایهٔ امنیتی اضافه را دارند.';

  @override
  String get upgradeQuantumMoreOptions => 'گزینه‌های بیشتر';

  @override
  String get upgradeQuantumAmountLabel =>
      'فقط حدود این مقدار را ارتقا بده (اختیاری)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'این کیف‌پول از یک کلمهٔ رمز اضافی (عبارت عبور) استفاده می‌کند، بنابراین ارتقای ایمن در برابر کوانتوم برای آن در دسترس نیست: سایر کیف‌پول‌های Hoosat نمی‌توانند آن سکه‌ها را باز کنند. سکه‌های شما امن هستند و کیف‌پول مثل قبل کار می‌کند. برای افزودن امنیت اضافه، یک کیف‌پول جدید بسازید و سکه‌هایتان را به آن بفرستید.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'این یک کیف‌پول فقط‌مشاهده است، بنابراین نمی‌توان آن را ارتقا داد.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'این نوع قدیمی‌تر کیف‌پول را نمی‌توان ارتقا داد. برای افزودن امنیت اضافه، یک کیف‌پول جدید بسازید و سکه‌هایتان را به آن بفرستید.';

  @override
  String get upgradeQuantumSetupFailed =>
      'آماده‌سازی آدرس‌های امنیت اضافه شما ممکن نشد. هیچ سکه‌ای جابه‌جا نشده است. لطفاً اتصال خود را بررسی کنید و یک دقیقه دیگر دوباره تلاش کنید.';

  @override
  String get standardFirstTitle => 'نمایش آدرس‌های استاندارد در ابتدا';

  @override
  String get standardFirstOn =>
      'روشن. صفحه‌های دریافت با یک آدرس استاندارد باز می‌شوند. آدرس‌های ایمن در برابر کوانتوم همچنان در دسترس‌اند و هر زمان می‌توانید تغییر دهید.';

  @override
  String get standardFirstOff =>
      'خاموش. صفحه‌های دریافت با آدرس ایمن در برابر کوانتوم باز می‌شوند و کلیدی برای رفتن به آدرس استاندارد دارند.';

  @override
  String get upgradeQuantumNoDestination =>
      'پیدا کردن مقصد انتقال سکه‌های شما ممکن نشد. هیچ سکه‌ای جابه‌جا نشده است. لطفاً این پنجره را ببندید و یک دقیقه دیگر دوباره تلاش کنید.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$left از $total سکه هنوز باید منتقل شود';
  }

  @override
  String get walletSetupQuantum =>
      'در حال راه‌اندازی آدرس‌های ایمن در برابر کوانتوم…';

  @override
  String get newStandardWalletAdvanced => 'پیشرفته: ساخت کیف‌پول استاندارد';

  @override
  String get newStandardWalletNote =>
      'کیف‌پول استاندارد لایهٔ امنیتی اضافه را ندارد. هر زمان بخواهید می‌توانید آن را ارتقا دهید.';

  @override
  String get upgradeQuantumAccountsNote =>
      'هر یک از حساب‌های شما به یک حساب ایمن در برابر کوانتوم با همان نام منتقل می‌شود.';

  @override
  String get upgradeQuantumChooseCoins =>
      'سکه‌های مورد نظر برای ارتقا را انتخاب کنید';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count سکه انتخاب شد';
  }

  @override
  String get scopeMainStandard => 'اصلی (استاندارد)';

  @override
  String get scopeMainQuantum => 'اصلی (ایمن در برابر کوانتوم)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (استاندارد)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (ایمن در برابر کوانتوم)';
  }

  @override
  String get accountsTabQuantum => 'ایمن در برابر کوانتوم';

  @override
  String get accountsTabStandard => 'استاندارد';

  @override
  String get accountsQuantumIntro =>
      'این حساب‌ها لایهٔ امنیتی اضافه را دارند (آدرس‌های ایمن در برابر کوانتوم).';

  @override
  String get accountsStandardIntro =>
      'این حساب‌ها از آدرس‌های استاندارد استفاده می‌کنند. می‌توانید آن‌ها را برای داشتن یک لایهٔ امنیتی اضافه ارتقا دهید.';

  @override
  String get accountsUpgradeStandard => 'ارتقا به ایمن در برابر کوانتوم';

  @override
  String get accountsQuantumNotReady =>
      'این کیف‌پول هنوز آدرس‌های ایمن در برابر کوانتوم خود را ندارد.';

  @override
  String get upgradeQuantumReadyNothing =>
      'آدرس‌های ایمن در برابر کوانتوم شما آماده‌اند. چیزی برای انتقال وجود نداشت.';
}
