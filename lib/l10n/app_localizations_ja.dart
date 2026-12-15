// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get account => 'アカウント';

  @override
  String get accounts => 'アカウント';

  @override
  String get ackBackedUp => 'シークレットフレーズやシードをバックアップしましたか？';

  @override
  String get add => 'Add';

  @override
  String get addAccount => 'アカウントを追加する';

  @override
  String get addContact => '連絡先を追加する';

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
  String get addressCopied => 'アドレスをコピーしました';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'アドレスを入力';

  @override
  String get addressMising => 'アドレスを入力してください';

  @override
  String get addressShare => 'アドレスを共有する';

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
  String get amountMissing => '金額を入力してください';

  @override
  String get amountZero => 'Amount can\'t be zero';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get authBiometricMessage => 'Authenticate to Add Wallet';

  @override
  String get authMethod => '認証方法';

  @override
  String get authPinMessage => 'Enter PIN to Add Wallet';

  @override
  String get autoLockHeader => '自動的にロックする';

  @override
  String get available => 'Available';

  @override
  String get back => '戻る';

  @override
  String get backupConfirmButton => 'バックアップしました';

  @override
  String get backupSecretPhrase => 'シークレットフレーズをバックアップする';

  @override
  String get missingSecretPhrase => 'シークレットフレーズがありません';

  @override
  String get biometricsMethod => '生体認証';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'キャンセル';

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
  String get close => '閉じる';

  @override
  String get confirm => '確認しました';

  @override
  String get confirmPasswordHint => 'パスワードを確認する';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmed';

  @override
  String get confirmedMaturing => '確認済み · 成熟中';

  @override
  String get confirming => 'confirming';

  @override
  String contactAdded(String contactName) {
    return '$contactNameが連絡先に追加されました。';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address address copied';
  }

  @override
  String get contactExists => '既に存在する連絡先です';

  @override
  String get contactHeader => '連絡先';

  @override
  String get contactInvalid => '連絡先名が無効です';

  @override
  String get contactNameHint => '@に続けて名前を入力';

  @override
  String get contactNameMissing => 'この連絡先の名前を入力してください';

  @override
  String contactRemoved(String contactName) {
    return '$contactNameが連絡先から削除されました！';
  }

  @override
  String get contactsHeader => '連絡先';

  @override
  String get contactsImportErr => '連絡先をインポートできませんでした';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContactsの連絡先を正常にインポートしました。';
  }

  @override
  String get copied => 'コピー済み';

  @override
  String get copy => 'コピーする';

  @override
  String get copyAddress => 'アドレスをコピーする';

  @override
  String get copyErrorButton => 'Copy Error';

  @override
  String get createAPasswordHeader => 'パスワードを作成する';

  @override
  String get createPasswordFirstParagraph =>
      'パスワードを設定してウォレットのセキュリティを追加することができます。';

  @override
  String get createPasswordHint => 'パスワードを作成する';

  @override
  String get createPasswordSecondParagraph =>
      'パスワードの設定は任意ですが、いずれにしてもウォレットはピンまたは生体認証で保護されます。';

  @override
  String get createPasswordSheetHeader => '作成する';

  @override
  String get currency => 'Currency';

  @override
  String get currencyPoweredBy => 'Powered by CoinGecko';

  @override
  String get defaultAccountName => 'メインアカウント';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'アカウント$addressIndex';
  }

  @override
  String get defaultWalletName => 'My Wallet';

  @override
  String get disablePasswordSheetHeader => '無効にする';

  @override
  String get disablePasswordSuccess => 'パスワードの無効化に成功しました。';

  @override
  String get disableWalletPassword => 'ウォレットのパスワードを無効にする';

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
  String get encryptionFailedError => 'ウォレットパスワードの作成に失敗しました。';

  @override
  String get enterAddress => 'アドレスを入力する';

  @override
  String get enterAmount => '金額を入力する';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Enter Note';

  @override
  String get enterPasswordHint => 'パスワードを入力する';

  @override
  String get errorMessageCopied => 'Error message copied to clipboard';

  @override
  String get exampleCardIntro => 'ナトリアムへようこそ。 ナノを受け取ると、トランザクションは次のように表示されます。';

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
  String get fingerprintSeedBackup => 'シードをバックアップする認証を行います。';

  @override
  String get goBackButton => '戻る';

  @override
  String get gotItButton => '了解しました';

  @override
  String get import => 'インポート';

  @override
  String get importSecretPhrase => 'シークレットフレーズをインポートする';

  @override
  String get importSecretPhraseHint =>
      '以下に24語のシークレットフレーズを入力してください。各単語はスペースで区切ります。';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'ウォレットをインポートする';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => '今すぐ';

  @override
  String get insufficientBalance => '残高不足です';

  @override
  String get insufficientBalanceDetails =>
      'You don\'t have enough HTN for this transaction';

  @override
  String get invalidAddress => '入力したアドレスが無効です';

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
  String get invalidPassword => 'パスワードが無効です';

  @override
  String get hoosatDevFund => 'Hoosat Dev Fund';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => '言語';

  @override
  String get loadingTransactions => 'Loading Transactions...';

  @override
  String get lockAppSetting => '起動時に認証する';

  @override
  String get locked => 'ロック済み';

  @override
  String get loggingOutMessage => 'Logging out...';

  @override
  String get logout => 'ログアウト';

  @override
  String get logoutDialogContent =>
      'Are you sure you want to logout from this wallet?';

  @override
  String get logoutOrSwitchWallet => 'Logout / Switch Wallet';

  @override
  String get manage => '管理';

  @override
  String get manualEntry => '手動で入力';

  @override
  String get networkHeader => 'Network';

  @override
  String get newAddress => 'New Address';

  @override
  String get newWallet => '新しいウォレットを作成する';

  @override
  String get nextButton => '次へ';

  @override
  String get no => 'いいえ';

  @override
  String get noContactsExport => 'エクスポートする連絡先はありません。';

  @override
  String get noContactsImport => 'インポートする新しい連絡先はありません。';

  @override
  String get noQrCodeFound => 'No QR code found';

  @override
  String get noSkipButton => 'いいえ、スキップする';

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
  String get off => 'オフ';

  @override
  String get on => 'オン';

  @override
  String get paperWallet => 'ペーパーウォレット';

  @override
  String get passwordBlank => 'パスワードは空欄にできません';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Natriumを開く際にパスワードを必要としなくなります。';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'このパスワードはNatriumを開く際に必要となります。';

  @override
  String get passwordsDontMatch => 'パスワードが一致しません';

  @override
  String get pasteMnemonicError =>
      'Clipboard content is not a valid secret phrase';

  @override
  String get pending => 'pending';

  @override
  String get pinConfirmError => '暗証番号が一致しません';

  @override
  String get pinConfirmTitle => '暗証番号が正しいことを確認しました';

  @override
  String get pinCreateTitle => '6桁の暗証番号を作成する';

  @override
  String get pinEnterTitle => '暗証番号を入力してください';

  @override
  String get pinInvalid => '入力した暗証番号が無効です';

  @override
  String get pinMethod => 'ピン';

  @override
  String get pinSeedBackup => 'シードをバックアップするため暗証番号を入力して下さい';

  @override
  String get preferences => '設定';

  @override
  String get privacyPolicy => '個人情報保護方針';

  @override
  String get qrInvalidAddress => 'QRコードに正しい送金先が含まれていません。';

  @override
  String get qrInvalidSeed => 'QRコードに有効なシードまたは秘密キーが含まれていません';

  @override
  String get qrMnemonicError => 'QRに有効なシークレットフレーズが含まれていません';

  @override
  String get receive => '着金';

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
  String get received => '着金済み';

  @override
  String get removeContact => '連絡先を削除します';

  @override
  String removeContactConfirmation(String contactName) {
    return '$contactNameを削除してもよろしいですか？';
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
  String get requireAPasswordToOpenHeader => 'Natriumを開く際にパスワードを要求しますか?';

  @override
  String get restartSetupButton => 'Restart Setup';

  @override
  String get scanQrCode => 'QRコードをスキャン';

  @override
  String get scanQrCodeError => 'Failed to parse qr code';

  @override
  String get scanFromImage => '画像からスキャン';

  @override
  String get toggleFlash => 'ライトのオン/オフ';

  @override
  String get riskDisclosureHeader => 'はじめる前に';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Walletはノンカストディアル型のウォレットです。シークレットフレーズと秘密鍵は、この端末上でのみ生成・保存されます。私たちがそれらを見ることはなく、サーバーに保存することもなく、あなたに代わって復元することもできません。';

  @override
  String get riskDisclosureWarning =>
      'シークレットフレーズを紛失した場合、パスワードの再設定はできず、資金を取り戻せるサポートチームも存在しません。安全に保管する責任はすべてあなたにあります。';

  @override
  String get riskDisclosureAccept => '理解しました。続行';

  @override
  String get secretInfo =>
      '次の画面で、シークレットフレーズが表示されます。資金にアクセスするためのパスワードです。バックアップして、誰とも共有しないでください。';

  @override
  String get secretInfoHeader => '安全のために';

  @override
  String get secretPhrase => 'シークレットフレーズ';

  @override
  String get verifyBackupTitle => 'バックアップを確認';

  @override
  String get verifyBackupInstruction =>
      'シークレットフレーズを保存したことを確認するため、各位置の正しい単語を選んでください。';

  @override
  String verifyBackupWordPrompt(int index) {
    return '$index番目の単語は何ですか？';
  }

  @override
  String get verifyBackupWrongAnswer => '少し違います。バックアップを確認してもう一度お試しください。';

  @override
  String get secretPhrase12Words => '12単語';

  @override
  String get secretPhrase24Words => '24単語';

  @override
  String get secretWarning =>
      'デバイスを紛失したり、アプリケーションをアンインストールした場合、資金を回収するためにシークレットフレーズまたはシードが必要になります！';

  @override
  String get securityHeader => 'セキュリティ';

  @override
  String get securitySettingsBiometrics => 'セキュリティ設定にアクセスするには認証してください';

  @override
  String get securitySettingsPin => 'セキュリティ設定にアクセスするにはPINを入力してください';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'メッセージに署名';

  @override
  String get signMessageCopySignature => '署名をコピー';

  @override
  String get signMessageDescription => 'ウォレットのアドレスのいずれかでメッセージに署名します';

  @override
  String get signMessageHint => '署名するメッセージを入力';

  @override
  String get signMessageSignatureCopied => '署名をコピーしました';

  @override
  String get signMessageSigned => 'メッセージに署名しました';

  @override
  String get signMessageTooLong => 'メッセージが長すぎます';

  @override
  String get seedInvalid => 'シードが無効です';

  @override
  String get nodeUnreachable => 'ノードに接続できません。残高が古い可能性があります。';

  @override
  String get nodeUnreachableRetry => '再試行';

  @override
  String get send => '送金';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'エラーが発生しました。後で再び実行してください。';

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
  String get sending => '送金金額';

  @override
  String get sent => '送金した';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'ウォレットのパスワードを作成する';

  @override
  String get setPasswordSuccess => 'パスワードの設定に成功しました。';

  @override
  String get setWalletPassword => 'ウォレットのパスワードを作成する';

  @override
  String get settingsHeader => '設定';

  @override
  String get settingsTransfer => 'ペーパーウォレットから読み込む';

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
  String get systemDefault => 'システムのデフォルト言語';

  @override
  String get tapToHide => 'タップして非表示にする';

  @override
  String get tapToReveal => 'タップして表示する';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeHeader => '壁紙';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get toggleTheme => 'テーマを切り替え';

  @override
  String get thisWallet => '#This Wallet';

  @override
  String get to => '送金先';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts => '既定のロック解除の失敗回数を超えています。';

  @override
  String get totalValue => 'Total Value';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => '転送';

  @override
  String get transferClose => '任意の場所をタップしてウィンドウを閉じます。';

  @override
  String transferComplete(String amount) {
    return '$amount ナノがナトリアムウォレットに正常に転送されました。\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '残高$amount ナノのウォレットが検出されました。\n';
  }

  @override
  String get transferConfirmInfoSecond => '確認をタップして資金を転送します。\n';

  @override
  String get transferConfirmInfoThird => '転送が完了するまでに数秒かかる場合があります。';

  @override
  String get transferError => '転送中にエラーが発生しました。後で再び実行してください。';

  @override
  String get transferHeader => '資金を転送する';

  @override
  String transferIntro(String button) {
    return 'このプロセスにより、資金がペーパーウォレットからNatriumウォレットに転送されます。\n \n$button「％1」ボタンをタップして開始します。';
  }

  @override
  String get transferLoading => '転送中';

  @override
  String get transferManualHint => 'シードを入力してください。';

  @override
  String get transferNoFunds => 'このシードにはナノが含まれていません';

  @override
  String get transferQrScanError => 'このQRコードには有効なシードが含まれていません。';

  @override
  String get transferQrScanHint => 'ナノ \n シードまたは秘密キーをスキャンします';

  @override
  String get unconfirmed => 'unconfirmed';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'unknown';

  @override
  String get unlock => 'ロックを解除する';

  @override
  String get unlockBiometrics => 'ナトリアムのロックを解除するよう認証する';

  @override
  String get unlockPin => 'ピンを入力してナトリアムのロックを解除する';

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
  String get warning => '警告';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of Hoosat Mobile - the mobile wallet for Hoosat';
  }

  @override
  String get welcomeText => 'ナトリアムへようこそ。最初に、新しいウォレットを作成するか、既存のウォレットをインポートします。';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$minutesString';
  }

  @override
  String get yes => 'はい';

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
      '小さな未使用アウトプット（UTXO）が多数あります。統合すると、それらをより少数の大きなUTXOにまとめ、今後の送金が速くなり、手数料が低くなる場合があります。この操作は1件以上のトランザクションを作成し、ネットワーク手数料が発生します。';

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
  String get fundsStillConfirmingTitle => '資金はまだ承認中です';

  @override
  String get fundsStillConfirmingBody =>
      'このアカウントの一部の資金は、受け取ってから間もないため、まだ送金できません。ネットワークではまず短い成熟待ち時間（通常は数分）が必要です。しばらく待ってからもう一度お試しいただくか、成熟済みの資金がある別のアカウントから送金してください。';

  @override
  String get fundsStillConfirmingSwitchAccount => 'アカウントを切り替え';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => 'メインに集める';

  @override
  String get moveToMainDescription => '他のすべてのアドレスの残高をメインアドレスにまとめます';

  @override
  String get moveToMainConfirmation => 'すべてをメインに移動しますか？';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return '$count個の他のアドレスから$amount $symbolをメインアドレスに移動します。1件以上のトランザクションが作成され、ネットワーク手数料がかかります。';
  }

  @override
  String get moveToMainNothingToMove => 'すべてのアドレスの残高はすでにメインにあります';

  @override
  String get movingToMain => 'メインに集めています';

  @override
  String get moveToMainSuccess => 'メインへの移動に成功しました';

  @override
  String get moveToMainFailure => 'メインへの移動に失敗しました';

  @override
  String get moveToMainUppercased => '移動';

  @override
  String get manageAccounts => 'アカウント';

  @override
  String get manageAccountsDescription => '名前付きアドレスの追加と管理';

  @override
  String get mainAccountLabel => 'メイン';

  @override
  String get archiveAction => 'アーカイブ';

  @override
  String get restoreAction => '復元';

  @override
  String get archivedAccountsHeader => 'アーカイブ済み';

  @override
  String get noAdditionalAccountsYet => '追加のアカウントはまだありません';

  @override
  String get renameAccount => 'アカウント名を変更';

  @override
  String get accountLabelHint => 'アカウント名';

  @override
  String get saveUppercased => '保存';

  @override
  String get addUppercased => '追加';

  @override
  String get sendFromLabel => '送金元';

  @override
  String get sendFromAny => 'すべて';

  @override
  String get home => 'ホーム';

  @override
  String get activity => 'アクティビティ';

  @override
  String get totalBalance => '合計残高';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return '今すぐ使える額 $spendable · 着金待ち $arriving $symbol';
  }

  @override
  String get homeArrivingSoon => '着金待ちのコインはあなたのもので、まもなく使えるようになります。';

  @override
  String homeArrivingReadyIn(String time) {
    return '着金待ちのコインは$time後に使えるようになります。';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return '今すぐ使える額は$amountです。残りは$time後に使えます。';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return '今すぐ使える額は$amountです。残りはまだ着金待ちです。';
  }

  @override
  String get txTagWaiting => '承認待ち';

  @override
  String get txTagStatusUnknown => '状態不明';

  @override
  String get txTagNotAccepted => '承認されず';

  @override
  String txTagConfirmingOf(String n, String total) {
    return '確認中 $n / $total';
  }

  @override
  String get submittedTo => '送信先';

  @override
  String get testConnection => '接続をテスト';

  @override
  String get accountsOtherWalletHeader => '別のウォレットから保存（表示のみ）';

  @override
  String get accountsOtherWalletNote =>
      'このウォレットではこれらを使えないため、合計には含まれません。使うには、これらが属するウォレットを開いてください。';

  @override
  String get noActivityTitle => 'アクティビティはまだありません';

  @override
  String get txTypeSent => '送金済み';

  @override
  String get txTypeReceived => '受取済み';

  @override
  String get txTypeThisWallet => 'ウォレット内';

  @override
  String get txTypeMerged => '統合したコイン';

  @override
  String get noActivityMessage => 'HTNを送金または受け取ると、ここに表示されます。';

  @override
  String get seeAll => 'すべて表示';

  @override
  String get show => '表示';

  @override
  String get myAccounts => 'マイアカウント';

  @override
  String homeGreeting(String walletName) {
    return 'こんにちは、$walletName';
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
  String get importOptionStandardWalletTitle => '標準ウォレットをインポート';

  @override
  String get importOptionStandardWalletDescription =>
      '標準の導出方式による12語または24語のウォレット（BIP39パスフレーズは任意）';

  @override
  String get importOptionLegacyWalletTitle => '旧型ウォレットをインポート';

  @override
  String get importOptionLegacyWalletDescription =>
      '旧式の導出方式による12語のウォレット（旧Web WalletおよびKDXと互換）';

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
  String get changeAddressModeTitle => 'おつりアドレスの動作';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      '各アドレスがそれぞれの残高を保持し、おつりはそのまま残ります';

  @override
  String get changeAddressModeDescriptionPrivate =>
      '毎回新しいアドレスを使用します（プライベート、残高は分散します）';

  @override
  String get changeAddressModeDialogTitle => 'おつりアドレスの動作';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress => '各アドレスに残高を保持';

  @override
  String get changeAddressModeDialogOptionPrivate => 'プライベート';

  @override
  String get requestPasswordHeader => 'パスワードを要求';

  @override
  String get requestPasswordAtLaunch => '起動時';

  @override
  String get requestPasswordWhenLocked => 'ロック時';

  @override
  String get requestPasswordWhenSigning => '署名時';

  @override
  String get importWalletAdvancedOptions => '詳細オプション';

  @override
  String get bip39Passphrase => 'BIP39パスフレーズ';

  @override
  String get bip39PassphraseWarning =>
      '注意：これはウォレットのパスワードではありません。BIP39パスフレーズが異なると、別のウォレットが開きます。';

  @override
  String get bip39PassphraseEnter => 'パスフレーズを入力';

  @override
  String get bip39PassphraseConfirm => 'パスフレーズを確認';

  @override
  String get bip39PassphraseMismatch => 'パスフレーズが一致しません！';

  @override
  String get bip39PassphraseNote => 'BIP39パスフレーズ付きウォレット。';

  @override
  String get feePriorityHint => '優先手数料を入力';

  @override
  String get feeBaseUppercase => '基本手数料';

  @override
  String get feePriorityUppsercase => '優先手数料';

  @override
  String get feeUpdateAddressError => '送金先アドレスを認識できませんでした';

  @override
  String get feeUpdateRebuildError => 'トランザクションを再構築できませんでした';

  @override
  String get feeUpdateRebuildError2 => '新しい手数料でトランザクションを再構築できませんでした';

  @override
  String get feeUpdateError => '手数料を更新できませんでした';

  @override
  String get feeUpdate => '手数料を更新';

  @override
  String get feeUpdateTitle => '手数料を更新中';

  @override
  String get feeSheetRecommendedPriority => '推奨の優先手数料';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return '新しい優先手数料は$amount $symbol以上にする必要があります';
  }

  @override
  String get txPending => '保留中';

  @override
  String get txPendingMessage => 'このトランザクションは保留中です';

  @override
  String get txPendingTitle => '保留中のトランザクション';

  @override
  String get txPendingContent => 'メモリプールに保留中のトランザクションがあります。';

  @override
  String get txPendingActionUpdateFee => 'トランザクション手数料を更新';

  @override
  String get txPendingActionRbf => '手数料で置き換え (RBF)';

  @override
  String get txInMempool => 'メモリプール内';

  @override
  String get utxoSelectionTitle => 'UTXOを選択';

  @override
  String get utxoSelectionHint => 'UTXOをさらに選択してください';

  @override
  String get quantumSafeBadge => '量子耐性';

  @override
  String get receiveQuantumNote =>
      'このアドレスには追加のセキュリティ層があります。一部のウォレットや取引所はまだこのアドレスに送金できません。支払いが通らない場合は、代わりに標準アドレスをお使いください。';

  @override
  String get receiveUseStandard => '代わりに標準アドレスを使う';

  @override
  String get receiveUseQuantum => '量子耐性アドレスを使う';

  @override
  String get receiveStandardWarning =>
      '標準アドレスはどこでも使えますが、追加のセキュリティ層はありません。ここで受け取ったコインは、アップグレードするまで標準アドレスに残ります。';

  @override
  String get upgradeQuantumTitle => 'ウォレットのセキュリティを強化しましょう';

  @override
  String get upgradeQuantumCardText =>
      'コインに追加のセキュリティ層を。1回タップするだけで、あとはアプリにおまかせください。';

  @override
  String get upgradeQuantumButton => 'アップグレード';

  @override
  String get upgradeQuantumContinue => '続ける';

  @override
  String get upgradeQuantumStop => '停止';

  @override
  String get upgradeQuantumExplain =>
      '量子耐性アドレスは、コインに追加のセキュリティ層を加えます。アップグレードすると、コインは標準アドレスからあなた自身の量子耐性アドレスに移されます。これは任意で、その間もコインはずっとあなたの管理下にあります。';

  @override
  String upgradeQuantumFee(String symbol) {
    return '移すコイン1枚ごとに、少額のネットワーク手数料がかかります（約 0.0001 $symbol）。';
  }

  @override
  String get upgradeQuantumKeepOpen => '数分かかることがあります。アプリを開いたままにしてください。';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '標準アドレスに $count 枚（$amount $symbol）';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '量子耐性アドレスに $count 枚';
  }

  @override
  String get upgradeQuantumAllSafe => 'すべてのコインに追加のセキュリティ層があります。';

  @override
  String get upgradeQuantumDone => '完了しました。コインに追加のセキュリティ層が加わりました。';

  @override
  String get upgradeQuantumMoreOptions => 'その他のオプション';

  @override
  String get upgradeQuantumAmountLabel => 'この金額くらいだけアップグレード（任意）';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'このウォレットは追加の秘密の言葉（パスフレーズ）を使っているため、量子耐性アップグレードは利用できません。ほかのHoosatウォレットではそのコインを開けなくなるためです。コインは安全で、ウォレットはこれまでどおり使えます。追加のセキュリティを加えるには、新しいウォレットを作成してコインをそちらに送ってください。';

  @override
  String get upgradeQuantumBlockedViewOnly => 'これは閲覧専用のウォレットなので、アップグレードできません。';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'この古いタイプのウォレットはアップグレードできません。追加のセキュリティを加えるには、新しいウォレットを作成してコインをそちらに送ってください。';

  @override
  String get upgradeQuantumSetupFailed =>
      '追加のセキュリティ用アドレスを準備できませんでした。コインは移動していません。接続を確認して、1分ほどしてからもう一度お試しください。';

  @override
  String get standardFirstTitle => '標準アドレスを先に表示';

  @override
  String get standardFirstOn =>
      'オン。着金画面は標準アドレスで開きます。量子耐性アドレスもそのまま使え、いつでも切り替えられます。';

  @override
  String get standardFirstOff => 'オフ。着金画面は量子耐性アドレスで開き、標準アドレスへ切り替えるスイッチがあります。';

  @override
  String get upgradeQuantumNoDestination =>
      'コインの移動先が見つかりませんでした。コインは移動していません。このウィンドウを閉じて、1分ほどしてからもう一度お試しください。';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$total 枚中あと $left 枚を移します';
  }

  @override
  String get walletSetupQuantum => '量子耐性アドレスを設定中…';

  @override
  String get newStandardWalletAdvanced => '詳細設定：標準ウォレットを作成';

  @override
  String get newStandardWalletNote =>
      '標準ウォレットには追加のセキュリティ層がありません。いつでもアップグレードできます。';

  @override
  String get upgradeQuantumAccountsNote => '各アカウントは、同じ名前の量子耐性アカウントに移行します。';

  @override
  String get upgradeQuantumChooseCoins => 'アップグレードするコインを選択';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count 枚を選択中';
  }

  @override
  String get scopeMainStandard => 'メイン (標準)';

  @override
  String get scopeMainQuantum => 'メイン (量子耐性)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (標準)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (量子耐性)';
  }

  @override
  String get accountsTabQuantum => '量子耐性';

  @override
  String get accountsTabStandard => '標準';

  @override
  String get accountsQuantumIntro => 'これらのアカウントには追加のセキュリティ層があります（量子耐性アドレス）。';

  @override
  String get accountsStandardIntro =>
      'これらのアカウントは標準アドレスを使っています。アップグレードすると、追加のセキュリティ層を加えられます。';

  @override
  String get accountsUpgradeStandard => '量子耐性にアップグレード';

  @override
  String get accountsQuantumNotReady => 'このウォレットには、まだ量子耐性アドレスがありません。';

  @override
  String get upgradeQuantumReadyNothing => '量子耐性アドレスの準備ができました。移すものはありませんでした。';
}
