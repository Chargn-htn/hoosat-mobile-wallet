// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

  @override
  String get account => 'Account';

  @override
  String get accounts => 'Mga Account';

  @override
  String get ackBackedUp =>
      'Sigurado ka ba na naback-up mo ang iyong secret phrase or seed?';

  @override
  String get add => 'Add';

  @override
  String get addAccount => 'Magdagdag ng Account';

  @override
  String get addContact => 'Mag-add ng kontak';

  @override
  String get addNode => 'Add Node';

  @override
  String get addNodeFailed => 'Failed to add Hoosat node';

  @override
  String addNodeFailedMessage(String error) {
    return 'Failed: $error';
  }

  @override
  String get addNodeSuccess => 'Node Added Successfully';

  @override
  String get addingNodeMessage => 'Please wait while contacting node';

  @override
  String get addingNodeTitle => 'Adding Node';

  @override
  String get address => 'Address';

  @override
  String get addressCopied => 'Ang Address ay nakopya';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Ilagay ang Address';

  @override
  String get addressMising => 'Mangyaring magpasok ng patutunguhan';

  @override
  String get addressShare => 'I-share';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'Advanced';

  @override
  String get amount => 'Amount';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Amount $amount $coin';
  }

  @override
  String get amountMissing => 'Mangyaring magpasok ng isang halaga';

  @override
  String get amountZero => 'Amount can\'t be zero';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get authBiometricMessage => 'Authenticate to Add Wallet';

  @override
  String get authMethod => 'Pamamaraan Authentication';

  @override
  String get authPinMessage => 'Enter PIN to Add Wallet';

  @override
  String get autoLockHeader => 'I-lock ng automatic';

  @override
  String get available => 'Available';

  @override
  String get back => 'Bumalik';

  @override
  String get backupConfirmButton => 'Na-backup ko na ito';

  @override
  String get backupSecretPhrase => 'Backup Secret Phrase';

  @override
  String get missingSecretPhrase => 'Walang Secret Phrase';

  @override
  String get biometricsMethod => 'Biometrics';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get change => 'Change';

  @override
  String get changeAddress => 'Change Address';

  @override
  String get changeAddressCopied => 'Change address copied';

  @override
  String get changeIndex => 'Change Index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Change $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Please check camera permissions';

  @override
  String get clipboardEmpty => 'Clipboard is empty';

  @override
  String get close => 'Isara';

  @override
  String get confirm => 'Kumpirmahin';

  @override
  String get confirmPasswordHint => 'Kumpirmahin ang password';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmed';

  @override
  String get confirmedMaturing => 'kumpirmado · hinog pa';

  @override
  String get confirming => 'confirming';

  @override
  String contactAdded(String contactName) {
    return '$contactName ay nadagdag sa mga kontak!';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address address copied';
  }

  @override
  String get contactExists => 'Mayroon nang kapareho';

  @override
  String get contactHeader => 'Kontak';

  @override
  String get contactInvalid => 'Hindi tugma sa kontak';

  @override
  String get contactNameHint => 'Ilagay ang pangalan @';

  @override
  String get contactNameMissing => 'Walang kontak na ma-export';

  @override
  String contactRemoved(String contactName) {
    return '$contactName ay natanggal sa mga kontak!';
  }

  @override
  String get contactsHeader => 'Mga kontak';

  @override
  String get contactsImportErr => 'Hindi ma-import ang mga kontak';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Na-import na ang $noContacts kontak';
  }

  @override
  String get copied => 'Nakopya';

  @override
  String get copy => 'Kopyahin';

  @override
  String get copyAddress => 'Kopyahin ang Address';

  @override
  String get copyErrorButton => 'Copy Error';

  @override
  String get createAPasswordHeader => 'Gumawa ng password';

  @override
  String get createPasswordFirstParagraph =>
      'Pwede kang gumawa ng password para may dagdag seguridad ang iyong wallet';

  @override
  String get createPasswordHint => 'Gumawa ng password';

  @override
  String get createPasswordSecondParagraph =>
      'Ang password ay opsyonal, at ang iyong wallet ay protektado ng PIN o biometrics.';

  @override
  String get createPasswordSheetHeader => 'Gumawa';

  @override
  String get currency => 'Currency';

  @override
  String get currencyPoweredBy => 'Powered by CoinGecko';

  @override
  String get defaultAccountName => 'Pangunahing Account';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Account $addressIndex';
  }

  @override
  String get defaultWalletName => 'My Wallet';

  @override
  String get disablePasswordSheetHeader => 'Disable';

  @override
  String get disablePasswordSuccess => 'Ang password ay na-disabled';

  @override
  String get disableWalletPassword => 'I-disable ang Wallet Password';

  @override
  String get doContinue => 'Continue';

  @override
  String get donate => 'Donate';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get emptyCardIntroUtxos =>
      'This is the UTXOs tab. All UTXOs in your wallet will appear here';

  @override
  String get emptyResult => 'Empty Result';

  @override
  String get emptyWalletName => 'Wallet Name cannot be empty';

  @override
  String get encryptionFailedError => 'Nabigo sa paglagay ng wallet password';

  @override
  String get enterAddress => 'Ilagay ang Address';

  @override
  String get enterAmount => 'Ilagay ang Amount';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Enter Note';

  @override
  String get enterPasswordHint => 'Ilagay ang password';

  @override
  String get errorMessageCopied => 'Error message copied to clipboard';

  @override
  String get exampleCardIntro =>
      'Maligayang pagdating sa Hoosat Mobile. Ganito ang makikita mong transaksyon pag nakatanggap ka ng HTN';

  @override
  String get export => 'Export';

  @override
  String get fee => 'Fee';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Fee $amount $coin';
  }

  @override
  String get feeTitle => 'FEE';

  @override
  String get fetchingTransactions => 'Fetching Transactions';

  @override
  String get fingerprintSeedBackup =>
      'Kumpirmahin ang fingerprint para i-back up ang wallet seed.';

  @override
  String get goBackButton => 'Bumalik';

  @override
  String get gotItButton => 'Nakuha ko!';

  @override
  String get import => 'Import';

  @override
  String get importSecretPhrase => 'I-import ang secret phrase';

  @override
  String get importSecretPhraseHint =>
      'Pakilagay ang iyong 24 na salita na iyong secret phrase sa ibaba. Ang bawat salita ay dapat may ispasyo sa pagitan.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Dating Wallet';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Agad';

  @override
  String get insufficientBalance => 'Hindi sapat ang balanse';

  @override
  String get insufficientBalanceDetails =>
      'You don\'t have enough HTN for this transaction';

  @override
  String get invalidAddress => 'Hindi wasto ang Destination Address';

  @override
  String get invalidAmount => 'Invalid Amount';

  @override
  String get invalidChecksumMessage =>
      'Please check that your Secret Phrase\n is entered correctly!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Invalid Destination Address';

  @override
  String get invalidPassword => 'Maling Password';

  @override
  String get hoosatDevFund => 'Hoosat Dev Fund';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Wika';

  @override
  String get loadingTransactions => 'Loading Transactions...';

  @override
  String get lockAppSetting => 'I-authenticate sa paglunsad';

  @override
  String get locked => 'Nakalock';

  @override
  String get loggingOutMessage => 'Logging out...';

  @override
  String get logout => 'Logout';

  @override
  String get logoutDialogContent =>
      'Are you sure you want to logout from this wallet?';

  @override
  String get logoutOrSwitchWallet => 'Logout / Switch Wallet';

  @override
  String get manage => 'Pamamahala';

  @override
  String get manualEntry => 'Manual na ipasok';

  @override
  String get networkHeader => 'Network';

  @override
  String get newAddress => 'New Address';

  @override
  String get newWallet => 'Bagong Wallet';

  @override
  String get nextButton => 'Susunod';

  @override
  String get no => 'Hindi';

  @override
  String get noContactsExport => 'Walang kontak na ma-export';

  @override
  String get noContactsImport => 'Walang kontak na ma-import';

  @override
  String get noQrCodeFound => 'No QR code found';

  @override
  String get noSkipButton => 'Hindi, laktawan ito.';

  @override
  String get noUppercase => 'NO';

  @override
  String get nodeAddress => 'Hoosat Node';

  @override
  String get nodeDeleteMessage => 'Are you sure you want to delete?';

  @override
  String get nodeDeleteTitle => 'Delete Hoosat Node Config?';

  @override
  String get nodeNameEmpty => 'Node name cannot be empty';

  @override
  String get nodeNameHint => 'Enter Node Name';

  @override
  String get nodeUrlHint => 'Enter Node URL';

  @override
  String get nodeUrlInvalid => 'Invalid node URL';

  @override
  String get nodesSheetTitle => 'Hoosat Nodes';

  @override
  String get off => 'Off';

  @override
  String get on => 'On';

  @override
  String get paperWallet => 'Paper Wallet';

  @override
  String get passwordBlank => 'Ang password ay hindi pwedeng blangko';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Hindi mo na kailangan ng password para mabuksan ang Hoosat Mobile';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Itong password ay kailangan para mabuksan ang Hoosat Mobile';

  @override
  String get passwordsDontMatch => 'Ang passwords ay hindi tugma';

  @override
  String get pasteMnemonicError =>
      'Clipboard content is not a valid secret phrase';

  @override
  String get pending => 'pending';

  @override
  String get pinConfirmError => 'Hindi magkatugma ang pins';

  @override
  String get pinConfirmTitle => 'Kumpirmahin ang iyong pin';

  @override
  String get pinCreateTitle => 'Gumawa ng 6-digit pin';

  @override
  String get pinEnterTitle => 'Ilagay ang pin';

  @override
  String get pinInvalid => 'Hindi tama ang pin na nilagay';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Ilagay ang pin para tingnan ang wallet seed.';

  @override
  String get preferences => 'Kagustuhan';

  @override
  String get privacyPolicy => 'Patakaran sa privacy';

  @override
  String get qrInvalidAddress => 'QR code ay walang wasto na destinasyon';

  @override
  String get qrInvalidSeed =>
      'Ang QR code ay walang laman na valid seed o private key';

  @override
  String get qrMnemonicError => 'QR ay walang valid na secret phrase.';

  @override
  String get receive => 'Tumanggap';

  @override
  String get receiveAddress => 'Receive Address';

  @override
  String get receiveAddressCopied => 'Receive address copied';

  @override
  String get receiveIndex => 'Receive Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Receive $addressIndex';
  }

  @override
  String get received => 'Natanggap';

  @override
  String get removeContact => 'Alisin ang kontak';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Sigurado ka ba gusto mong tanggalin ang $contactName?';
  }

  @override
  String get removeWalletAction => 'Remove Wallet';

  @override
  String get removeWalletBiometricsMessage => 'Authenticate to Remove Wallet';

  @override
  String get removeWalletDetail =>
      'Removing this wallet will remove the Secret Phrase and all wallet-related data from this device. If the Secret Phrase is not backed up, you will never be able to access your funds again.';

  @override
  String get removeWalletPinMessage => 'Enter PIN to Remove Wallet';

  @override
  String get removeWalletReassurance =>
      'As long as you\'ve backed up the Secret Phrase you have nothing to worry about.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Gumawa ng password para mabuksan ang Hoosat Mobile?';

  @override
  String get restartSetupButton => 'Restart Setup';

  @override
  String get scanQrCode => 'I-scan ang QR Code';

  @override
  String get scanQrCodeError => 'Failed to parse qr code';

  @override
  String get scanFromImage => 'I-scan mula sa larawan';

  @override
  String get toggleFlash => 'I-on/i-off ang flashlight';

  @override
  String get riskDisclosureHeader => 'Bago ka magsimula';

  @override
  String get riskDisclosureBody =>
      'Ang Hoosat Mobile Wallet ay non-custodial na wallet. Ang iyong Secret Phrase at mga private key ay ginagawa at iniimbak lamang sa device na ito — hindi namin sila nakikita kailanman, hindi namin iniimbak sa anumang server, at hindi namin maibabalik para sa iyo.';

  @override
  String get riskDisclosureWarning =>
      'Kung mawala mo ang iyong Secret Phrase, walang password reset at walang support team na makakabawi ng iyong pondo. Ikaw lamang ang responsable sa pagpapanatili nitong ligtas.';

  @override
  String get riskDisclosureAccept => 'Naiintindihan ko, magpatuloy';

  @override
  String get secretInfo =>
      'Sa susunod na screen, makikita mo ang iyong secret phrase. Ito ay password para ma-access mo ang iyong pondo. Importante na iback-up mo ito at wag mong i-share sa iba.';

  @override
  String get secretInfoHeader => 'Maging maingat!';

  @override
  String get secretPhrase => 'Secret Phrase';

  @override
  String get verifyBackupTitle => 'I-verify ang iyong backup';

  @override
  String get verifyBackupInstruction =>
      'Piliin ang tamang salita para sa bawat posisyon upang kumpirmahing na-save mo ang iyong Secret Phrase.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Ano ang salita #$index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Hindi pa tama. Suriin ang iyong backup at subukan muli.';

  @override
  String get secretPhrase12Words => '12 salita';

  @override
  String get secretPhrase24Words => '24 na salita';

  @override
  String get secretWarning =>
      'Pag nawala mo ang iyong device o tinanggal mo ang application, kakailanganin mo ang secret phrase o seed para marecover ang iyong pondo!';

  @override
  String get securityHeader => 'Seguridad';

  @override
  String get securitySettingsBiometrics =>
      'Mag-authenticate para ma-access ang mga setting ng seguridad';

  @override
  String get securitySettingsPin =>
      'Ilagay ang PIN para ma-access ang mga setting ng seguridad';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Lagdaan ang mensahe';

  @override
  String get signMessageCopySignature => 'Kopyahin ang lagda';

  @override
  String get signMessageDescription =>
      'Lagdaan ang isang mensahe gamit ang isa sa mga address ng iyong wallet';

  @override
  String get signMessageHint => 'Maglagay ng mensaheng lalagdaan';

  @override
  String get signMessageSignatureCopied => 'Nakopya ang lagda';

  @override
  String get signMessageSigned => 'Nalagdaan ang mensahe';

  @override
  String get signMessageTooLong => 'Masyadong mahaba ang mensahe';

  @override
  String get seedInvalid => 'Ang seed ay hindi wasto';

  @override
  String get nodeUnreachable =>
      'Hindi maabot ang iyong node. Maaaring luma na ang mga balanse.';

  @override
  String get nodeUnreachableRetry => 'Subukan muli';

  @override
  String get send => 'Magpadala';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'Nagkaroon ng error. Subukan ulit mamaya.';

  @override
  String get sendNote => 'NOTE';

  @override
  String get sendToAddressTitle => 'To';

  @override
  String get sendTxProgressDescription =>
      'Please wait while the transaction is sent';

  @override
  String get sendTxProgressTitle => 'Sending Transaction';

  @override
  String get sending => 'Pinapadala';

  @override
  String get sent => 'Naipadala';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Maglagay ng Password';

  @override
  String get setPasswordSuccess => 'Ang password ay nakalagay na';

  @override
  String get setWalletPassword => 'Maglagay ng Wallet Password';

  @override
  String get settingsHeader => 'Mga setting';

  @override
  String get settingsTransfer => 'Ilipat galing sa Paper Wallet';

  @override
  String get setupFailedMessage => 'Something went wrong';

  @override
  String get shareHoosatMobile => 'I-share ang Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Check out Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText =>
      'Tignan ang Hoosat Mobile! Opisyal na mobile wallet ng Hoosat!';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get systemDefault => 'Default na System';

  @override
  String get tapToHide => 'Tapikin para itago';

  @override
  String get tapToReveal => 'Tapikin para buksan';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get toggleTheme => 'Palitan ang tema';

  @override
  String get thisWallet => '#This Wallet';

  @override
  String get to => 'Sa';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts =>
      'Masyadong madaming maling unlock attempts.';

  @override
  String get totalValue => 'Total Value';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => 'Ilipat';

  @override
  String get transferClose => 'I-tap kahit saan para isara itong window.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN ay nalipat na sa iyong Hoosat Mobile Wallet.';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Ang wallet na may balanse na $amount HTN ay na-detect.\n';
  }

  @override
  String get transferConfirmInfoSecond =>
      'I-tap ang confirm para ilipat ang pondo.\n';

  @override
  String get transferConfirmInfoThird =>
      'Ang paglipat ay maaring tumagal ng ilang segundo.';

  @override
  String get transferError =>
      'Nagkaroon ng error sa paglipat. Pakiulit mamaya.';

  @override
  String get transferHeader => 'Transfer\nFunds';

  @override
  String transferIntro(String button) {
    return 'Ang prosesong ito ay ang paglipat ng pondo galing sa paper wallet.\n\nI-tap ang \"$button\" button para umpisahan.';
  }

  @override
  String get transferLoading => 'Nililipat na';

  @override
  String get transferManualHint => 'Pakilagay seed sa ibaba.';

  @override
  String get transferNoFunds => 'Ang seed na ito ay walang HTN.';

  @override
  String get transferQrScanError =>
      'Ang QR code na ito ay hindi valid na seed.';

  @override
  String get transferQrScanHint => 'Mag-scan ng Hoosat \nseed o private key';

  @override
  String get unconfirmed => 'unconfirmed';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'unknown';

  @override
  String get unlock => 'I-unlock';

  @override
  String get unlockBiometrics => 'I-Authenticate para ma-unlock';

  @override
  String get unlockPin => 'Ilagay ang PIN mabuksan';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'View Address';

  @override
  String get viewTransaction => 'View Transaction';

  @override
  String get walletAddresses => 'Wallet Addresses';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Wallet name';

  @override
  String get walletNameDescription => 'Enter a name for your wallet';

  @override
  String get walletNameHint => 'Wallet Name';

  @override
  String get walletSetupAddressDiscovery => 'Running Address Discovery';

  @override
  String get walletSetupMessage => 'Setting up wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'BABALA';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of Hoosat Mobile - the mobile wallet for Hoosat';
  }

  @override
  String get welcomeText =>
      'Maligayang pagdating sa Hoosat Mobile. Para magpatuloy, gumawa ng bagong wallet o gamitin ang dating wallet.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minuto',
      one: '1 minuto',
    );
    return 'Pagkatapos ng $_temp0';
  }

  @override
  String get yes => 'Oo';

  @override
  String get yesButton => 'Yes';

  @override
  String get yesUppercase => 'YES';

  @override
  String get nodeNotSyncedException => 'Node is not synced';

  @override
  String get nodeNoUTXOIndexException => 'Node does not have UTXO index';

  @override
  String get nodeSecureConnection => 'Secure connection';

  @override
  String get hoosatUriInvalid => 'Invalid Hoosat URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Marami kang maliliit na hindi nagastos na output (UTXO). Ang pagsasama-sama ay pagsasamahin ang mga ito sa mas kaunti ngunit mas malalaking UTXO upang mas mabilis ang mga susunod na pagpapadala at maaaring mas mababa ang bayarin. Gumagawa ito ng isa o higit pang mga transaksyon at magkakaroon ng bayad sa network.';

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
  String get fundsStillConfirmingTitle => 'Kinukumpirma pa ang pondo';

  @override
  String get fundsStillConfirmingBody =>
      'Ang ilang pondo sa account na ito ay kamakailan lang natanggap kaya hindi pa maipapadala — kailangan muna ng network ng maikling oras ng pagkahinog, karaniwang ilang minuto. Maaari kang maghintay at subukan muli, o magpadala mula sa ibang account na may hinog nang pondo.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Magpalit ng account';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => 'Ipunin sa Pangunahin';

  @override
  String get moveToMainDescription =>
      'Ilipat ang balanse ng lahat ng ibang address sa iyong pangunahing address';

  @override
  String get moveToMainConfirmation => 'Ilipat ang lahat sa Pangunahin?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Ililipat nito ang $amount $symbol mula sa $count pang address papunta sa iyong pangunahing address. Gagawa ito ng isa o higit pang transaksyon at may sisingilin na network fee.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Nasa Pangunahin na ang balanse ng lahat ng address';

  @override
  String get movingToMain => 'Iniipon sa Pangunahin';

  @override
  String get moveToMainSuccess => 'Matagumpay ang paglipat sa Pangunahin';

  @override
  String get moveToMainFailure => 'Nabigo ang paglipat sa Pangunahin';

  @override
  String get moveToMainUppercased => 'ILIPAT';

  @override
  String get manageAccounts => 'Mga Account';

  @override
  String get manageAccountsDescription =>
      'Magdagdag at mamahala ng mga pinangalanang address';

  @override
  String get mainAccountLabel => 'Pangunahin';

  @override
  String get archiveAction => 'I-archive';

  @override
  String get restoreAction => 'Ibalik';

  @override
  String get archivedAccountsHeader => 'Naka-archive';

  @override
  String get noAdditionalAccountsYet => 'Wala pang karagdagang account';

  @override
  String get renameAccount => 'Palitan ang pangalan ng account';

  @override
  String get accountLabelHint => 'Pangalan ng account';

  @override
  String get saveUppercased => 'I-SAVE';

  @override
  String get addUppercased => 'IDAGDAG';

  @override
  String get sendFromLabel => 'Mula sa';

  @override
  String get sendFromAny => 'Alinman';

  @override
  String get home => 'Home';

  @override
  String get activity => 'Aktibidad';

  @override
  String get totalBalance => 'Kabuuang balanse';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Magagastos ngayon $spendable · Parating pa $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Ang mga coin na parating pa ay iyo at magagastos na sa lalong madaling panahon.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Ang mga coin na parating pa ay magagastos sa loob ng $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Magagastos ngayon $amount. Ang natitira ay magagastos sa loob ng $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Magagastos ngayon $amount. Ang natitira ay parating pa.';
  }

  @override
  String get txTagWaiting => 'naghihintay na tanggapin';

  @override
  String get txTagStatusUnknown => 'hindi alam ang status';

  @override
  String get txTagNotAccepted => 'hindi tinanggap';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'kinukumpirma $n / $total';
  }

  @override
  String get submittedTo => 'Isinumite sa';

  @override
  String get testConnection => 'Subukan ang koneksyon';

  @override
  String get accountsOtherWalletHeader =>
      'Na-save mula sa ibang wallet (tingnan lang)';

  @override
  String get accountsOtherWalletNote =>
      'Hindi ito magagastos ng wallet na ito, kaya hindi ito binibilang sa kabuuan nito. Buksan ang wallet na pinagmulan nito para magamit ito.';

  @override
  String get noActivityTitle => 'Wala pang aktibidad';

  @override
  String get txTypeSent => 'Naipadala';

  @override
  String get txTypeReceived => 'Natanggap';

  @override
  String get txTypeThisWallet => 'Sa loob ng wallet';

  @override
  String get txTypeMerged => 'Pinagsamang coin';

  @override
  String get noActivityMessage =>
      'Kapag nagpadala o tumanggap ka ng HTN, lalabas ito rito.';

  @override
  String get seeAll => 'Tingnan lahat';

  @override
  String get show => 'Ipakita';

  @override
  String get myAccounts => 'Aking mga Account';

  @override
  String homeGreeting(String walletName) {
    return 'Kumusta, $walletName';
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
  String get importOptionStandardWalletTitle =>
      'Mag-import ng karaniwang wallet';

  @override
  String get importOptionStandardWalletDescription =>
      'Mga wallet na may 12 o 24 na salita at karaniwang derivation, na may opsyonal na BIP39 passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Mag-import ng lumang wallet';

  @override
  String get importOptionLegacyWalletDescription =>
      'Mga wallet na may 12 salita at lumang derivation, tugma sa lumang Web Wallet at KDX';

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
  String get changeAddressModeTitle => 'Gawi ng change address';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Bawat address ay may sariling balanse, at nananatili ang sukli';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Bagong address ang ginagamit sa bawat pagkakataon (pribado, kumakalat ang balanse)';

  @override
  String get changeAddressModeDialogTitle => 'Gawi ng change address';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Panatilihin ang balanse sa bawat address';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Pribado';

  @override
  String get requestPasswordHeader => 'Humingi ng password';

  @override
  String get requestPasswordAtLaunch => 'Sa pagbukas';

  @override
  String get requestPasswordWhenLocked => 'Kapag naka-lock';

  @override
  String get requestPasswordWhenSigning => 'Kapag pumipirma';

  @override
  String get importWalletAdvancedOptions => 'Mga advanced na opsyon';

  @override
  String get bip39Passphrase => 'BIP39 passphrase';

  @override
  String get bip39PassphraseWarning =>
      'PAALALA: Hindi ito password ng wallet; magkaibang BIP39 passphrase ang nagbubukas ng magkaibang wallet.';

  @override
  String get bip39PassphraseEnter => 'Ilagay ang passphrase';

  @override
  String get bip39PassphraseConfirm => 'Kumpirmahin ang passphrase';

  @override
  String get bip39PassphraseMismatch => 'Hindi magkatugma ang mga passphrase!';

  @override
  String get bip39PassphraseNote => 'Wallet na may BIP39 passphrase.';

  @override
  String get feePriorityHint => 'Ilagay ang priority fee';

  @override
  String get feeBaseUppercase => 'PANGUNAHING FEE';

  @override
  String get feePriorityUppsercase => 'PRAYORIDAD NA FEE';

  @override
  String get feeUpdateAddressError => 'Hindi makilala ang destination address';

  @override
  String get feeUpdateRebuildError => 'Hindi nabuo muli ang transaksyon';

  @override
  String get feeUpdateRebuildError2 =>
      'Hindi nabuo muli ang transaksyon gamit ang bagong fee';

  @override
  String get feeUpdateError => 'Hindi na-update ang fee';

  @override
  String get feeUpdate => 'I-update ang fee';

  @override
  String get feeUpdateTitle => 'Ina-update ang fee';

  @override
  String get feeSheetRecommendedPriority => 'Mga inirerekomendang priority fee';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Ang bagong priority fee ay dapat hindi bababa sa $amount $symbol';
  }

  @override
  String get txPending => 'PENDING';

  @override
  String get txPendingMessage => 'Naka-pending ang transaksyong ito';

  @override
  String get txPendingTitle => 'Pending na transaksyon';

  @override
  String get txPendingContent => 'May mga pending na transaksyon sa mempool.';

  @override
  String get txPendingActionUpdateFee => 'I-update ang fee ng transaksyon';

  @override
  String get txPendingActionRbf => 'Palitan gamit ang fee (RBF)';

  @override
  String get txInMempool => 'sa mempool';

  @override
  String get utxoSelectionTitle => 'Pumili ng UTXO';

  @override
  String get utxoSelectionHint => 'Pumili ng higit pang UTXO';

  @override
  String get quantumSafeBadge => 'Quantum-safe';

  @override
  String get receiveQuantumNote =>
      'May dagdag na antas ng seguridad ang address na ito. May ilang wallet at exchange na hindi pa makapagpadala rito. Kung hindi tumuloy ang bayad, gumamit na lang ng standard na address.';

  @override
  String get receiveUseStandard => 'Gumamit na lang ng standard na address';

  @override
  String get receiveUseQuantum => 'Gamitin ang quantum-safe na address';

  @override
  String get receiveStandardWarning =>
      'Gumagana kahit saan ang standard na address, pero wala itong dagdag na antas ng seguridad. Mananatili sa standard na address ang mga coin na matatanggap mo rito hanggang i-upgrade mo ang mga ito.';

  @override
  String get upgradeQuantumTitle => 'Dagdagan ng seguridad ang wallet mo';

  @override
  String get upgradeQuantumCardText =>
      'Bigyan ng dagdag na antas ng seguridad ang mga coin mo. Isang tap lang, at ang app na ang bahala sa iba.';

  @override
  String get upgradeQuantumButton => 'I-upgrade';

  @override
  String get upgradeQuantumContinue => 'Magpatuloy';

  @override
  String get upgradeQuantumStop => 'Itigil';

  @override
  String get upgradeQuantumExplain =>
      'Nagdaragdag ng dagdag na antas ng seguridad sa mga coin mo ang mga quantum-safe na address. Inililipat ng pag-upgrade ang mga coin mo mula sa mga standard na address papunta sa sarili mong quantum-safe na address. Opsyonal ito, at ikaw pa rin ang may hawak ng mga coin mo sa buong oras.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Bawat coin na inilipat ay may maliit na network fee (mga 0.0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Maaaring abutin ito ng ilang minuto. Panatilihing bukas ang app.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count coin ($amount $symbol) sa mga standard na address';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count coin sa quantum-safe mong address';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'May dagdag na antas ng seguridad ang lahat ng coin mo.';

  @override
  String get upgradeQuantumDone =>
      'Tapos na. May dagdag na antas ng seguridad na ang mga coin mo.';

  @override
  String get upgradeQuantumMoreOptions => 'Iba pang opsyon';

  @override
  String get upgradeQuantumAmountLabel =>
      'I-upgrade lang ang mga ganito karami (opsyonal)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Gumagamit ang wallet na ito ng dagdag na lihim na salita (passphrase), kaya hindi available para dito ang quantum-safe na upgrade: hindi mabubuksan ng ibang Hoosat wallet ang mga coin na iyon. Ligtas ang mga coin mo at gumagana pa rin ang wallet gaya ng dati. Para magdagdag ng dagdag na seguridad, gumawa ng bagong wallet at ipadala doon ang mga coin mo.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'View-only na wallet ito, kaya hindi ito maa-upgrade.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Hindi na-a-upgrade ang mas lumang uri ng wallet na ito. Para magdagdag ng dagdag na seguridad, gumawa ng bagong wallet at ipadala doon ang mga coin mo.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Hindi na-ready ang mga address mo para sa dagdag na seguridad. Walang coin na nailipat. Pakisuri ang koneksyon mo at subukan ulit pagkalipas ng isang minuto.';

  @override
  String get standardFirstTitle => 'Ipakita muna ang mga standard na address';

  @override
  String get standardFirstOn =>
      'Naka-on. Magbubukas ang mga Receive screen sa standard na address. Mananatiling available ang mga quantum-safe na address, at puwede kang lumipat anumang oras.';

  @override
  String get standardFirstOff =>
      'Naka-off. Magbubukas ang mga Receive screen sa quantum-safe na address, na may switch papunta sa standard na address.';

  @override
  String get upgradeQuantumNoDestination =>
      'Hindi nahanap kung saan ililipat ang mga coin mo. Walang coin na nailipat. Pakisara ang window na ito at subukan ulit pagkalipas ng isang minuto.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$left sa $total coin ang natitirang ilipat';
  }

  @override
  String get walletSetupQuantum =>
      'Sine-set up ang mga quantum-safe na address…';

  @override
  String get newStandardWalletAdvanced =>
      'Advanced: gumawa ng standard na wallet';

  @override
  String get newStandardWalletNote =>
      'Walang dagdag na antas ng seguridad ang standard na wallet. Maaari mo itong i-upgrade anumang oras.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Lilipat ang bawat account mo sa quantum-safe na account na may parehong pangalan.';

  @override
  String get upgradeQuantumChooseCoins =>
      'Piliin kung aling mga coin ang i-upgrade';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count coin ang napili';
  }

  @override
  String get scopeMainStandard => 'Pangunahin (Standard)';

  @override
  String get scopeMainQuantum => 'Pangunahin (quantum-safe)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standard)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (quantum-safe)';
  }

  @override
  String get accountsTabQuantum => 'Quantum-safe';

  @override
  String get accountsTabStandard => 'Standard';

  @override
  String get accountsQuantumIntro =>
      'May dagdag na antas ng seguridad ang mga account na ito (mga quantum-safe na address).';

  @override
  String get accountsStandardIntro =>
      'Standard na address ang gamit ng mga account na ito. Maaari mo silang i-upgrade para magkaroon ng dagdag na antas ng seguridad.';

  @override
  String get accountsUpgradeStandard => 'Mag-upgrade sa quantum-safe';

  @override
  String get accountsQuantumNotReady =>
      'Wala pang quantum-safe na address ang wallet na ito.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Handa na ang mga quantum-safe mong address. Walang kailangang ilipat.';
}
