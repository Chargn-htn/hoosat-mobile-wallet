// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get account => 'Račun';

  @override
  String get accounts => 'Računi';

  @override
  String get ackBackedUp =>
      'Ste prepričani, da ste varno shranili vaš skrivni niz ali zasebni ključ?';

  @override
  String get add => 'Add';

  @override
  String get addAccount => 'Dodaj račun';

  @override
  String get addContact => 'Dodaj stik';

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
  String get addressCopied => 'Naslov skopiran';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Enter Address';

  @override
  String get addressMising => 'Prosim vnesite naslov';

  @override
  String get addressShare => 'Deli naslov';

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
  String get amountMissing => 'Prosim vnesite znesek';

  @override
  String get amountZero => 'Amount can\'t be zero';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get authBiometricMessage => 'Authenticate to Add Wallet';

  @override
  String get authMethod => 'Način avtentikacije';

  @override
  String get authPinMessage => 'Enter PIN to Add Wallet';

  @override
  String get autoLockHeader => 'Samodejno zakleni';

  @override
  String get available => 'Available';

  @override
  String get back => 'Nazaj';

  @override
  String get backupConfirmButton => 'Varno shranjeno';

  @override
  String get backupSecretPhrase => 'Backup Secret Phrase';

  @override
  String get missingSecretPhrase => 'Skrivni niz manjka';

  @override
  String get biometricsMethod => 'Prstni odtis';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'Prekliči';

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
  String get close => 'Zapri';

  @override
  String get confirm => 'Potrdi';

  @override
  String get confirmPasswordHint => 'Confirm the password';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmed';

  @override
  String get confirmedMaturing => 'potrjeno · dozoreva';

  @override
  String get confirming => 'confirming';

  @override
  String contactAdded(String contactName) {
    return '$contactName dodan stikom.';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address address copied';
  }

  @override
  String get contactExists => 'Stik že obstaja';

  @override
  String get contactHeader => 'Stik';

  @override
  String get contactInvalid => 'Neveljavno ime';

  @override
  String get contactNameHint => 'Vnesite ime @';

  @override
  String get contactNameMissing => 'Izberite ime za ta stik';

  @override
  String contactRemoved(String contactName) {
    return '$contactName je bil odstranjen iz stikov!';
  }

  @override
  String get contactsHeader => 'Stiki';

  @override
  String get contactsImportErr => 'Ni možno uvoziti stikov';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Uspešen uvoz $noContacts stikov.';
  }

  @override
  String get copied => 'Skopirano';

  @override
  String get copy => 'Kopiraj';

  @override
  String get copyAddress => 'Kopiraj naslov';

  @override
  String get copyErrorButton => 'Copy Error';

  @override
  String get createAPasswordHeader => 'Create a password.';

  @override
  String get createPasswordFirstParagraph =>
      'You can create a password to add additional security to your wallet.';

  @override
  String get createPasswordHint => 'Create a password';

  @override
  String get createPasswordSecondParagraph =>
      'Password is optional, and your wallet will be protected with your PIN or biometrics regardless.';

  @override
  String get createPasswordSheetHeader => 'Create';

  @override
  String get currency => 'Currency';

  @override
  String get currencyPoweredBy => 'Powered by CoinGecko';

  @override
  String get defaultAccountName => 'Glavni račun';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Račun $addressIndex';
  }

  @override
  String get defaultWalletName => 'My Wallet';

  @override
  String get disablePasswordSheetHeader => 'Disable';

  @override
  String get disablePasswordSuccess => 'Password has been disabled';

  @override
  String get disableWalletPassword => 'Disable Wallet Password';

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
  String get encryptionFailedError => 'Failed to set a wallet password';

  @override
  String get enterAddress => 'Vnesite naslov';

  @override
  String get enterAmount => 'Vnesite znesek';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Enter Note';

  @override
  String get enterPasswordHint => 'Enter your password';

  @override
  String get errorMessageCopied => 'Error message copied to clipboard';

  @override
  String get exampleCardIntro =>
      'Dobrodošli v Hoosat Mobile. Ko boste prejeli HTN, bodo transakcije prikazane takole:';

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
  String get fingerprintSeedBackup => 'Avtenticiraj za shranitev ključa.';

  @override
  String get goBackButton => 'Go Back';

  @override
  String get gotItButton => 'Razumem!';

  @override
  String get import => 'Uvozi';

  @override
  String get importSecretPhrase => 'Uvozi skrivni niz';

  @override
  String get importSecretPhraseHint =>
      'Spodaj vnesite vaš skrivni 24-besedni niz. Vsaka beseda naj bo ločena s presledkom.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Uvozi denarnico';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Takoj';

  @override
  String get insufficientBalance => 'Premalo na računu';

  @override
  String get insufficientBalanceDetails =>
      'You don\'t have enough HTN for this transaction';

  @override
  String get invalidAddress => 'Naslov je neveljaven';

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
  String get invalidPassword => 'Invalid Password';

  @override
  String get hoosatDevFund => 'Hoosat Dev Fund';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Jezik';

  @override
  String get loadingTransactions => 'Loading Transactions...';

  @override
  String get lockAppSetting => 'Avtenticiraj ob zagonu';

  @override
  String get locked => 'Zaklenjeno';

  @override
  String get loggingOutMessage => 'Logging out...';

  @override
  String get logout => 'Odjava';

  @override
  String get logoutDialogContent =>
      'Are you sure you want to logout from this wallet?';

  @override
  String get logoutOrSwitchWallet => 'Logout / Switch Wallet';

  @override
  String get manage => 'Upravljaj';

  @override
  String get manualEntry => 'Ročni vnos';

  @override
  String get networkHeader => 'Network';

  @override
  String get newAddress => 'New Address';

  @override
  String get newWallet => 'Nova denarnica';

  @override
  String get nextButton => 'Next';

  @override
  String get no => 'Ne';

  @override
  String get noContactsExport => 'Ni stikov za izvoz.';

  @override
  String get noContactsImport => 'Ni novih stikov za uvoz.';

  @override
  String get noQrCodeFound => 'No QR code found';

  @override
  String get noSkipButton => 'No, Skip';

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
  String get off => 'Izklopi';

  @override
  String get on => 'Vklopi';

  @override
  String get paperWallet => 'Papirna denarnica';

  @override
  String get passwordBlank => 'Password cannot be empty';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'You will not need a password to open this wallet.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'This password will be required to open this wallet.';

  @override
  String get passwordsDontMatch => 'Passwords do not match';

  @override
  String get pasteMnemonicError =>
      'Clipboard content is not a valid secret phrase';

  @override
  String get pending => 'pending';

  @override
  String get pinConfirmError => 'PIN se ne ujema';

  @override
  String get pinConfirmTitle => 'Potrdi PIN';

  @override
  String get pinCreateTitle => 'Ustvari 6-mestni PIN';

  @override
  String get pinEnterTitle => 'Vnesite PIN';

  @override
  String get pinInvalid => 'Neveljaven PIN';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Vnesite PIN za shranitev ključa';

  @override
  String get preferences => 'Splošno';

  @override
  String get privacyPolicy => 'Zasebnost';

  @override
  String get qrInvalidAddress => 'QR code does not contain a valid address';

  @override
  String get qrInvalidSeed => 'QR koda ne vsebuje veljavnega zasebnega ključa';

  @override
  String get qrMnemonicError => 'QR koda ne vsebuje veljavnega skrivnega niza';

  @override
  String get receive => 'Prejmi';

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
  String get received => 'Prejeto';

  @override
  String get removeContact => 'Odstrani stik';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Ste prepričani, da hočete izbrisati $contactName?';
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
      'Require a password to open this wallet?';

  @override
  String get restartSetupButton => 'Restart Setup';

  @override
  String get scanQrCode => 'Zajemi QR kodo';

  @override
  String get scanQrCodeError => 'Failed to parse qr code';

  @override
  String get scanFromImage => 'Skeniraj iz slike';

  @override
  String get toggleFlash => 'Vklopi/izklopi svetilko';

  @override
  String get riskDisclosureHeader => 'Preden začnete';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet je nehraniteljska denarnica. Vaš skrivni niz in zasebni ključi se ustvarijo in shranijo samo v tej napravi – nikoli jih ne vidimo, ne shranjujemo jih na nobenem strežniku in jih ne moremo obnoviti namesto vas.';

  @override
  String get riskDisclosureWarning =>
      'Če izgubite skrivni niz, ni ponastavitve gesla in ni ekipe za podporo, ki bi lahko vrnila vaša sredstva. Za njegovo varno hrambo ste odgovorni samo vi.';

  @override
  String get riskDisclosureAccept => 'Razumem, nadaljuj';

  @override
  String get secretInfo =>
      'Na naslednjem zaslonu boste videli vaš skrivni niz. Ta niz je geslo za dostop do vašega računa. Nujno je, da ga varno shranite in ne delite z nikomur.';

  @override
  String get secretInfoHeader => 'Najprej varnost!';

  @override
  String get secretPhrase => 'Skrivni niz';

  @override
  String get verifyBackupTitle => 'Preverite varnostno kopijo';

  @override
  String get verifyBackupInstruction =>
      'Za vsak položaj izberite pravilno besedo, da potrdite, da ste shranili skrivni niz.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Katera je beseda št. $index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Ni čisto prav. Preverite varnostno kopijo in poskusite znova.';

  @override
  String get secretPhrase12Words => '12 besed';

  @override
  String get secretPhrase24Words => '24 besed';

  @override
  String get secretWarning =>
      'Če izgubite napravo ali odstranite aplikacijo, boste potrebovali vaš skrivni niz ali zasebni ključ za ponoven dostop do računa!';

  @override
  String get securityHeader => 'Varnost';

  @override
  String get securitySettingsBiometrics =>
      'Preverite pristnost za dostop do varnostnih nastavitev';

  @override
  String get securitySettingsPin =>
      'Vnesite PIN za dostop do varnostnih nastavitev';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Podpiši sporočilo';

  @override
  String get signMessageCopySignature => 'Kopiraj podpis';

  @override
  String get signMessageDescription =>
      'Podpišite sporočilo z enim od naslovov svoje denarnice';

  @override
  String get signMessageHint => 'Vnesite sporočilo za podpis';

  @override
  String get signMessageSignatureCopied => 'Podpis kopiran';

  @override
  String get signMessageSigned => 'Sporočilo podpisano';

  @override
  String get signMessageTooLong => 'Sporočilo je predolgo';

  @override
  String get seedInvalid => 'Zasebni ključ je neveljaven';

  @override
  String get nodeUnreachable =>
      'Vašega vozlišča ni mogoče doseči. Stanja so lahko zastarela.';

  @override
  String get nodeUnreachableRetry => 'Poskusi znova';

  @override
  String get send => 'Pošlji';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'Napaka. Poskusite kasneje.';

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
  String get sending => 'Pošiljam';

  @override
  String get sent => 'Poslano';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Set Password';

  @override
  String get setPasswordSuccess => 'Wallet password has been set';

  @override
  String get setWalletPassword => 'Set Wallet Password';

  @override
  String get settingsHeader => 'Nastavitve';

  @override
  String get settingsTransfer => 'Naloži iz papirnate denarnice';

  @override
  String get setupFailedMessage => 'Something went wrong';

  @override
  String get shareHoosatMobile => 'Deli Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Check out Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText =>
      'Preveri Hoosat Mobile! Uradna mobilna Hoosat denarnica!';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get systemDefault => 'Sistemski';

  @override
  String get tapToHide => 'Pritisnite za skrivanje';

  @override
  String get tapToReveal => 'Pritisnite za ogled';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get toggleTheme => 'Preklopi temo';

  @override
  String get thisWallet => '#This Wallet';

  @override
  String get to => 'Na';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts => 'Preveč neuspešnih poizkusov.';

  @override
  String get totalValue => 'Total Value';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => 'Prenesi';

  @override
  String get transferClose => 'Pritisni kjerkoli za izhod.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN uspešno prenešenih v vašo Hoosat Mobile denarnico.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Denarnica z zneskom $amount HTN je bila zaznana.\n';
  }

  @override
  String get transferConfirmInfoSecond => 'Pritisni za prenos zneska.\n';

  @override
  String get transferConfirmInfoThird => 'Prenos lahko traja nekaj sekund.';

  @override
  String get transferError => 'Napaka med prenosom. Poskusite kasneje.';

  @override
  String get transferHeader => 'Prenesi znesek';

  @override
  String transferIntro(String button) {
    return 'Postopek bo prenesel znesek iz papirnate denarnice v vašo Hoosat Mobile denarnico.\n\nPritisnite \"$button\" gumb za začetek.';
  }

  @override
  String get transferLoading => 'Prenašam';

  @override
  String get transferManualHint => 'Spodaj vnesite ključ.';

  @override
  String get transferNoFunds => 'Ključ ne vsebuje nobenega HTN zneska.';

  @override
  String get transferQrScanError => 'QR koda ne vsebuje veljavnega ključa.';

  @override
  String get transferQrScanHint => 'Zajemi Hoosat \nključ';

  @override
  String get unconfirmed => 'unconfirmed';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'unknown';

  @override
  String get unlock => 'Odkleni';

  @override
  String get unlockBiometrics => 'Avtenticiraj za odklep Hoosat Mobile';

  @override
  String get unlockPin => 'Vnesite PIN za odklep Hoosat Mobile';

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
  String get warning => 'Opozorilo';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of Hoosat Mobile - the mobile wallet for Hoosat';
  }

  @override
  String get welcomeText =>
      'Dobrodošli v Hoosat Mobile. Za začetek ustvarite novo denarnico ali uvozite že obstoječo.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutah',
      one: '1 minuti',
    );
    return 'Po $_temp0';
  }

  @override
  String get yes => 'Da';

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
      'Imate veliko majhnih neporabljenih izhodov (UTXO). Konsolidacija jih bo združila v manjše število večjih UTXO, tako da bodo prihodnja pošiljanja hitrejša in morda z nižjimi provizijami. To ustvari eno ali več transakcij in povzroči omrežne stroške.';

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
  String get fundsStillConfirmingTitle => 'Sredstva se še potrjujejo';

  @override
  String get fundsStillConfirmingBody =>
      'Nekatera sredstva na tem računu so bila prejeta pred prekratkim, da bi jih bilo mogoče že poslati – omrežje najprej zahteva kratek čas dozorevanja, običajno nekaj minut. Počakate lahko in poskusite znova ali pošljete z drugega računa, ki ima dozorela sredstva.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Zamenjaj račun';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => 'Zberi na Glavnem';

  @override
  String get moveToMainDescription =>
      'Prenesite stanje vseh drugih naslovov na svoj glavni naslov';

  @override
  String get moveToMainConfirmation => 'Premakni vse na Glavni?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'To bo premaknilo $amount $symbol z $count drugih naslovov na vaš glavni naslov. Ustvarjena bo ena ali več transakcij, zaračunani pa bodo omrežni stroški.';
  }

  @override
  String get moveToMainNothingToMove => 'Stanje vseh naslovov je že na Glavnem';

  @override
  String get movingToMain => 'Zbiranje na Glavnem';

  @override
  String get moveToMainSuccess => 'Premik na Glavni je uspel';

  @override
  String get moveToMainFailure => 'Premik na Glavni ni uspel';

  @override
  String get moveToMainUppercased => 'PREMAKNI';

  @override
  String get manageAccounts => 'Računi';

  @override
  String get manageAccountsDescription =>
      'Dodajajte in upravljajte poimenovane naslove';

  @override
  String get mainAccountLabel => 'Glavni';

  @override
  String get archiveAction => 'Arhiviraj';

  @override
  String get restoreAction => 'Obnovi';

  @override
  String get archivedAccountsHeader => 'Arhivirano';

  @override
  String get noAdditionalAccountsYet => 'Dodatnih računov še ni';

  @override
  String get renameAccount => 'Preimenuj račun';

  @override
  String get accountLabelHint => 'Ime računa';

  @override
  String get saveUppercased => 'SHRANI';

  @override
  String get addUppercased => 'DODAJ';

  @override
  String get sendFromLabel => 'Od';

  @override
  String get sendFromAny => 'Kateri koli';

  @override
  String get home => 'Domov';

  @override
  String get activity => 'Dejavnost';

  @override
  String get totalBalance => 'Skupno stanje';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Na voljo zdaj $spendable · Še prihaja $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Kovanci, ki še prihajajo, so vaši in jih boste kmalu lahko porabili.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Kovance, ki še prihajajo, bo mogoče porabiti čez $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Na voljo zdaj $amount. Preostanek bo mogoče porabiti čez $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Na voljo zdaj $amount. Preostanek še prihaja.';
  }

  @override
  String get txTagWaiting => 'čaka na sprejem';

  @override
  String get txTagStatusUnknown => 'stanje neznano';

  @override
  String get txTagNotAccepted => 'ni sprejeto';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'potrjevanje $n / $total';
  }

  @override
  String get submittedTo => 'Oddano na';

  @override
  String get testConnection => 'Preizkusi povezavo';

  @override
  String get accountsOtherWalletHeader =>
      'Shranjeno iz druge denarnice (samo ogled)';

  @override
  String get accountsOtherWalletNote =>
      'Ta denarnica jih ne more porabiti, zato niso všteta v njen seštevek. Odprite denarnico, ki ji pripadajo, da jih uporabite.';

  @override
  String get noActivityTitle => 'Dejavnosti še ni';

  @override
  String get txTypeSent => 'Poslano';

  @override
  String get txTypeReceived => 'Prejeto';

  @override
  String get txTypeThisWallet => 'Znotraj denarnice';

  @override
  String get txTypeMerged => 'Združeni kovanci';

  @override
  String get noActivityMessage =>
      'Ko pošljete ali prejmete HTN, se prikaže tukaj.';

  @override
  String get seeAll => 'Prikaži vse';

  @override
  String get show => 'Prikaži';

  @override
  String get myAccounts => 'Moji računi';

  @override
  String homeGreeting(String walletName) {
    return 'Živjo, $walletName';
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
  String get importOptionStandardWalletTitle => 'Uvozi standardno denarnico';

  @override
  String get importOptionStandardWalletDescription =>
      'Denarnice z 12 ali 24 besedami in standardnim izpeljevanjem, z neobveznim geslom BIP39';

  @override
  String get importOptionLegacyWalletTitle => 'Uvozi starejšo denarnico';

  @override
  String get importOptionLegacyWalletDescription =>
      'Denarnice z 12 besedami in starejšim izpeljevanjem, združljive s starim Web Wallet in KDX';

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
  String get changeAddressModeTitle => 'Obnašanje naslova za vračilo';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Vsak naslov obdrži svoje stanje, vračilo pa ostane na mestu';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Vsakič se uporabi nov naslov (zasebno, stanje se razprši)';

  @override
  String get changeAddressModeDialogTitle => 'Obnašanje naslova za vračilo';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Ohrani stanja na vsakem naslovu';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Zasebno';

  @override
  String get requestPasswordHeader => 'Zahtevaj geslo';

  @override
  String get requestPasswordAtLaunch => 'Ob zagonu';

  @override
  String get requestPasswordWhenLocked => 'Ko je zaklenjeno';

  @override
  String get requestPasswordWhenSigning => 'Ob podpisovanju';

  @override
  String get importWalletAdvancedOptions => 'Napredne možnosti';

  @override
  String get bip39Passphrase => 'Geslo BIP39';

  @override
  String get bip39PassphraseWarning =>
      'OPOMBA: To ni geslo denarnice; različna gesla BIP39 odprejo različne denarnice.';

  @override
  String get bip39PassphraseEnter => 'Vnesite geslo';

  @override
  String get bip39PassphraseConfirm => 'Potrdite geslo';

  @override
  String get bip39PassphraseMismatch => 'Gesli se ne ujemata!';

  @override
  String get bip39PassphraseNote => 'Denarnica z geslom BIP39.';

  @override
  String get feePriorityHint => 'Vnesite prednostno provizijo';

  @override
  String get feeBaseUppercase => 'OSNOVNA PROVIZIJA';

  @override
  String get feePriorityUppsercase => 'PREDNOSTNA PROVIZIJA';

  @override
  String get feeUpdateAddressError =>
      'Ciljnega naslova ni bilo mogoče prepoznati';

  @override
  String get feeUpdateRebuildError =>
      'Transakcije ni bilo mogoče ponovno sestaviti';

  @override
  String get feeUpdateRebuildError2 =>
      'Transakcije ni bilo mogoče ponovno sestaviti z novo provizijo';

  @override
  String get feeUpdateError => 'Provizije ni bilo mogoče posodobiti';

  @override
  String get feeUpdate => 'Posodobi provizijo';

  @override
  String get feeUpdateTitle => 'Posodabljanje provizije';

  @override
  String get feeSheetRecommendedPriority => 'Priporočene prednostne provizije';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Nova prednostna provizija mora biti vsaj $amount $symbol';
  }

  @override
  String get txPending => 'V ČAKANJU';

  @override
  String get txPendingMessage => 'Ta transakcija čaka';

  @override
  String get txPendingTitle => 'Transakcija v čakanju';

  @override
  String get txPendingContent => 'V mempoolu so transakcije v čakanju.';

  @override
  String get txPendingActionUpdateFee => 'Posodobi provizijo transakcije';

  @override
  String get txPendingActionRbf => 'Zamenjaj s provizijo (RBF)';

  @override
  String get txInMempool => 'v mempoolu';

  @override
  String get utxoSelectionTitle => 'Izberi UTXO';

  @override
  String get utxoSelectionHint => 'Izberite več UTXO';

  @override
  String get quantumSafeBadge => 'Kvantno varno';

  @override
  String get receiveQuantumNote =>
      'Ta naslov ima dodatno plast varnosti. Nekatere denarnice in menjalnice nanj še ne morejo pošiljati. Če plačilo ne gre skozi, namesto tega uporabite standardni naslov.';

  @override
  String get receiveUseStandard => 'Namesto tega uporabi standardni naslov';

  @override
  String get receiveUseQuantum => 'Uporabi kvantno varen naslov';

  @override
  String get receiveStandardWarning =>
      'Standardni naslov deluje povsod, vendar nima dodatne plasti varnosti. Kovanci, prejeti tukaj, ostanejo na standardnem naslovu, dokler jih ne nadgradite.';

  @override
  String get upgradeQuantumTitle => 'Svoji denarnici dodajte dodatno varnost';

  @override
  String get upgradeQuantumCardText =>
      'Svojim kovancem dajte dodatno plast varnosti. En dotik, ostalo opravi aplikacija.';

  @override
  String get upgradeQuantumButton => 'Nadgradi';

  @override
  String get upgradeQuantumContinue => 'Naprej';

  @override
  String get upgradeQuantumStop => 'Ustavi';

  @override
  String get upgradeQuantumExplain =>
      'Kvantno varni naslovi vašim kovancem dodajo dodatno plast varnosti. Z nadgradnjo se vaši kovanci premaknejo s standardnih naslovov na vaš lastni kvantno varni naslov. To je izbirno, ves čas pa ohranite nadzor nad svojimi kovanci.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Vsak premaknjen kovanec stane majhno omrežnino (okoli 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'To lahko traja nekaj minut. Pustite aplikacijo odprto.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count kovancev ($amount $symbol) na standardnih naslovih';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count kovancev na vašem kvantno varnem naslovu';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Vsi vaši kovanci imajo dodatno plast varnosti.';

  @override
  String get upgradeQuantumDone =>
      'Končano. Vaši kovanci imajo zdaj dodatno plast varnosti.';

  @override
  String get upgradeQuantumMoreOptions => 'Več možnosti';

  @override
  String get upgradeQuantumAmountLabel =>
      'Nadgradi samo približno ta znesek (neobvezno)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Ta denarnica uporablja dodatno skrivno besedo (geslo), zato kvantno varna nadgradnja zanjo ni na voljo: druge denarnice Hoosat teh kovancev ne bi mogle odpreti. Vaši kovanci so na varnem, denarnica pa deluje kot prej. Če želite dodati dodatno varnost, ustvarite novo denarnico in vanjo pošljite svoje kovance.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'To je denarnica samo za ogled, zato je ni mogoče nadgraditi.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Te starejše vrste denarnice ni mogoče nadgraditi. Če želite dodati dodatno varnost, ustvarite novo denarnico in vanjo pošljite svoje kovance.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Vaših naslovov za dodatno varnost ni bilo mogoče pripraviti. Noben kovanec ni bil premaknjen. Preverite povezavo in poskusite znova čez minuto.';

  @override
  String get standardFirstTitle => 'Najprej prikaži standardne naslove';

  @override
  String get standardFirstOn =>
      'Vklopljeno. Zasloni za prejem se odprejo s standardnim naslovom. Kvantno varni naslovi ostanejo na voljo, preklopite pa lahko kadar koli.';

  @override
  String get standardFirstOff =>
      'Izklopljeno. Zasloni za prejem se odprejo s kvantno varnim naslovom, s stikalom za preklop na standardni naslov.';

  @override
  String get upgradeQuantumNoDestination =>
      'Ni bilo mogoče ugotoviti, kam premakniti vaše kovance. Noben kovanec ni bil premaknjen. Zaprite to okno in poskusite znova čez minuto.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Še $left od $total kovancev za premik';
  }

  @override
  String get walletSetupQuantum => 'Nastavljanje kvantno varnih naslovov…';

  @override
  String get newStandardWalletAdvanced =>
      'Napredno: ustvari standardno denarnico';

  @override
  String get newStandardWalletNote =>
      'Standardna denarnica nima dodatne plasti varnosti. Nadgradite jo lahko kadar koli.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Vsak vaš račun se premakne v kvantno varen račun z enakim imenom.';

  @override
  String get upgradeQuantumChooseCoins => 'Izberite kovance za nadgradnjo';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return 'Izbranih kovancev: $count';
  }

  @override
  String get scopeMainStandard => 'Glavni (Standardni)';

  @override
  String get scopeMainQuantum => 'Glavni (kvantno varen)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standardni)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (kvantno varen)';
  }

  @override
  String get accountsTabQuantum => 'Kvantno varno';

  @override
  String get accountsTabStandard => 'Standardni';

  @override
  String get accountsQuantumIntro =>
      'Ti računi imajo dodatno plast varnosti (kvantno varni naslovi).';

  @override
  String get accountsStandardIntro =>
      'Ti računi uporabljajo standardne naslove. Nadgradite jih lahko za dodatno plast varnosti.';

  @override
  String get accountsUpgradeStandard => 'Nadgradite na kvantno varno';

  @override
  String get accountsQuantumNotReady =>
      'Ta denarnica še nima svojih kvantno varnih naslovov.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Vaši kvantno varni naslovi so pripravljeni. Ni bilo ničesar za prenesti.';
}
