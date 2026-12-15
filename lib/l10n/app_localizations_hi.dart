// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get account => 'खाता';

  @override
  String get accounts => 'खाते';

  @override
  String get ackBackedUp =>
      'क्या आप सुनिश्चित हैं कि आपने अपने गुप्त वाक्यांश या सीड का बैकअप ले लिया है?';

  @override
  String get add => 'जोड़ना';

  @override
  String get addAccount => 'खाता जोड़ो';

  @override
  String get addContact => 'संपर्क जोड़ें';

  @override
  String get addNode => 'नोड जोड़ें';

  @override
  String get addNodeFailed => 'कास्पा नोड जोड़ने में विफल';

  @override
  String addNodeFailedMessage(String error) {
    return 'असफल: $error';
  }

  @override
  String get addNodeSuccess => 'नोड सफलतापूर्वक जोड़ा गया';

  @override
  String get addingNodeMessage => 'कृपया नोड से संपर्क करते समय प्रतीक्षा करें';

  @override
  String get addingNodeTitle => 'नोड जोड़ना';

  @override
  String get address => 'एड्रेस';

  @override
  String get addressCopied => 'एड्रेस कॉपी हो गया है';

  @override
  String get addressCopiedFailed => 'एड्रेस कॉपी करने में विफल';

  @override
  String get addressHint => 'एड्रेस दर्ज करें';

  @override
  String get addressMising => 'कृपया एक एड्रेस डालें';

  @override
  String get addressShare => 'एड्रेस शेयर करें';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'विकसित';

  @override
  String get amount => 'मात्रा';

  @override
  String amountConfirm(String amount, String coin) {
    return 'राशि $coin $amount';
  }

  @override
  String get amountMissing => 'कृपया राशि दर्ज करें';

  @override
  String get amountZero => 'राशि शून्य नहीं हो सकती';

  @override
  String get areYouSure => 'क्या आप निश्चित है?';

  @override
  String get authBiometricMessage => 'वॉलेट जोड़ने के लिए प्रमाणित करें';

  @override
  String get authMethod => 'प्रमाणीकरण का तरीका';

  @override
  String get authPinMessage => 'वॉलेट जोड़ने के लिए पिन दर्ज करें';

  @override
  String get autoLockHeader => 'स्वचालित रूप से लॉक करें';

  @override
  String get available => 'उपलब्ध';

  @override
  String get back => 'वापस';

  @override
  String get backupConfirmButton => 'मैंने इसका बैकअप कर लिया है';

  @override
  String get backupSecretPhrase => 'गुप्त वाक्यांश बैकअप करें';

  @override
  String get missingSecretPhrase => 'गुप्त वाक्यांश गायब है';

  @override
  String get biometricsMethod => 'बॉयोमेट्रिक्स';

  @override
  String get blockExplorer => 'ब्लॉक एक्सप्लोरर';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get change => 'बदलाव';

  @override
  String get changeAddress => 'एड्रेस बदलाव करें';

  @override
  String get changeAddressCopied => 'एड्रेस बदलें कॉपी किया गया';

  @override
  String get changeIndex => 'सूचकांक बदलें';

  @override
  String changeIndexParam(String addressIndex) {
    return 'बदलें $addressIndex';
  }

  @override
  String get checkCameraPermission => 'कृपया कैमरे की अनुमति जांचें';

  @override
  String get clipboardEmpty => 'क्लिपबोर्ड खाली है';

  @override
  String get close => 'बंद करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get confirmPasswordHint => 'पासवर्ड की पुष्टि करें';

  @override
  String confirmations(String confirmations) {
    return '$confirmations पुष्टिकरण';
  }

  @override
  String get confirmed => 'पुष्टीकृत';

  @override
  String get confirmedMaturing => 'पुष्टीकृत · परिपक्व हो रहा है';

  @override
  String get confirming => 'इस बात की पुष्टि';

  @override
  String contactAdded(String contactName) {
    return '$contactName अब आपके सम्पर्को में है।';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address एड्रेस कॉपी किया गया';
  }

  @override
  String get contactExists => 'इस संपर्क का नाम पहले से मौजूद है';

  @override
  String get contactHeader => 'संपर्क ';

  @override
  String get contactInvalid => 'संपर्क के नाम में गलती है';

  @override
  String get contactNameHint => 'संपर्क का @नाम डालें';

  @override
  String get contactNameMissing => 'इस संपर्क के लिए एक नाम चुनें';

  @override
  String contactRemoved(String contactName) {
    return '$contactName का नाम संपर्कों में से हट दिया गया है!';
  }

  @override
  String get contactsHeader => 'संपर्क';

  @override
  String get contactsImportErr => 'संपर्क आयात नहीं हो सकें';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts संपर्क सफलतापूर्वक आयात हो गए हैं।';
  }

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get copy => 'कॉपी';

  @override
  String get copyAddress => 'एड्रेस कॉपी करें';

  @override
  String get copyErrorButton => 'कॉपी त्रुटि हो रहा है';

  @override
  String get createAPasswordHeader => 'एक पासवर्ड बनाएं।';

  @override
  String get createPasswordFirstParagraph =>
      'आप अपने वॉलेट में अतिरिक्त सुरक्षा जोड़ने के लिए एक पासवर्ड बना सकते हैं।';

  @override
  String get createPasswordHint => 'एक पासवर्ड बनाएं';

  @override
  String get createPasswordSecondParagraph =>
      'पासवर्ड वैकल्पिक है, और आपका वॉलेट आपके पिन या बायोमेट्रिक्स से सुरक्षित रहेगा ही।';

  @override
  String get createPasswordSheetHeader => 'बनाएं';

  @override
  String get currency => 'मुद्रा';

  @override
  String get currencyPoweredBy => 'कॉइनगेको द्वारा संचालित';

  @override
  String get defaultAccountName => 'एड्रेस 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'खाता $addressIndex';
  }

  @override
  String get defaultWalletName => 'मेरा वॉलेट';

  @override
  String get disablePasswordSheetHeader => 'अक्षम';

  @override
  String get disablePasswordSuccess => 'पासवर्ड अक्षम कर दिया गया है';

  @override
  String get disableWalletPassword => 'वॉलेट पासवर्ड अक्षम करें';

  @override
  String get doContinue => 'जारी रखना';

  @override
  String get donate => 'दान करे';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'दोबारा मत दिखाओ';

  @override
  String get emptyCardIntroUtxos =>
      'यह UTXOs टैब है। आपके बटुए में सभी UTXO यहां दिखाई देंगे';

  @override
  String get emptyResult => 'खाली परिणाम';

  @override
  String get emptyWalletName => 'वॉलेट नाम खाली नहीं हो सकता';

  @override
  String get encryptionFailedError => 'वॉलेट पासवर्ड सेट करने में विफल';

  @override
  String get enterAddress => 'एड्रेस दर्ज करें';

  @override
  String get enterAmount => 'राशि दर्ज करें';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'नोट दर्ज करें';

  @override
  String get enterPasswordHint => 'अपना पासवर्ड डालें';

  @override
  String get errorMessageCopied => 'त्रुटि संदेश क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get exampleCardIntro =>
      'यह लेन-देन टैब है। लेन-देन भेजने या प्राप्त करने के बाद, यह यहां दिखाई देगा।';

  @override
  String get export => 'निर्यात';

  @override
  String get fee => 'शुल्क';

  @override
  String feeConfirm(String amount, String coin) {
    return 'शुल्क  $coin $amount';
  }

  @override
  String get feeTitle => 'शुल्क';

  @override
  String get fetchingTransactions => 'लेन-देन लाया जा रहा है';

  @override
  String get fingerprintSeedBackup => 'बैकअप गुप्त वाक्यांश को प्रमाणित करें।';

  @override
  String get goBackButton => 'वापस जाये';

  @override
  String get gotItButton => 'समझ गया!';

  @override
  String get import => 'आयात';

  @override
  String get importSecretPhrase => 'गुप्त वाक्यांश आयात करें';

  @override
  String get importSecretPhraseHint =>
      'कृपया अपना 24-शब्द गुप्त वाक्यांश नीचे दर्ज करें। प्रत्येक शब्द को एक स्थान से अलग किया जाना चाहिए।';

  @override
  String get importSecretPhraseHintCombo =>
      'कृपया नीचे अपना 12 या 24 शब्दों का गुप्त वाक्यांश दर्ज करें।';

  @override
  String get importSecretPhraseHintLegacy =>
      'कृपया नीचे अपना 12 शब्दों का गुप्त वाक्यांश दर्ज करें।';

  @override
  String get importWallet => 'वॉलेट आयात हैं';

  @override
  String get importWalletDescription => 'कृपया नीचे से एक विकल्प चुनें.';

  @override
  String get instantly => 'तुरन्त';

  @override
  String get insufficientBalance => 'अपर्याप्त शेषराशि';

  @override
  String get insufficientBalanceDetails =>
      'आपके पास इस लेन-देन के लिए पर्याप्त HTN नहीं है';

  @override
  String get invalidAddress => 'गलत गंतव्य एड्रेस';

  @override
  String get invalidAmount => 'अवैध राशि';

  @override
  String get invalidChecksumMessage =>
      'कृपया जांचें कि आपका गुप्त वाक्यांश सही ढंग से दर्ज किया गया है!';

  @override
  String get invalidKpubMessage =>
      'कृपया जांचें कि आपकी विस्तारित पब्लिक की सही ढंग से दर्ज की गई है!';

  @override
  String get invalidDestinationAddress => 'अमान्य गंतव्य एड्रेस';

  @override
  String get invalidPassword => 'अवैध पासवर्ड';

  @override
  String get hoosatDevFund => 'Hoosat Dev कोष';

  @override
  String get hoosatMobile => 'कैस्पियम वॉलेट';

  @override
  String get language => 'भाषा';

  @override
  String get loadingTransactions => 'लेन-देन लोड हो रहे हैं...';

  @override
  String get lockAppSetting => 'लॉन्च पर प्रमाणित करें';

  @override
  String get locked => 'लॉक';

  @override
  String get loggingOutMessage => 'लॉग आउट कर रहा हूं...';

  @override
  String get logout => 'लॉगआउट करें';

  @override
  String get logoutDialogContent =>
      'क्या आप वाकई इस वॉलेट से लॉगआउट करना चाहते हैं?';

  @override
  String get logoutOrSwitchWallet => 'लॉगआउट / स्विच वॉलेट';

  @override
  String get manage => 'मैनेज';

  @override
  String get manualEntry => 'हस्त प्रविष्टि';

  @override
  String get networkHeader => 'नेटवर्क';

  @override
  String get newAddress => 'नया एड्रेस';

  @override
  String get newWallet => 'नया वॉलेट';

  @override
  String get nextButton => 'अगला';

  @override
  String get no => 'नहीं';

  @override
  String get noContactsExport => 'निर्यात करने के लिए कोई संपर्क नहीं हैं।';

  @override
  String get noContactsImport => 'आयात करने के लिए कोई संपर्क नहीं मिले।';

  @override
  String get noQrCodeFound => 'कोई QR कोड नहीं मिला';

  @override
  String get noSkipButton => 'नहीं, छोड़ें';

  @override
  String get noUppercase => 'नहीं';

  @override
  String get nodeAddress => 'Hoosat नोड';

  @override
  String get nodeDeleteMessage => 'क्या आप आश्वस्त है कि आपको डिलीट करना है?';

  @override
  String get nodeDeleteTitle => 'Hoosat नोड कॉन्फ़िग हटाएं?';

  @override
  String get nodeNameEmpty => 'नोड का नाम खाली नहीं हो सकता';

  @override
  String get nodeNameHint => 'नोड का नाम दर्ज करें';

  @override
  String get nodeUrlHint => 'नोड का URL दर्ज करें';

  @override
  String get nodeUrlInvalid => 'अमान्य नोड URL';

  @override
  String get nodesSheetTitle => 'Hoosat नोड्स';

  @override
  String get off => 'बंद';

  @override
  String get on => 'पर';

  @override
  String get paperWallet => 'पेपर वॉलेट';

  @override
  String get passwordBlank => 'पासवर्ड खाली नहीं हो सकता';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'अब आपको कैस्पियम खोलने के लिए पासवर्ड की जरूरत नहीं पड़ेगी।';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'कैस्पियम खोलने के लिए इस पासवर्ड की आवश्यकता होगी।';

  @override
  String get passwordsDontMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get pasteMnemonicError =>
      'क्लिपबोर्ड सामग्री मान्य गुप्त वाक्यांश नहीं है';

  @override
  String get pending => 'अपूर्ण';

  @override
  String get pinConfirmError => 'पिन एक दूसरे से नहीं मिल रहे';

  @override
  String get pinConfirmTitle => 'अपने पिन की पुष्टि करें';

  @override
  String get pinCreateTitle => 'एक 6 अंकों का पिन बनाएँ';

  @override
  String get pinEnterTitle => 'पिन दर्ज करें';

  @override
  String get pinInvalid => 'गलत पिन दर्ज किया गया';

  @override
  String get pinMethod => 'पिन';

  @override
  String get pinSeedBackup => 'वॉलेट के सीड को बैकअप  के लिए पिन दर्ज करें।';

  @override
  String get preferences => 'प्रेफरेन्सेस';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get qrInvalidAddress => 'QR कोड में मान्य गंतव्य नहीं है';

  @override
  String get qrInvalidSeed => 'QR कोड में वैध सीड या प्राइवेट की नहीं है';

  @override
  String get qrMnemonicError => 'QR में एक वैध गुप्त वाक्यांश नहीं है';

  @override
  String get receive => 'प्राप्त करें';

  @override
  String get receiveAddress => 'एड्रेस प्राप्त करें';

  @override
  String get receiveAddressCopied => 'प्राप्त पता कॉपी किया गया है';

  @override
  String get receiveIndex => 'सूचकांक प्राप्त करें';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'पाना  $addressIndex';
  }

  @override
  String get received => 'मिले ';

  @override
  String get removeContact => 'संपर्क हटाएं';

  @override
  String removeContactConfirmation(String contactName) {
    return 'क्या आप वाकई $contactName को संपर्कों में से मिटाना चाहतें हैं?';
  }

  @override
  String get removeWalletAction => 'बटुआ हटाओ';

  @override
  String get removeWalletBiometricsMessage =>
      'वॉलेट हटाने के लिए प्रमाणित करें';

  @override
  String get removeWalletDetail =>
      'इस वॉलेट को हटाने से इस डिवाइस से गुप्त वाक्यांश और वॉलेट से संबंधित सभी डेटा हट जाएगा। यदि गुप्त वाक्यांश का बैकअप नहीं लिया जाता है, तो आप कभी भी अपने फंड तक दोबारा नहीं पहुंच पाएंगे।';

  @override
  String get removeWalletPinMessage => 'वॉलेट निकालने के लिए पिन दर्ज करें';

  @override
  String get removeWalletReassurance =>
      'जब तक आपने गुप्त वाक्यांश का बैकअप लिया है तब तक आपको चिंता करने की कोई बात नहीं है।';

  @override
  String get requireAPasswordToOpenHeader =>
      'कैस्पियम खोलने के लिए पासवर्ड की आवश्यकता रखें?';

  @override
  String get restartSetupButton => 'सेटअप को पुनरारंभ करें';

  @override
  String get scanQrCode => 'क्यूआर कोड स्कैन करें';

  @override
  String get scanQrCodeError => 'QR कोड पार्स करने में विफल';

  @override
  String get scanFromImage => 'छवि से स्कैन करें';

  @override
  String get toggleFlash => 'टॉर्च चालू/बंद करें';

  @override
  String get riskDisclosureHeader => 'शुरू करने से पहले';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet एक नॉन-कस्टोडियल वॉलेट है। आपका गुप्त वाक्यांश और निजी कुंजियाँ केवल इसी डिवाइस पर बनती और संग्रहीत होती हैं — हम उन्हें कभी नहीं देखते, किसी सर्वर पर संग्रहीत नहीं करते और आपके लिए उन्हें पुनर्प्राप्त नहीं कर सकते।';

  @override
  String get riskDisclosureWarning =>
      'यदि आप अपना गुप्त वाक्यांश खो देते हैं, तो पासवर्ड रीसेट की कोई सुविधा नहीं है और कोई सहायता टीम आपके फंड वापस नहीं दिला सकती। इसे सुरक्षित रखने की पूरी ज़िम्मेदारी केवल आपकी है।';

  @override
  String get riskDisclosureAccept => 'मैं समझता/समझती हूँ, आगे बढ़ें';

  @override
  String get secretInfo =>
      'अगली स्क्रीन में, आप अपना गुप्त वाक्यांश देखेंगे। यह आपके फंड तक पहुंचने के लिए एक पासवर्ड है। यह महत्वपूर्ण है कि आप इसका बैकअप लें और इसे कभी किसी के साथ साझा न करें।';

  @override
  String get secretInfoHeader => 'सुरक्षा पहले!';

  @override
  String get secretPhrase => 'गुप्त वाक्यांश';

  @override
  String get verifyBackupTitle => 'अपना बैकअप सत्यापित करें';

  @override
  String get verifyBackupInstruction =>
      'यह पुष्टि करने के लिए कि आपने अपना गुप्त वाक्यांश सहेज लिया है, हर स्थान के लिए सही शब्द चुनें।';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'शब्द संख्या $index क्या है?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'यह पूरी तरह सही नहीं है। अपना बैकअप जाँचें और फिर से प्रयास करें।';

  @override
  String get secretPhrase12Words => '12 शब्द';

  @override
  String get secretPhrase24Words => '24 शब्द';

  @override
  String get secretWarning =>
      'यदि आप अपना उपकरण खो देते हैं या एप्लिकेशन को अनइंस्टॉल कर देते हैं, तो आपको अपने फंड को पुनर्प्राप्त करने के लिए अपने गुप्त वाक्यांश या सीड की आवश्यकता होगी!';

  @override
  String get securityHeader => 'सुरक्षा';

  @override
  String get securitySettingsBiometrics =>
      'सुरक्षा सेटिंग्स तक पहुँचने के लिए प्रमाणित करें';

  @override
  String get securitySettingsPin =>
      'सुरक्षा सेटिंग्स तक पहुँचने के लिए PIN दर्ज करें';

  @override
  String get seed => 'सीड';

  @override
  String get signMessage => 'संदेश पर हस्ताक्षर करें';

  @override
  String get signMessageCopySignature => 'हस्ताक्षर कॉपी करें';

  @override
  String get signMessageDescription =>
      'अपने वॉलेट के किसी एड्रेस से संदेश पर हस्ताक्षर करें';

  @override
  String get signMessageHint => 'हस्ताक्षर करने के लिए संदेश दर्ज करें';

  @override
  String get signMessageSignatureCopied => 'हस्ताक्षर कॉपी हो गया';

  @override
  String get signMessageSigned => 'संदेश पर हस्ताक्षर हो गया';

  @override
  String get signMessageTooLong => 'संदेश बहुत लंबा है';

  @override
  String get seedInvalid => 'सीड अमान्य है';

  @override
  String get nodeUnreachable =>
      'आपके नोड तक पहुँच नहीं हो पा रही है। बैलेंस पुराने हो सकते हैं।';

  @override
  String get nodeUnreachableRetry => 'पुनः प्रयास करें';

  @override
  String get send => 'भेजें';

  @override
  String get sendConfirm => 'भेजना';

  @override
  String get sendError => 'एक त्रुटि पाई गई। बाद में पुन: प्रयास करें।';

  @override
  String get sendNote => 'टिप्पणी';

  @override
  String get sendToAddressTitle => 'को';

  @override
  String get sendTxProgressDescription =>
      'लेन-देन भेजे जाने तक कृपया प्रतीक्षा करें';

  @override
  String get sendTxProgressTitle => 'लेन-देन भेज रहा है';

  @override
  String get sending => 'भेजा जा रहा है';

  @override
  String get sent => 'भेज दिया गया';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'पासवर्ड सेट करें';

  @override
  String get setPasswordSuccess => 'पासवर्ड सफलतापूर्वक सेट कर दिया गया है';

  @override
  String get setWalletPassword => 'वॉलेट पासवर्ड सेट करें';

  @override
  String get settingsHeader => 'सेटिंग्स';

  @override
  String get settingsTransfer => 'पेपर वॉलेट से लोड करें';

  @override
  String get setupFailedMessage => 'कुछ गलत हो गया';

  @override
  String get shareHoosatMobile => 'शेयर कैपियम';

  @override
  String get shareHoosatMobileSubject => 'कैस्पियम वॉलेट देखें';

  @override
  String get shareHoosatMobileText =>
      'कैस्पियम - कास्पा मोबाइल वॉलेट देखें।\nवेबसाइट - hoosatworld.net';

  @override
  String get somethingWentWrong => 'कुछ गलत हो गया';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get tapToHide => 'छिपाने के लिए दबाएँ';

  @override
  String get tapToReveal => 'प्रकट करने के लिए दबाएँ';

  @override
  String get themeDark => 'डार्क थीम';

  @override
  String get themeHeader => 'थीम';

  @override
  String get themeLight => 'लाइट थीम';

  @override
  String get toggleTheme => 'थीम बदलें';

  @override
  String get thisWallet => '#यह वॉलेट';

  @override
  String get to => 'के प्रति';

  @override
  String get toAddress => 'एड्रेस को';

  @override
  String get tooManyFailedAttempts => 'खोलने के बहुत से असफल प्रयास।';

  @override
  String get totalValue => 'कुल मूल्य';

  @override
  String get transactionId => 'लेन-देन ID';

  @override
  String get transactionsUppercase => 'लेनदेन';

  @override
  String get transfer => 'ट्रांसफर';

  @override
  String get transferClose => 'विंडो बंद करने के लिए कहीं भी टैप करें।';

  @override
  String transferComplete(String amount) {
    return '$amount HTN सफलतापूर्वक आपके कैपियम वॉलेट में स्थानांतरित कर दी गई है। \n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount कैपियम के बैलेंस वाले वॉलेट का पता चला है';
  }

  @override
  String get transferConfirmInfoSecond =>
      'फंड ट्रांसफर करने के लिए कन्फर्म दबाएँ \n';

  @override
  String get transferConfirmInfoThird =>
      'स्थानांतरण को पूरा होने में कई सेकंड लग सकते हैं।';

  @override
  String get transferError =>
      'लेन-देन के दौरान एक त्रुटि हुई है। कृपया बाद में पुन: प्रयास करें।';

  @override
  String get transferHeader => 'राशि का ट्रांसफर';

  @override
  String transferIntro(String button) {
    return 'यह प्रक्रिया एक पेपर वॉलेट से आपके कैपियम वॉलेट में फंड ट्रांसफर कर देगी। \n\nशुरू करने के लिए \"$button\" बटन को दबाएँ।';
  }

  @override
  String get transferLoading => 'ट्रांसफर हो रहा है';

  @override
  String get transferManualHint => 'कृपया नीचे सीड दर्ज करें।';

  @override
  String get transferNoFunds => 'इस सीड पर कोई HTN नहीं है';

  @override
  String get transferQrScanError => 'इस QR कोड में वैध सीड नहीं है।';

  @override
  String get transferQrScanHint => 'कैपियम का सीड \nया प्राइवेट की स्कैन करें';

  @override
  String get unconfirmed => 'अपुष्‍टीकृत';

  @override
  String get notAccepted => 'स्वीकार नहीं किया गया';

  @override
  String get accepted => 'स्वीकृत';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get unlock => 'खोले';

  @override
  String get unlockBiometrics => 'कैपियम अनलॉक करने के लिए प्रमाणित करें';

  @override
  String get unlockPin => 'कैपियम अनलॉक करने के लिए पिन दर्ज करें';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'एड्रेस देखें';

  @override
  String get viewTransaction => 'लेन-देन देखें';

  @override
  String get walletAddresses => 'वॉलेट एड्रेस';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'वॉलेट का नाम';

  @override
  String get walletNameDescription => 'अपने वॉलेट के लिए एक नाम दर्ज करें';

  @override
  String get walletNameHint => 'वॉलेट का नाम';

  @override
  String get walletSetupAddressDiscovery => 'रनिंग एड्रेस डिस्कवरी';

  @override
  String get walletSetupMessage => 'वॉलेट स्थापित करना';

  @override
  String get walletsTitle => 'वॉलेट';

  @override
  String get warning => 'चेतावनी !';

  @override
  String welcomeMessage(String version) {
    return 'स्वागत है!\n\nयह कस्पियम का संस्करण $version है - कस्पा के लिए मोबाइल वॉलेट';
  }

  @override
  String get welcomeText =>
      'कैपियम में आपका स्वागत है। आगे बढ़ने के लिए, आप एक नया वॉलेट बना सकते हैं या एक मौजूदा वॉलेट को आयात कर सकते हैं।';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString मिनट',
      one: '1 मिनट',
    );
    return '$_temp0 के बाद';
  }

  @override
  String get yes => 'हाँ';

  @override
  String get yesButton => 'हाँ';

  @override
  String get yesUppercase => 'हाँ';

  @override
  String get nodeNotSyncedException => 'नोड सिंक नहीं हुआ है';

  @override
  String get nodeNoUTXOIndexException => 'नोड में UTXO इंडेक्स नहीं है';

  @override
  String get nodeSecureConnection => 'सुरक्षित संयोजन';

  @override
  String get hoosatUriInvalid => 'अमान्य Hoosat URI';

  @override
  String get compoundUtxos => 'यौगिक लेनदेन';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'आपके पास कई छोटे अप्रयुक्त आउटपुट (UTXO) हैं। समेकन उन्हें कम, बड़े UTXO में मिला देगा ताकि भविष्य में भेजना तेज हो और संभवतः कम शुल्क लगे। इससे एक या अधिक लेनदेन बनेंगे और नेटवर्क शुल्क लगेगा।';

  @override
  String get compoundUtxosDescription => 'एकाधिक UTXOs को एक में संयोजित करें';

  @override
  String get compoundUtxosConfirmation => 'मिश्रित लेनदेन?';

  @override
  String get compoundingUtxos => 'शेष राशि के साथ एड्रेस देखें';

  @override
  String get compoundingMessage => 'कृपया प्रतीक्षा करें...';

  @override
  String get compoundSuccess => 'यौगिक सफल';

  @override
  String get compoundFailure => 'लेन-देन संयोजित करने में विफल';

  @override
  String get fundsStillConfirmingTitle => 'फंड की पुष्टि अभी जारी है';

  @override
  String get fundsStillConfirmingBody =>
      'इस खाते के कुछ फंड हाल ही में प्राप्त हुए हैं और अभी भेजे नहीं जा सकते — नेटवर्क को पहले थोड़े परिपक्वता समय की आवश्यकता होती है, आमतौर पर कुछ मिनट। आप प्रतीक्षा करके फिर प्रयास कर सकते हैं, या परिपक्व फंड वाले किसी अन्य खाते से भेज सकते हैं।';

  @override
  String get fundsStillConfirmingSwitchAccount => 'खाता बदलें';

  @override
  String get compoundTooFewUtxos => 'कम से कम दो UTXOs की आवश्यकता है';

  @override
  String get moveToMain => 'मुख्य में एकत्र करें';

  @override
  String get moveToMainDescription =>
      'अन्य सभी एड्रेस का बैलेंस अपने मुख्य एड्रेस में भेजें';

  @override
  String get moveToMainConfirmation => 'सब कुछ मुख्य में भेजें?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'इससे $count अन्य एड्रेस से $amount $symbol आपके मुख्य एड्रेस में भेजे जाएँगे। एक या अधिक लेनदेन बनेंगे और नेटवर्क शुल्क लगेगा।';
  }

  @override
  String get moveToMainNothingToMove =>
      'सभी एड्रेस का बैलेंस पहले से मुख्य में है';

  @override
  String get movingToMain => 'मुख्य में एकत्र किया जा रहा है';

  @override
  String get moveToMainSuccess => 'मुख्य में भेजना सफल रहा';

  @override
  String get moveToMainFailure => 'मुख्य में भेजना विफल रहा';

  @override
  String get moveToMainUppercased => 'भेजें';

  @override
  String get manageAccounts => 'खाते';

  @override
  String get manageAccountsDescription =>
      'नामित एड्रेस जोड़ें और प्रबंधित करें';

  @override
  String get mainAccountLabel => 'मुख्य';

  @override
  String get archiveAction => 'संग्रहित करें';

  @override
  String get restoreAction => 'पुनर्स्थापित करें';

  @override
  String get archivedAccountsHeader => 'संग्रहीत';

  @override
  String get noAdditionalAccountsYet => 'अभी तक कोई अतिरिक्त खाता नहीं';

  @override
  String get renameAccount => 'खाते का नाम बदलें';

  @override
  String get accountLabelHint => 'खाते का नाम';

  @override
  String get saveUppercased => 'सहेजें';

  @override
  String get addUppercased => 'जोड़ें';

  @override
  String get sendFromLabel => 'से';

  @override
  String get sendFromAny => 'कोई भी';

  @override
  String get home => 'होम';

  @override
  String get activity => 'गतिविधि';

  @override
  String get totalBalance => 'कुल बैलेंस';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'अभी खर्च योग्य $spendable · अभी आ रहा है $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'जो कॉइन अभी आ रहे हैं वे आपके हैं और जल्द ही खर्च किए जा सकेंगे।';

  @override
  String homeArrivingReadyIn(String time) {
    return 'जो कॉइन अभी आ रहे हैं उन्हें $time में खर्च किया जा सकेगा।';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'अभी खर्च योग्य $amount। बाकी $time में खर्च किया जा सकेगा।';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'अभी खर्च योग्य $amount। बाकी अभी आ रहा है।';
  }

  @override
  String get txTagWaiting => 'स्वीकृति की प्रतीक्षा में';

  @override
  String get txTagStatusUnknown => 'स्थिति अज्ञात';

  @override
  String get txTagNotAccepted => 'स्वीकार नहीं हुआ';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'पुष्टि हो रही है $n / $total';
  }

  @override
  String get submittedTo => 'यहाँ सबमिट किया गया';

  @override
  String get testConnection => 'कनेक्शन जाँचें';

  @override
  String get accountsOtherWalletHeader =>
      'किसी अन्य वॉलेट से सहेजे गए (केवल देखने के लिए)';

  @override
  String get accountsOtherWalletNote =>
      'यह वॉलेट इन्हें खर्च नहीं कर सकता, इसलिए ये इसके कुल में नहीं गिने जाते। इनका उपयोग करने के लिए वह वॉलेट खोलें जिससे ये संबंधित हैं।';

  @override
  String get noActivityTitle => 'अभी तक कोई गतिविधि नहीं';

  @override
  String get txTypeSent => 'भेजा गया';

  @override
  String get txTypeReceived => 'प्राप्त हुआ';

  @override
  String get txTypeThisWallet => 'वॉलेट के भीतर';

  @override
  String get txTypeMerged => 'मर्ज किए गए कॉइन';

  @override
  String get noActivityMessage =>
      'जब आप HTN भेजेंगे या प्राप्त करेंगे, वह यहाँ दिखेगा।';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get show => 'दिखाएँ';

  @override
  String get myAccounts => 'मेरे खाते';

  @override
  String homeGreeting(String walletName) {
    return 'नमस्ते, $walletName';
  }

  @override
  String get balance => 'बैलेंस';

  @override
  String get maxSend => 'अधिकतम भेजें';

  @override
  String get compoundUppercased => 'मिश्रण';

  @override
  String get closeUppercased => 'बंद करना';

  @override
  String get scanMoreAddresses => 'अधिक एड्रेस के लिए स्कैन करें';

  @override
  String get addressDiscovery => 'एड्रेस खोजे';

  @override
  String get scanningTitle => 'स्कैनिंग';

  @override
  String get scanningDescription => 'नए एड्रेस के लिए स्कैन किया जा रहा है...';

  @override
  String get scanMore => 'और अधिक स्कैन करें';

  @override
  String get scanFailedMessage =>
      'स्कैन विफल रहा, कृपया बाद में पुनः प्रयास करें';

  @override
  String get indexHeader => 'निर्देशिका';

  @override
  String get currentIndex => 'वर्तमान';

  @override
  String get scannedIndex => 'स्कैन किए गए';

  @override
  String get newIndex => 'नया';

  @override
  String get addressFilterDialogTitle => 'एड्रेस फ़िल्टर';

  @override
  String get addressFilterDialogOptionAllAddresses => 'सभी एड्रेस देखें';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'शेष राशि के साथ एड्रेस देखें';

  @override
  String get importOption24WordsTitle => '24 शब्द गुप्त वाक्यांश आयात करें';

  @override
  String get importOption24WordsDescription => 'CLI वॉलेट और लेजर के साथ संगत';

  @override
  String get importOption12WordsTitle => '12 शब्द गुप्त वाक्यांश आयात करें';

  @override
  String get importOption12WordsDescription => 'वेब वॉलेट और KDX के साथ संगत';

  @override
  String get importOptionStandardWalletTitle => 'मानक वॉलेट आयात करें';

  @override
  String get importOptionStandardWalletDescription =>
      'मानक डेरिवेशन वाले 12 या 24 शब्दों के वॉलेट, वैकल्पिक BIP39 पासफ़्रेज़ के साथ';

  @override
  String get importOptionLegacyWalletTitle => 'पुराना वॉलेट आयात करें';

  @override
  String get importOptionLegacyWalletDescription =>
      'पुराने डेरिवेशन वाले 12 शब्दों के वॉलेट, पुराने Web Wallet और KDX के साथ संगत';

  @override
  String get importOptionKpubTitle => 'केवल वाच वॉलेट आयात करें';

  @override
  String get importOptionKpubDescription =>
      'विस्तारित पब्लिक की का उपयोग करके वॉलेट के संतुलन और लेनदेन की निगरानी करें';

  @override
  String get importKpub => 'केवल वाच वॉलेट आयात करें';

  @override
  String get importKpubHint => 'कृपया अपनी विस्तारित पब्लिक की दर्ज करें।';

  @override
  String get importKpubClipboardError =>
      'क्लिपबोर्ड सामग्री वैध विस्तारित पब्लिक की नहीं है';

  @override
  String get importKpubQrCodeError =>
      'QR कोड में वैध विस्तारित पब्लिक की नहीं है';

  @override
  String get importKpubInvalidMessage =>
      'कृपया जांचें कि आपकी विस्तारित पब्लिक की सही ढंग से दर्ज की गई है!';

  @override
  String get receiveAddressListEmpty => 'प्राप्त एड्रेस सूची खाली है';

  @override
  String get changeAddressListEmpty => 'एड्रेस परिवर्तन सूची खाली है';

  @override
  String get hintAddressListEmpty => 'शीर्ष दाएं कोने से एड्रेस फ़िल्टर जांचें';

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
  String get changeAddressModeTitle => 'चेंज एड्रेस का व्यवहार';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'हर एड्रेस अपना बैलेंस रखता है, और चेंज वहीं रहता है';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'हर बार नया एड्रेस इस्तेमाल होता है (निजी, बैलेंस बँट जाता है)';

  @override
  String get changeAddressModeDialogTitle => 'चेंज एड्रेस का व्यवहार';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'हर एड्रेस पर बैलेंस रखें';

  @override
  String get changeAddressModeDialogOptionPrivate => 'निजी';

  @override
  String get requestPasswordHeader => 'पासवर्ड माँगें';

  @override
  String get requestPasswordAtLaunch => 'लॉन्च पर';

  @override
  String get requestPasswordWhenLocked => 'लॉक होने पर';

  @override
  String get requestPasswordWhenSigning => 'हस्ताक्षर करते समय';

  @override
  String get importWalletAdvancedOptions => 'उन्नत विकल्प';

  @override
  String get bip39Passphrase => 'BIP39 पासफ़्रेज़';

  @override
  String get bip39PassphraseWarning =>
      'ध्यान दें: यह वॉलेट का पासवर्ड नहीं है; अलग-अलग BIP39 पासफ़्रेज़ अलग-अलग वॉलेट खोलते हैं।';

  @override
  String get bip39PassphraseEnter => 'पासफ़्रेज़ दर्ज करें';

  @override
  String get bip39PassphraseConfirm => 'पासफ़्रेज़ की पुष्टि करें';

  @override
  String get bip39PassphraseMismatch => 'पासफ़्रेज़ मेल नहीं खाते!';

  @override
  String get bip39PassphraseNote => 'BIP39 पासफ़्रेज़ वाला वॉलेट।';

  @override
  String get feePriorityHint => 'प्राथमिकता शुल्क दर्ज करें';

  @override
  String get feeBaseUppercase => 'बेस शुल्क';

  @override
  String get feePriorityUppsercase => 'प्राथमिकता शुल्क';

  @override
  String get feeUpdateAddressError => 'गंतव्य एड्रेस पहचाना नहीं जा सका';

  @override
  String get feeUpdateRebuildError => 'लेनदेन फिर से नहीं बनाया जा सका';

  @override
  String get feeUpdateRebuildError2 =>
      'नए शुल्क के साथ लेनदेन फिर से नहीं बनाया जा सका';

  @override
  String get feeUpdateError => 'शुल्क अपडेट नहीं हो सका';

  @override
  String get feeUpdate => 'शुल्क अपडेट करें';

  @override
  String get feeUpdateTitle => 'शुल्क अपडेट हो रहा है';

  @override
  String get feeSheetRecommendedPriority => 'अनुशंसित प्राथमिकता शुल्क';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'नया प्राथमिकता शुल्क कम से कम $amount $symbol होना चाहिए';
  }

  @override
  String get txPending => 'लंबित';

  @override
  String get txPendingMessage => 'यह लेनदेन लंबित है';

  @override
  String get txPendingTitle => 'लंबित लेनदेन';

  @override
  String get txPendingContent => 'मेमपूल में लंबित लेनदेन हैं।';

  @override
  String get txPendingActionUpdateFee => 'लेनदेन शुल्क अपडेट करें';

  @override
  String get txPendingActionRbf => 'शुल्क से बदलें (RBF)';

  @override
  String get txInMempool => 'मेमपूल में';

  @override
  String get utxoSelectionTitle => 'UTXO चुनें';

  @override
  String get utxoSelectionHint => 'कृपया और UTXO चुनें';

  @override
  String get quantumSafeBadge => 'क्वांटम-सुरक्षित';

  @override
  String get receiveQuantumNote =>
      'इस पते में सुरक्षा की अतिरिक्त परत है। कुछ वॉलेट और एक्सचेंज अभी इस पर नहीं भेज सकते। अगर कोई भुगतान नहीं जाता, तो इसकी जगह स्टैंडर्ड पते का उपयोग करें।';

  @override
  String get receiveUseStandard => 'इसके बजाय मानक पता इस्तेमाल करें';

  @override
  String get receiveUseQuantum => 'क्वांटम-सुरक्षित पता इस्तेमाल करें';

  @override
  String get receiveStandardWarning =>
      'स्टैंडर्ड पता हर जगह काम करता है, लेकिन उसमें सुरक्षा की अतिरिक्त परत नहीं होती। यहाँ मिले कॉइन आपके अपग्रेड करने तक स्टैंडर्ड पते पर ही रहते हैं।';

  @override
  String get upgradeQuantumTitle => 'अपने वॉलेट में अतिरिक्त सुरक्षा जोड़ें';

  @override
  String get upgradeQuantumCardText =>
      'अपने कॉइन को सुरक्षा की अतिरिक्त परत दें। बस एक टैप, बाकी ऐप कर देगा।';

  @override
  String get upgradeQuantumButton => 'अपग्रेड';

  @override
  String get upgradeQuantumContinue => 'जारी रखें';

  @override
  String get upgradeQuantumStop => 'रोकें';

  @override
  String get upgradeQuantumExplain =>
      'क्वांटम-सुरक्षित पते आपके कॉइन में सुरक्षा की अतिरिक्त परत जोड़ते हैं। अपग्रेड करने पर आपके कॉइन आपके स्टैंडर्ड पतों से आपके अपने क्वांटम-सुरक्षित पते पर चले जाते हैं। यह वैकल्पिक है, और पूरे समय आपके कॉइन आपके ही नियंत्रण में रहते हैं।';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'हर सिक्का ले जाने पर थोड़ी नेटवर्क फ़ीस लगती है (लगभग 0.0001 $symbol)।';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'इसमें कई मिनट लग सकते हैं। ऐप खुला रखें।';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return 'मानक पतों पर $count सिक्के ($amount $symbol)';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return 'आपके क्वांटम-सुरक्षित पते पर $count सिक्के';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'आपके सभी कॉइन में सुरक्षा की अतिरिक्त परत है।';

  @override
  String get upgradeQuantumDone =>
      'हो गया। अब आपके कॉइन में सुरक्षा की अतिरिक्त परत है।';

  @override
  String get upgradeQuantumMoreOptions => 'और विकल्प';

  @override
  String get upgradeQuantumAmountLabel =>
      'सिर्फ़ लगभग इतनी राशि अपग्रेड करें (वैकल्पिक)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'यह वॉलेट एक अतिरिक्त गुप्त शब्द (पासफ़्रेज़) का उपयोग करता है, इसलिए इसके लिए क्वांटम-सुरक्षित अपग्रेड उपलब्ध नहीं है: दूसरे Hoosat वॉलेट उन कॉइन को खोल नहीं पाएँगे। आपके कॉइन सुरक्षित हैं और वॉलेट पहले की तरह काम करता है। अतिरिक्त सुरक्षा जोड़ने के लिए नया वॉलेट बनाएँ और अपने कॉइन उसमें भेजें।';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'यह केवल-देखने वाला वॉलेट है, इसलिए इसे अपग्रेड नहीं किया जा सकता।';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'इस पुराने प्रकार के वॉलेट को अपग्रेड नहीं किया जा सकता। अतिरिक्त सुरक्षा जोड़ने के लिए नया वॉलेट बनाएँ और अपने कॉइन उसमें भेजें।';

  @override
  String get upgradeQuantumSetupFailed =>
      'आपके अतिरिक्त सुरक्षा वाले पते तैयार नहीं हो सके। कोई कॉइन नहीं भेजा गया है। कृपया अपना कनेक्शन जाँचें और एक मिनट बाद फिर से कोशिश करें।';

  @override
  String get standardFirstTitle => 'पहले मानक पते दिखाएँ';

  @override
  String get standardFirstOn =>
      'चालू। प्राप्त करें स्क्रीन मानक पते के साथ खुलती हैं। क्वांटम-सुरक्षित पते उपलब्ध रहते हैं, और आप कभी भी बदल सकते हैं।';

  @override
  String get standardFirstOff =>
      'बंद। प्राप्त करें स्क्रीन क्वांटम-सुरक्षित पते के साथ खुलती हैं, और मानक पते पर जाने के लिए एक स्विच होता है।';

  @override
  String get upgradeQuantumNoDestination =>
      'यह नहीं मिल सका कि आपके कॉइन कहाँ भेजने हैं। कोई कॉइन नहीं भेजा गया है। कृपया यह विंडो बंद करें और एक मिनट बाद फिर से कोशिश करें।';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$total में से $left सिक्के ले जाने बाकी हैं';
  }

  @override
  String get walletSetupQuantum => 'क्वांटम-सुरक्षित पते सेट हो रहे हैं…';

  @override
  String get newStandardWalletAdvanced => 'उन्नत: मानक वॉलेट बनाएँ';

  @override
  String get newStandardWalletNote =>
      'स्टैंडर्ड वॉलेट में सुरक्षा की अतिरिक्त परत नहीं होती। आप इसे कभी भी अपग्रेड कर सकते हैं।';

  @override
  String get upgradeQuantumAccountsNote =>
      'आपका हर खाता उसी नाम के क्वांटम-सुरक्षित खाते में चला जाता है।';

  @override
  String get upgradeQuantumChooseCoins =>
      'चुनें कि कौन से सिक्के अपग्रेड करने हैं';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count सिक्के चुने गए';
  }

  @override
  String get scopeMainStandard => 'मुख्य (स्टैंडर्ड)';

  @override
  String get scopeMainQuantum => 'मुख्य (क्वांटम-सुरक्षित)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (स्टैंडर्ड)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (क्वांटम-सुरक्षित)';
  }

  @override
  String get accountsTabQuantum => 'क्वांटम-सुरक्षित';

  @override
  String get accountsTabStandard => 'स्टैंडर्ड';

  @override
  String get accountsQuantumIntro =>
      'इन खातों में सुरक्षा की अतिरिक्त परत है (क्वांटम-सुरक्षित पते)।';

  @override
  String get accountsStandardIntro =>
      'ये खाते स्टैंडर्ड पतों का उपयोग करते हैं। सुरक्षा की अतिरिक्त परत के लिए आप इन्हें अपग्रेड कर सकते हैं।';

  @override
  String get accountsUpgradeStandard => 'क्वांटम-सुरक्षित में अपग्रेड करें';

  @override
  String get accountsQuantumNotReady =>
      'इस वॉलेट में अभी तक इसके क्वांटम-सुरक्षित पते नहीं हैं।';

  @override
  String get upgradeQuantumReadyNothing =>
      'आपके क्वांटम-सुरक्षित पते तैयार हैं। ले जाने के लिए कुछ नहीं था।';
}
