// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get account => 'Account';

  @override
  String get accounts => 'Accounts';

  @override
  String get ackBackedUp =>
      'Are you sure that you\'ve backed up your secret phrase?';

  @override
  String get add => 'Add';

  @override
  String get addAccount => 'Add account';

  @override
  String get addContact => 'Add contact';

  @override
  String get addNode => 'Add node';

  @override
  String get addNodeFailed => 'Failed to add Hoosat node';

  @override
  String addNodeFailedMessage(String error) {
    return 'Failed: $error';
  }

  @override
  String get addNodeSuccess => 'Node added successfully';

  @override
  String get addingNodeMessage => 'Please wait while contacting node';

  @override
  String get addingNodeTitle => 'Adding node';

  @override
  String get address => 'Address';

  @override
  String get addressCopied => 'Address copied';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Enter address';

  @override
  String get addressMising => 'Please enter an address';

  @override
  String get addressShare => 'Share address';

  @override
  String get hoosatUriCopied => 'Hoosat URI copied';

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
  String get amountMissing => 'Please enter an amount';

  @override
  String get amountZero => 'Amount can\'t be zero';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get authBiometricMessage => 'Authenticate to add wallet';

  @override
  String get authMethod => 'Authentication method';

  @override
  String get authPinMessage => 'Enter PIN to add wallet';

  @override
  String get autoLockHeader => 'Automatically lock';

  @override
  String get available => 'Available';

  @override
  String get back => 'Back';

  @override
  String get backupConfirmButton => 'I\'ve backed it up';

  @override
  String get backupSecretPhrase => 'Backup secret phrase';

  @override
  String get missingSecretPhrase => 'Missing secret phrase';

  @override
  String get biometricsMethod => 'Biometrics';

  @override
  String get blockExplorer => 'Block explorer';

  @override
  String get cancel => 'Cancel';

  @override
  String get change => 'Change';

  @override
  String get changeAddress => 'Change address';

  @override
  String get changeAddressCopied => 'Change address copied';

  @override
  String get changeIndex => 'Change index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Change $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Please check camera permissions';

  @override
  String get clipboardEmpty => 'Clipboard is empty';

  @override
  String get close => 'Close';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmPasswordHint => 'Confirm the password';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmed';

  @override
  String get confirmedMaturing => 'confirmed · maturing';

  @override
  String get confirming => 'confirming';

  @override
  String contactAdded(String contactName) {
    return '$contactName added to contacts';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address address copied';
  }

  @override
  String get contactExists => 'Contact already exists';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Invalid contact name';

  @override
  String get contactNameHint => 'Enter a name @';

  @override
  String get contactNameMissing => 'Choose a Name for this Contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName has been removed from contacts!';
  }

  @override
  String get contactsHeader => 'Contacts';

  @override
  String get contactsImportErr => 'Failed to import contacts';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Sucessfully imported $noContacts contacts';
  }

  @override
  String get copied => 'Copied';

  @override
  String get copy => 'Copy';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get copyErrorButton => 'Copy error';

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
  String get defaultAccountName => 'Address 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Receive $addressIndex';
  }

  @override
  String get defaultWalletName => 'My Wallet';

  @override
  String get disablePasswordSheetHeader => 'Disable';

  @override
  String get disablePasswordSuccess => 'Password has been disabled';

  @override
  String get disableWalletPassword => 'Disable wallet password';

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
  String get emptyResult => 'Empty result';

  @override
  String get emptyWalletName => 'Wallet Name cannot be empty';

  @override
  String get encryptionFailedError => 'Failed to set a wallet password';

  @override
  String get enterAddress => 'Enter address';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get enterFiatValue => 'Enter fiat value';

  @override
  String get enterNote => 'Enter note';

  @override
  String get enterPasswordHint => 'Enter your password';

  @override
  String get errorMessageCopied => 'Error message copied to clipboard';

  @override
  String get exampleCardIntro =>
      'This is the transactions tab. Once you send or receive a transaction, it will show up here.';

  @override
  String get export => 'Export';

  @override
  String get fee => 'Fee';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Fee $amount $coin';
  }

  @override
  String get feeTitle => 'Manage fee';

  @override
  String get fetchingTransactions => 'Fetching transactions';

  @override
  String get fingerprintSeedBackup => 'Authenticate to Backup Secret Phrase.';

  @override
  String get goBackButton => 'Go back';

  @override
  String get gotItButton => 'Got It!';

  @override
  String get import => 'Import';

  @override
  String get importSecretPhrase => 'Import secret phrase';

  @override
  String get importSecretPhraseHint =>
      'Please enter your 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Import wallet';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Instantly';

  @override
  String get insufficientBalance => 'Insufficient balance';

  @override
  String get insufficientBalanceDetails =>
      'You don\'t have enough HTN for this transaction';

  @override
  String get invalidAddress => 'Address entered was invalid';

  @override
  String get invalidAmount => 'Invalid amount';

  @override
  String get invalidChecksumMessage =>
      'Please check that your Secret Phrase\n is entered correctly!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Invalid destination address';

  @override
  String get invalidPassword => 'Invalid password';

  @override
  String get hoosatDevFund => 'Hoosat Dev Fund';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Language';

  @override
  String get loadingTransactions => 'Loading Transactions...';

  @override
  String get lockAppSetting => 'Authenticate on launch';

  @override
  String get locked => 'Locked';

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
  String get manage => 'Manage';

  @override
  String get manualEntry => 'Manual entry';

  @override
  String get networkHeader => 'Network';

  @override
  String get newAddress => 'New address';

  @override
  String get newWallet => 'New wallet';

  @override
  String get nextButton => 'Next';

  @override
  String get no => 'No';

  @override
  String get noContactsExport => 'There\'s no contacts to export';

  @override
  String get noContactsImport => 'No new contacts to import';

  @override
  String get noQrCodeFound => 'No QR code found';

  @override
  String get noSkipButton => 'No, Skip';

  @override
  String get noUppercase => 'NO';

  @override
  String get nodeAddress => 'Hoosat node';

  @override
  String get nodeDeleteMessage => 'Are you sure you want to delete?';

  @override
  String get nodeDeleteTitle => 'Delete Hoosat Node Config?';

  @override
  String get nodeNameEmpty => 'Node name cannot be empty';

  @override
  String get nodeNameHint => 'Enter node name';

  @override
  String get nodeUrlHint => 'Enter node URL';

  @override
  String get nodeUrlInvalid => 'Invalid node URL';

  @override
  String get nodesSheetTitle => 'Hoosat nodes';

  @override
  String get off => 'Off';

  @override
  String get on => 'On';

  @override
  String get paperWallet => 'Paper Wallet';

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
  String get pinConfirmError => 'Pins do not match';

  @override
  String get pinConfirmTitle => 'Confirm your PIN';

  @override
  String get pinCreateTitle => 'Create a 6-digit PIN';

  @override
  String get pinEnterTitle => 'Enter PIN';

  @override
  String get pinInvalid => 'Invalid PIN entered';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Enter PIN to backup secret phrase';

  @override
  String get preferences => 'Preferences';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get qrInvalidAddress => 'QR code does not contain a valid address';

  @override
  String get qrInvalidSeed =>
      'QR code does not contain a valid seed or private key';

  @override
  String get qrMnemonicError =>
      'QR code does not contain a valid secret phrase';

  @override
  String get receive => 'Receive';

  @override
  String get receiveAddress => 'Receive address';

  @override
  String get receiveAddressCopied => 'Receive address copied';

  @override
  String get receiveIndex => 'Receive index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Receive $addressIndex';
  }

  @override
  String get received => 'Received';

  @override
  String get removeContact => 'Remove contact';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Are you sure you want to delete $contactName?';
  }

  @override
  String get removeWalletAction => 'Remove wallet';

  @override
  String get removeWalletBiometricsMessage => 'Authenticate to remove wallet';

  @override
  String get removeWalletDetail =>
      'Removing this wallet will remove the Secret Phrase and all wallet-related data from this device. If the Secret Phrase is not backed up, you will never be able to access your funds again.';

  @override
  String get removeWalletPinMessage => 'Enter PIN to remove wallet';

  @override
  String get removeWalletReassurance =>
      'As long as you\'ve backed up the Secret Phrase you have nothing to worry about.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Require a password to open this wallet?';

  @override
  String get restartSetupButton => 'Restart setup';

  @override
  String get scanQrCode => 'Scan QR code';

  @override
  String get scanQrCodeError => 'Failed to parse qr code';

  @override
  String get scanFromImage => 'Scan from image';

  @override
  String get toggleFlash => 'Toggle flashlight';

  @override
  String get riskDisclosureHeader => 'Before you begin';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet is non-custodial. Your recovery phrase and private keys are generated and stored only on this device -- we never see them, never store them on any server, and cannot recover them for you.';

  @override
  String get riskDisclosureWarning =>
      'If you lose your recovery phrase, there is no password reset and no support team that can get your funds back. You are solely responsible for keeping it safe.';

  @override
  String get riskDisclosureAccept => 'I Understand, Continue';

  @override
  String get secretInfo =>
      'In the next screen, you will see your secret phrase. It is a password to access your funds. It is crucial that you back it up and never share it with anyone.';

  @override
  String get secretInfoHeader => 'Safety First!';

  @override
  String get secretPhrase => 'Secret phrase';

  @override
  String get verifyBackupTitle => 'Verify your backup';

  @override
  String get verifyBackupInstruction =>
      'Select the correct word for each position to confirm you\'ve saved your secret phrase.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'What is word #$index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'That\'s not quite right. Check your backup and try again.';

  @override
  String get secretPhrase12Words => '12 words';

  @override
  String get secretPhrase24Words => '24 words';

  @override
  String get secretWarning =>
      'If you lose your device or uninstall the application, you\'ll need your secret phrase to recover your funds!';

  @override
  String get securityHeader => 'Security';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to access security settings';

  @override
  String get securitySettingsPin => 'Enter PIN to access security settings';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Sign message';

  @override
  String get signMessageCopySignature => 'Copy signature';

  @override
  String get signMessageDescription =>
      'Sign a message with one of your wallet addresses';

  @override
  String get signMessageHint => 'Enter a message to sign';

  @override
  String get signMessageSignatureCopied => 'Signature copied';

  @override
  String get signMessageSigned => 'Message signed';

  @override
  String get signMessageTooLong => 'Message is too long';

  @override
  String get seedInvalid => 'Seed is invalid';

  @override
  String get nodeUnreachable =>
      'Can\'t reach your node. Balances may be out of date.';

  @override
  String get nodeUnreachableRetry => 'Retry';

  @override
  String get send => 'Send';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'An error occurred. Please try again';

  @override
  String get sendNote => 'NOTE';

  @override
  String get sendToAddressTitle => 'To';

  @override
  String get sendTxProgressDescription =>
      'Please wait while the transaction is sent';

  @override
  String get sendTxProgressTitle => 'Sending transaction';

  @override
  String get sending => 'Send';

  @override
  String get sent => 'Sent';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Set password';

  @override
  String get setPasswordSuccess => 'Wallet password has been set';

  @override
  String get setWalletPassword => 'Set wallet password';

  @override
  String get settingsHeader => 'Settings';

  @override
  String get settingsTransfer => 'Load from Paper Wallet';

  @override
  String get setupFailedMessage => 'Something went wrong';

  @override
  String get shareHoosatMobile => 'Share Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Check out Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText =>
      'Check out Hoosat Mobile - Hoosat Mobile Wallet.\nWebsite - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get systemDefault => 'System default';

  @override
  String get tapToHide => 'Tap to hide';

  @override
  String get tapToReveal => 'Tap to reveal';

  @override
  String get themeDark => 'Dark theme';

  @override
  String get themeHeader => 'Theme';

  @override
  String get themeLight => 'Light theme';

  @override
  String get toggleTheme => 'Switch theme';

  @override
  String get thisWallet => '#This wallet';

  @override
  String get to => 'To';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts => 'Too many failed unlock attempts.';

  @override
  String get totalValue => 'Total value';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => 'Transfer';

  @override
  String get transferClose => 'Tap anywhere to close the window.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN successfully transferred to your Hoosat Mobile Wallet.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'A wallet with a balance of $amount HTN has been detected.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Tap confirm to transfer the funds.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transfer may take several seconds to complete.';

  @override
  String get transferError =>
      'An error has occurred during the transfer. Please try again later.';

  @override
  String get transferHeader => 'Transfer funds';

  @override
  String transferIntro(String button) {
    return 'This process will transfer the funds from a paper wallet to your Hoosat Mobile wallet.\n\nTap the \"$button\" button to start.';
  }

  @override
  String get transferLoading => 'Transferring';

  @override
  String get transferManualHint => 'Please enter the seed below.';

  @override
  String get transferNoFunds => 'This seed does not have any HTN on it';

  @override
  String get transferQrScanError =>
      'This QR code does not contain a valid seed.';

  @override
  String get transferQrScanHint => 'Scan a Hoosat \nseed or private key';

  @override
  String get unconfirmed => 'unconfirmed';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'unknown';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockBiometrics => 'Authenticate to unlock wallet';

  @override
  String get unlockPin => 'Enter PIN to unlock wallet';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'View address';

  @override
  String get viewTransaction => 'View transaction';

  @override
  String get walletAddresses => 'Wallet addresses';

  @override
  String get walletAddress => 'Wallet address';

  @override
  String get walletName => 'Wallet name';

  @override
  String get walletNameDescription => 'Enter a name for your wallet';

  @override
  String get walletNameHint => 'Wallet name';

  @override
  String get walletSetupAddressDiscovery => 'Running address discovery';

  @override
  String get walletSetupMessage => 'Setting up wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'Warning';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of Hoosat Mobile - the mobile wallet for Hoosat';
  }

  @override
  String get welcomeText =>
      'Welcome to Hoosat Mobile. To begin, you may create a new wallet or import an existing one.';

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
    return 'After $_temp0';
  }

  @override
  String get yes => 'Yes';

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
  String get compoundUtxos => 'Merge coins';

  @override
  String get compoundRequired => 'Consolidate small UTXOs';

  @override
  String get compoundRequiredDescription =>
      'You have many small unspent outputs. Consolidating will merge them into fewer, larger UTXOs so future sends are faster and may require lower fees. This creates one or more transactions and will incur network fees.';

  @override
  String get compoundUtxosDescription =>
      'Combine many small coins into fewer, larger ones';

  @override
  String get compoundUtxosConfirmation => 'Merge small coins?';

  @override
  String get compoundingUtxos => 'Compounding transactions';

  @override
  String get compoundingMessage => 'Please wait...';

  @override
  String get compoundSuccess => 'Compound successful';

  @override
  String get compoundFailure => 'Failed to compound transactions';

  @override
  String get fundsStillConfirmingTitle => 'Funds still confirming';

  @override
  String get fundsStillConfirmingBody =>
      'Some funds on this account were received too recently to send yet -- the network requires a short maturity wait first, usually a few minutes. You can wait and try again, or send from a different account that has mature funds.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Switch account';

  @override
  String get compoundTooFewUtxos =>
      'Nothing to compound: no single address has 2 or more UTXOs to merge (compounding only combines UTXOs within the same address, not across your whole wallet)';

  @override
  String get moveToMain => 'Gather onto Main';

  @override
  String get moveToMainDescription =>
      'Sweep every other address\'s balance into your main address';

  @override
  String get moveToMainConfirmation => 'Move everything to Main?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'This will move $amount $symbol from $count other address(es) into your main address. This creates one or more transactions and will incur network fees.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Every address\'s balance is already on Main';

  @override
  String get movingToMain => 'Gathering onto Main';

  @override
  String get moveToMainSuccess => 'Move to Main successful';

  @override
  String get moveToMainFailure => 'Failed to move to Main';

  @override
  String get moveToMainUppercased => 'MOVE';

  @override
  String get manageAccounts => 'Accounts';

  @override
  String get manageAccountsDescription => 'Add and manage named addresses';

  @override
  String get mainAccountLabel => 'Main';

  @override
  String get archiveAction => 'Archive';

  @override
  String get restoreAction => 'Restore';

  @override
  String get archivedAccountsHeader => 'Archived';

  @override
  String get noAdditionalAccountsYet => 'No additional accounts yet';

  @override
  String get renameAccount => 'Rename account';

  @override
  String get accountLabelHint => 'Account name';

  @override
  String get saveUppercased => 'SAVE';

  @override
  String get addUppercased => 'ADD';

  @override
  String get sendFromLabel => 'From';

  @override
  String get sendFromAny => 'Any';

  @override
  String get home => 'Home';

  @override
  String get activity => 'Activity';

  @override
  String get totalBalance => 'Total balance';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Spendable now $spendable · Still arriving $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Coins still arriving are yours and can be spent soon.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'The coins still arriving can be spent in $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Spendable now $amount. The rest can be spent in $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Spendable now $amount. The rest is still arriving.';
  }

  @override
  String get txTagWaiting => 'waiting to be accepted';

  @override
  String get txTagStatusUnknown => 'status unknown';

  @override
  String get txTagNotAccepted => 'not accepted';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'confirming $n / $total';
  }

  @override
  String get submittedTo => 'Submitted to';

  @override
  String get testConnection => 'Test connection';

  @override
  String get accountsOtherWalletHeader =>
      'Saved from another wallet (view only)';

  @override
  String get accountsOtherWalletNote =>
      'This wallet cannot spend these, so they are not counted in its total. Open the wallet they belong to, to use them.';

  @override
  String get noActivityTitle => 'No activity yet';

  @override
  String get txTypeSent => 'Sent';

  @override
  String get txTypeReceived => 'Received';

  @override
  String get txTypeThisWallet => 'Within wallet';

  @override
  String get txTypeMerged => 'Merged coins';

  @override
  String get noActivityMessage =>
      'When you send or receive HTN, it shows up here.';

  @override
  String get seeAll => 'See all';

  @override
  String get show => 'Show';

  @override
  String get myAccounts => 'My Accounts';

  @override
  String homeGreeting(String walletName) {
    return 'Hey, $walletName';
  }

  @override
  String get balance => 'Balance';

  @override
  String get maxSend => 'Max send';

  @override
  String get compoundUppercased => 'COMPOUND';

  @override
  String get closeUppercased => 'CLOSE';

  @override
  String get scanMoreAddresses => 'Scan for more addresses';

  @override
  String get addressDiscovery => 'Address discovery';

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
  String get addressFilterDialogTitle => 'Address filter';

  @override
  String get addressFilterDialogOptionAllAddresses => 'View all addresses';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'View addresses with balance';

  @override
  String get importOption24WordsTitle => 'Import 24 word secret phrase';

  @override
  String get importOption24WordsDescription =>
      'Compatible with Cli Wallet and Ledger';

  @override
  String get importOption12WordsTitle => 'Import 12 word secret phrase';

  @override
  String get importOption12WordsDescription =>
      'Compatible with Web Wallet and KDX';

  @override
  String get importOptionStandardWalletTitle => 'Import standard wallet';

  @override
  String get importOptionStandardWalletDescription =>
      'Standard derivation 12 or 24 word wallets with optional BIP39 passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Import legacy wallet';

  @override
  String get importOptionLegacyWalletDescription =>
      'Legacy derivation 12 word wallets compatible with legacy Web Wallet and KDX';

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
  String get invalidSecretPhrase => 'Invalid secret phrase';

  @override
  String get invalidSecretPhraseDetails =>
      'The Secret Phrase you entered has an invalid checksum.';

  @override
  String get invalidSecretPhraseConfirmation => 'I know what I\'m doing';

  @override
  String get contactSupport => 'Contact support';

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
  String get getStarted => 'Get started';

  @override
  String get aboutTopperTitle => 'About Topper';

  @override
  String get aboutTopperDescription =>
      'Topper by Uphold is an easy to use fiat-to-crypto onramp that allows users to buy cryptocurencies using a credit/debit card or with a bank account.';

  @override
  String get moreInfo => 'More info';

  @override
  String get selectAddress => 'Select address';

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
  String get txReport => 'Transaction report';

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
  String get txReportGetReport => 'Get report';

  @override
  String get txReportDate => 'Date';

  @override
  String get txReportSentAmount => 'Sent amount';

  @override
  String get txReportSentCurrency => 'Sent currency';

  @override
  String get txReportReceivedAmount => 'Received amount';

  @override
  String get txReportReceivedCurrency => 'Received currency';

  @override
  String get txReportFeeAmount => 'Fee amount';

  @override
  String get txReportFeeCurrency => 'Fee currency';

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
  String get txReportFeeForCompound => 'Fee for compound transaction';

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
  String get txFilterDialogTitle => 'Transaction filter';

  @override
  String get txFilterDialogOptionAllTxs => 'Show all transactions';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Hide not accepted coinbase transactions';

  @override
  String get changeAddressModeTitle => 'Change address behavior';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Each address keeps its own balance, and the change stays put';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'A new address is used each time (private, balance spreads out)';

  @override
  String get changeAddressModeDialogTitle => 'Change address behavior';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Keep balances on each address';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Private';

  @override
  String get requestPasswordHeader => 'Request password';

  @override
  String get requestPasswordAtLaunch => 'At Launch';

  @override
  String get requestPasswordWhenLocked => 'When locked';

  @override
  String get requestPasswordWhenSigning => 'When signing';

  @override
  String get importWalletAdvancedOptions => 'Advanced options';

  @override
  String get bip39Passphrase => 'BIP39 passphrase';

  @override
  String get bip39PassphraseWarning =>
      'NOTE: This is not a wallet password, different BIP39 passphrases will open different wallets.';

  @override
  String get bip39PassphraseEnter => 'Enter passphrase';

  @override
  String get bip39PassphraseConfirm => 'Confirm passphrase';

  @override
  String get bip39PassphraseMismatch => 'Passphrases do not match!';

  @override
  String get bip39PassphraseNote => 'Wallet with BIP39 passphrase.';

  @override
  String get feePriorityHint => 'Enter priority fee';

  @override
  String get feeBaseUppercase => 'BASE FEE';

  @override
  String get feePriorityUppsercase => 'PRIORITY FEE';

  @override
  String get feeUpdateAddressError => 'Failed to recognise destination address';

  @override
  String get feeUpdateRebuildError => 'Failed to rebuild transaction';

  @override
  String get feeUpdateRebuildError2 =>
      'Failed to rebuild transaction with new fee';

  @override
  String get feeUpdateError => 'Failed to update fee';

  @override
  String get feeUpdate => 'Update fee';

  @override
  String get feeUpdateTitle => 'Updating fee';

  @override
  String get feeSheetRecommendedPriority => 'Recommended priority fees';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'New priority fee must be at least $amount $symbol';
  }

  @override
  String get txPending => 'PENDING';

  @override
  String get txPendingMessage => 'This transaction is pending';

  @override
  String get txPendingTitle => 'Pending transaction';

  @override
  String get txPendingContent =>
      'There is a pending transactions in the mempool.';

  @override
  String get txPendingActionUpdateFee => 'Update tx fee';

  @override
  String get txPendingActionRbf => 'Replace by fee';

  @override
  String get txInMempool => 'in mempool';

  @override
  String get utxoSelectionTitle => 'Select utxos';

  @override
  String get utxoSelectionHint => 'Please select more UTXOs';

  @override
  String get quantumSafeBadge => 'Quantum-safe';

  @override
  String get receiveQuantumNote =>
      'This address has the extra layer of security. A few wallets and exchanges cannot send to it yet. If a payment will not go through, use a standard address instead.';

  @override
  String get receiveUseStandard => 'Use a standard address instead';

  @override
  String get receiveUseQuantum => 'Use the quantum-safe address';

  @override
  String get receiveStandardWarning =>
      'A standard address works everywhere, but it does not have the extra layer of security. Coins received here stay on a standard address until you upgrade them.';

  @override
  String get upgradeQuantumTitle => 'Add extra security to your wallet';

  @override
  String get upgradeQuantumCardText =>
      'Give your coins an extra layer of security. One tap, and the app does the rest.';

  @override
  String get upgradeQuantumButton => 'Upgrade';

  @override
  String get upgradeQuantumContinue => 'Continue';

  @override
  String get upgradeQuantumStop => 'Stop';

  @override
  String get upgradeQuantumExplain =>
      'Quantum-safe addresses add an extra layer of security to your coins. Upgrading moves your coins from your standard addresses to your own quantum-safe address. It is optional, and you stay in control of your coins the whole time.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Each coin moved costs a small network fee (about 0.0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'This can take several minutes. Keep the app open.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count coins ($amount $symbol) on standard addresses';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count coins on your quantum-safe address';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'All your coins have the extra layer of security.';

  @override
  String get upgradeQuantumDone =>
      'Done. Your coins now have the extra layer of security.';

  @override
  String get upgradeQuantumMoreOptions => 'More options';

  @override
  String get upgradeQuantumAmountLabel =>
      'Upgrade only about this much (optional)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'This wallet uses an extra secret word (a passphrase), so the quantum-safe upgrade is not available for it: other Hoosat wallets would not be able to open those coins. Your coins are safe and the wallet works as before. To add the extra security, create a new wallet and send your coins to it.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'This is a view-only wallet, so it cannot be upgraded.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'This older type of wallet cannot be upgraded. To add the extra security, create a new wallet and send your coins to it.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Could not get your quantum-safe addresses ready. No coins have moved. Please check your connection and try again in a minute.';

  @override
  String get standardFirstTitle => 'Show standard addresses first';

  @override
  String get standardFirstOn =>
      'On. Receive screens open on a standard address. Quantum-safe addresses stay available, and you can switch at any time.';

  @override
  String get standardFirstOff =>
      'Off. Receive screens open on the quantum-safe address, with a switch to a standard one.';

  @override
  String get upgradeQuantumNoDestination =>
      'Could not find where to move your coins. No coins have moved. Please close this window and try again in a minute.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$left of $total coins left to move';
  }

  @override
  String get walletSetupQuantum => 'Setting up quantum-safe addresses…';

  @override
  String get newStandardWalletAdvanced => 'Advanced: create a standard wallet';

  @override
  String get newStandardWalletNote =>
      'A standard wallet does not have the extra layer of security. You can upgrade it any time.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Each of your accounts moves into a quantum-safe account with the same name.';

  @override
  String get upgradeQuantumChooseCoins => 'Choose which coins to upgrade';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count coins chosen';
  }

  @override
  String get scopeMainStandard => 'Main (standard)';

  @override
  String get scopeMainQuantum => 'Main (quantum-safe)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (standard)';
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
      'These accounts have the extra layer of security (quantum-safe addresses).';

  @override
  String get accountsStandardIntro =>
      'These accounts use standard addresses. You can upgrade them for an extra layer of security.';

  @override
  String get accountsUpgradeStandard => 'Upgrade to quantum-safe';

  @override
  String get accountsQuantumNotReady =>
      'This wallet does not have its quantum-safe addresses yet.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Your quantum-safe addresses are ready. There was nothing to move.';
}
