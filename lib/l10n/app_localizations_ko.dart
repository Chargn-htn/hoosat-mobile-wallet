// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get account => '계정';

  @override
  String get accounts => '계정';

  @override
  String get ackBackedUp => '비밀 문구를 백업했는지 확실합니까?';

  @override
  String get add => '추가';

  @override
  String get addAccount => '계정 추가';

  @override
  String get addContact => '연락처 추가';

  @override
  String get addNode => '노드 추가';

  @override
  String get addNodeFailed => 'Hoosat 노드 추가 실패';

  @override
  String addNodeFailedMessage(String error) {
    return '$error';
  }

  @override
  String get addNodeSuccess => '노드 추가 성공했습니다';

  @override
  String get addingNodeMessage => '노드와 통신하는 동안 잠시 기다려주세요';

  @override
  String get addingNodeTitle => '노드 추가 중';

  @override
  String get address => '주소';

  @override
  String get addressCopied => '주소가 복사되었습니다 ';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => '주소를 입력하세요';

  @override
  String get addressMising => '주소를 입력하세요';

  @override
  String get addressShare => '주소 공유하기';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => '고급';

  @override
  String get amount => '금액';

  @override
  String amountConfirm(String amount, String coin) {
    return '금액 $amount $coin';
  }

  @override
  String get amountMissing => '금액을 입력하세요';

  @override
  String get amountZero => '금액은 0이 될 수 없습니다';

  @override
  String get areYouSure => '확실합니까?';

  @override
  String get authBiometricMessage => '지갑을 추가하려면 인증하세요';

  @override
  String get authMethod => '인증 방법';

  @override
  String get authPinMessage => '지갑을 추가하려면 PIN을 입력하세요';

  @override
  String get autoLockHeader => '자동 잠금';

  @override
  String get available => '사용 가능';

  @override
  String get back => '뒤로';

  @override
  String get backupConfirmButton => '백업을 했습니다';

  @override
  String get backupSecretPhrase => '비밀 문구를 백업';

  @override
  String get missingSecretPhrase => '비밀 문구가 없습니다';

  @override
  String get biometricsMethod => '생체 인식';

  @override
  String get blockExplorer => '블록 탐색기';

  @override
  String get cancel => '취소';

  @override
  String get change => '변경';

  @override
  String get changeAddress => '주소 변경';

  @override
  String get changeAddressCopied => '주소 변경이 복사되었습니다';

  @override
  String get changeIndex => '인덱스 변경';

  @override
  String changeIndexParam(String addressIndex) {
    return '$addressIndex 변경';
  }

  @override
  String get checkCameraPermission => '카메라 권한을 확인하세요';

  @override
  String get clipboardEmpty => '클립보드가 비어 있습니다';

  @override
  String get close => '닫기';

  @override
  String get confirm => '확인';

  @override
  String get confirmPasswordHint => '비밀번호 확인';

  @override
  String confirmations(String confirmations) {
    return '$confirmations 확인 완료';
  }

  @override
  String get confirmed => '확인 완료';

  @override
  String get confirmedMaturing => '확인됨 · 성숙 중';

  @override
  String get confirming => '확인 중입니다';

  @override
  String contactAdded(String contactName) {
    return '$contactName 님이 연락처에 추가되었습니다.';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address  주소가 복사되었습니다';
  }

  @override
  String get contactExists => '이미 존재하는 연락처';

  @override
  String get contactHeader => '연락처';

  @override
  String get contactInvalid => '잘못된 연락처 입력';

  @override
  String get contactNameHint => '이름 입력 @';

  @override
  String get contactNameMissing => '내보낼 연락처가 존재하지 않습니다.';

  @override
  String contactRemoved(String contactName) {
    return '$contactName 님이 연락처에서 삭제되었습니다!';
  }

  @override
  String get contactsHeader => '연락처';

  @override
  String get contactsImportErr => '연락처를 가져오지 못했습니다.';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts개의 연락처를 성공적으로 가져왔습니다.';
  }

  @override
  String get copied => '복사되었습니다';

  @override
  String get copy => '복사하기';

  @override
  String get copyAddress => '주소 복사';

  @override
  String get copyErrorButton => '복사 오류';

  @override
  String get createAPasswordHeader => '비밀번호를 생성하세요';

  @override
  String get createPasswordFirstParagraph => '지갑에 추가적인 보안을 위해 비밀번호를 생성할 수 있습니다';

  @override
  String get createPasswordHint => '비밀번호를 생성하세요';

  @override
  String get createPasswordSecondParagraph =>
      'Password is optional, and your wallet will be protected with your PIN or biometrics regardless.';

  @override
  String get createPasswordSheetHeader => '생성하기';

  @override
  String get currency => '통화';

  @override
  String get currencyPoweredBy => 'Powered by CoinGecko';

  @override
  String get defaultAccountName => '주소 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return '받기 $addressIndex';
  }

  @override
  String get defaultWalletName => '내 지갑';

  @override
  String get disablePasswordSheetHeader => '비활성화';

  @override
  String get disablePasswordSuccess => '비밀번호가 비활성화되었습니다';

  @override
  String get disableWalletPassword => '지갑 비밀번호를 비활성화하기';

  @override
  String get doContinue => '계속';

  @override
  String get donate => '기부하기';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => '다시 보지 않기';

  @override
  String get emptyCardIntroUtxos => '이것은 UTXOs 탭입니다. 지갑 내의 모든 UTXO가 여기에 표시됩니다';

  @override
  String get emptyResult => '결과가 없습니다';

  @override
  String get emptyWalletName => '지갑 이름은 비워둘 수 없습니다';

  @override
  String get encryptionFailedError => '지갑 비밀번호 설정에 실패했습니다';

  @override
  String get enterAddress => '주소를 입력하세요';

  @override
  String get enterAmount => '금액을 입력하세요';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => '노트를 입력하세요';

  @override
  String get enterPasswordHint => '비밀번호를 입력하세요';

  @override
  String get errorMessageCopied => '오류 메시지가 클립보드에 복사되었습니다';

  @override
  String get exampleCardIntro =>
      'Hoosat에 오신 것을 환영합니다. HTN를 받으시면 거래가 다음과 같이 표시됩니다.';

  @override
  String get export => '내보내기';

  @override
  String get fee => '수수료';

  @override
  String feeConfirm(String amount, String coin) {
    return '수수료 $amount $coin';
  }

  @override
  String get feeTitle => '수수료';

  @override
  String get fetchingTransactions => '거래 내역 가져오는 중';

  @override
  String get fingerprintSeedBackup => '지문을 확인하여 시드 지갑를 백업하세요';

  @override
  String get goBackButton => '뒤로 가기';

  @override
  String get gotItButton => '알겠습니다!';

  @override
  String get import => '가져오기';

  @override
  String get importSecretPhrase => '씨앗구를 가져오기';

  @override
  String get importSecretPhraseHint => '아래에 24단어 비밀 문구를 입력하세요';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => '기존 지갑';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => '즉시';

  @override
  String get insufficientBalance => '잔액이 부족합니다';

  @override
  String get insufficientBalanceDetails => '이 거래에는 충분한 HTN가 없습니다';

  @override
  String get invalidAddress => '목적지 주소가 잘못되었습니다';

  @override
  String get invalidAmount => '유효하지 않은 금액입니다';

  @override
  String get invalidChecksumMessage => '비밀 문구가 올바르게 입력되었는지\n 확인해주세요!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => '유효하지 않은 목적지 주소입니다';

  @override
  String get invalidPassword => '유효하지 않은 비밀번호입니다';

  @override
  String get hoosatDevFund => 'Hoosat 개발자 기금';

  @override
  String get hoosatMobile => 'Hoosat Mobile 지갑';

  @override
  String get language => '언어';

  @override
  String get loadingTransactions => '거래 내역을 불러오는 중...';

  @override
  String get lockAppSetting => '시작 시 인증하기';

  @override
  String get locked => '잠김';

  @override
  String get loggingOutMessage => '로그아웃 중...';

  @override
  String get logout => '로그 아웃';

  @override
  String get logoutDialogContent => '이 지갑에서 로그아웃하시겠습니까?';

  @override
  String get logoutOrSwitchWallet => '로그아웃 / 지갑 전환';

  @override
  String get manage => '설정';

  @override
  String get manualEntry => '수동 입력';

  @override
  String get networkHeader => '네트워크';

  @override
  String get newAddress => '새로운 주소';

  @override
  String get newWallet => '새 지갑';

  @override
  String get nextButton => '다음';

  @override
  String get no => '아니요';

  @override
  String get noContactsExport => '내보낼 연락처가 존재하지 않습니다.';

  @override
  String get noContactsImport => '가져올 연락처를 찾을 수 없습니다.';

  @override
  String get noQrCodeFound => 'QR 코드를 찾을 수 없습니다';

  @override
  String get noSkipButton => '아니요, 건너뛰기';

  @override
  String get noUppercase => '아니요';

  @override
  String get nodeAddress => 'Hoosat 노드';

  @override
  String get nodeDeleteMessage => '삭제하시겠습니까?';

  @override
  String get nodeDeleteTitle => 'Hoosat 노드 설정을 삭제하시겠습니까?';

  @override
  String get nodeNameEmpty => '노드 이름은 비워둘 수 없습니다';

  @override
  String get nodeNameHint => '노드 이름을 입력하세요';

  @override
  String get nodeUrlHint => '노드 URL을 입력하세요';

  @override
  String get nodeUrlInvalid => '유효하지 않은 노드 URL입니다';

  @override
  String get nodesSheetTitle => 'Hoosat 노드';

  @override
  String get off => '끄기';

  @override
  String get on => '켜기';

  @override
  String get paperWallet => '지갑 종이';

  @override
  String get passwordBlank => '비밀번호는 비워둘 수 없습니다';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      '이 지갑을 열 때 비밀번호가 필요하지 않습니다';

  @override
  String get passwordWillBeRequiredToOpenParagraph => '이 지갑을 열려면 이 암호가 필요합니다';

  @override
  String get passwordsDontMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get pasteMnemonicError => '클립보드 내용은 유효한 비밀 문구가 아닙니다';

  @override
  String get pending => '보류 중입니다';

  @override
  String get pinConfirmError => '비밀번호가 일치하지 않습니다';

  @override
  String get pinConfirmTitle => '비밀번호를 확인 하세요';

  @override
  String get pinCreateTitle => '6자리 비밀번호를 만드세요';

  @override
  String get pinEnterTitle => '비밀번호를 입력 하세요';

  @override
  String get pinInvalid => '잘못된 비밀번호가 입력되었습니다.';

  @override
  String get pinMethod => '비밀번호';

  @override
  String get pinSeedBackup => '시드 지갑 를 보시려면 비밀번호을 입력하세요';

  @override
  String get preferences => '환경 설정';

  @override
  String get privacyPolicy => '개인 정보 보호 정책';

  @override
  String get qrInvalidAddress => 'QR 코드에 유효한 주소가 포함되어 있지 않습니다';

  @override
  String get qrInvalidSeed => 'QR 코드에 유효한 시드 또는 개인 키가 포함되어 있지 않습니다';

  @override
  String get qrMnemonicError => 'QR 코드에 유효한 비밀 문구가 포함되어 있지 않습니다';

  @override
  String get receive => '받기';

  @override
  String get receiveAddress => '받는 주소';

  @override
  String get receiveAddressCopied => '받는 주소가 복사되었습니다';

  @override
  String get receiveIndex => '받는 인덱스';

  @override
  String receiveIndexParam(String addressIndex) {
    return '받는 $addressIndex';
  }

  @override
  String get received => '수신 완료';

  @override
  String get removeContact => '연락처 삭제';

  @override
  String removeContactConfirmation(String contactName) {
    return '$contactName 을 (를) 삭제 하시겠습니까?';
  }

  @override
  String get removeWalletAction => '지갑 삭제';

  @override
  String get removeWalletBiometricsMessage => '인증하여 지갑을 삭제하세요';

  @override
  String get removeWalletDetail =>
      'Removing this wallet will remove the Secret Phrase and all wallet-related data from this device. If the Secret Phrase is not backed up, you will never be able to access your funds again.';

  @override
  String get removeWalletPinMessage => '지갑을 삭제하려면 PIN을 입력하세요';

  @override
  String get removeWalletReassurance => '시크릿 구문을 백업했다면 걱정할 필요가 없습니다';

  @override
  String get requireAPasswordToOpenHeader => '이 지갑을 열기 위해 비밀번호를 필요로 하시겠습니까?';

  @override
  String get restartSetupButton => '설정을 다시 시작하시겠습니까?';

  @override
  String get scanQrCode => 'QR 코드를 스캔하세요';

  @override
  String get scanQrCodeError => 'QR 코드를 해석하는 데 실패했습니다';

  @override
  String get scanFromImage => '이미지에서 스캔';

  @override
  String get toggleFlash => '손전등 켜기/끄기';

  @override
  String get riskDisclosureHeader => '시작하기 전에';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet은 비수탁형(non-custodial) 지갑입니다. 비밀 문구와 개인 키는 이 기기에서만 생성되고 저장됩니다. 저희는 이를 절대 볼 수 없고, 어떤 서버에도 저장하지 않으며, 대신 복구해 드릴 수도 없습니다.';

  @override
  String get riskDisclosureWarning =>
      '비밀 문구를 잃어버리면 비밀번호 재설정도, 자금을 되찾아 줄 지원팀도 없습니다. 안전하게 보관할 책임은 전적으로 본인에게 있습니다.';

  @override
  String get riskDisclosureAccept => '이해했습니다. 계속';

  @override
  String get secretInfo =>
      'In the next screen, you will see your secret phrase. It is a password to access your funds. It is crucial that you back it up and never share it with anyone.';

  @override
  String get secretInfoHeader => '안전이 최우선입니다!';

  @override
  String get secretPhrase => '비밀 문구';

  @override
  String get verifyBackupTitle => '백업 확인';

  @override
  String get verifyBackupInstruction =>
      '비밀 문구를 저장했는지 확인하려면 각 위치에 맞는 단어를 선택하세요.';

  @override
  String verifyBackupWordPrompt(int index) {
    return '$index번째 단어는 무엇인가요?';
  }

  @override
  String get verifyBackupWrongAnswer => '정확하지 않습니다. 백업을 확인하고 다시 시도하세요.';

  @override
  String get secretPhrase12Words => '12단어';

  @override
  String get secretPhrase24Words => '24단어';

  @override
  String get secretWarning =>
      '기기를 분실하거나 애플리케이션을 삭제한 경우 자금을 복구하려면 비밀 문구를 필요합니다!';

  @override
  String get securityHeader => '보안';

  @override
  String get securitySettingsBiometrics => '보안 설정에 접근하려면 인증하세요';

  @override
  String get securitySettingsPin => '보안 설정에 접근하려면 PIN을 입력하세요';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => '메시지 서명';

  @override
  String get signMessageCopySignature => '서명 복사';

  @override
  String get signMessageDescription => '지갑 주소 중 하나로 메시지에 서명합니다';

  @override
  String get signMessageHint => '서명할 메시지를 입력하세요';

  @override
  String get signMessageSignatureCopied => '서명이 복사되었습니다';

  @override
  String get signMessageSigned => '메시지에 서명했습니다';

  @override
  String get signMessageTooLong => '메시지가 너무 깁니다';

  @override
  String get seedInvalid => '시드가 부적절합니다';

  @override
  String get nodeUnreachable => '노드에 연결할 수 없습니다. 잔액이 최신이 아닐 수 있습니다.';

  @override
  String get nodeUnreachableRetry => '다시 시도';

  @override
  String get send => '보내기';

  @override
  String get sendConfirm => '보내기';

  @override
  String get sendError => '문제가 발생했습니다. 나중에 다시 시도하시오.';

  @override
  String get sendNote => '노트';

  @override
  String get sendToAddressTitle => 'To';

  @override
  String get sendTxProgressDescription =>
      'Please wait while the transaction is sent';

  @override
  String get sendTxProgressTitle => '거래 전송 중입니다';

  @override
  String get sending => '전송중';

  @override
  String get sent => '전송 완료';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => '비밀번호를 설정하기';

  @override
  String get setPasswordSuccess => '지갑 비밀번호가 설정되었습니다';

  @override
  String get setWalletPassword => '지갑 비밀번호를 설정하기';

  @override
  String get settingsHeader => '설정';

  @override
  String get settingsTransfer => 'Load from Paper Wallet';

  @override
  String get setupFailedMessage => '문제가 발생했습니다';

  @override
  String get shareHoosatMobile => 'Hoosat Mobile 공유 ';

  @override
  String get shareHoosatMobileSubject => 'Check out Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText => 'Hoosat을 확인하세요! Hoosat의 공식 Android 지갑!';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get systemDefault => '전화 언어';

  @override
  String get tapToHide => 'Tap to hide';

  @override
  String get tapToReveal => 'Tap to reveal';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeHeader => '테마';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get toggleTheme => '테마 전환';

  @override
  String get thisWallet => '#This Wallet';

  @override
  String get to => '받는 사람';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts => 'Too many failed unlock attempts.';

  @override
  String get totalValue => 'Total Value';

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
  String get transferHeader => 'Transfer Funds';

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
  String get unlock => '잠금 해제하기';

  @override
  String get unlockBiometrics => 'Authenticate to Unlock Wallet';

  @override
  String get unlockPin => 'Enter PIN to Unlock Wallet';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => '주소 보기';

  @override
  String get viewTransaction => '거래 내역 보기';

  @override
  String get walletAddresses => '지갑 주소들';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => '지갑 이름';

  @override
  String get walletNameDescription => '지갑에 이름을 입력하세요';

  @override
  String get walletNameHint => '지갑 이름';

  @override
  String get walletSetupAddressDiscovery => 'Running Address Discovery';

  @override
  String get walletSetupMessage => 'Setting up wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => '경고';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of Hoosat Mobile - the mobile wallet for Hoosat';
  }

  @override
  String get welcomeText =>
      'Hoosat에 오신 것을 환영합니다. 계속하려면, 새 지갑을 만들거나 기존 지갑을 불러오세요.';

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
  String get yes => '네';

  @override
  String get yesButton => '네';

  @override
  String get yesUppercase => '네';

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
      '많은 소액의 미사용 출력(UTXO)이 있습니다. 통합하면 이를 더 적고 더 큰 UTXO로 합쳐, 향후 전송이 더 빨라지고 수수료가 더 낮아질 수 있습니다. 이 작업은 하나 이상의 트랜잭션을 생성하며 네트워크 수수료가 발생합니다.';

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
  String get fundsStillConfirmingTitle => '자금이 아직 확인 중입니다';

  @override
  String get fundsStillConfirmingBody =>
      '이 계정의 일부 자금은 받은 지 얼마 되지 않아 아직 보낼 수 없습니다. 네트워크는 먼저 짧은 성숙 대기 시간(보통 몇 분)을 요구합니다. 잠시 기다린 후 다시 시도하거나, 성숙한 자금이 있는 다른 계정에서 보내세요.';

  @override
  String get fundsStillConfirmingSwitchAccount => '계정 전환';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => '메인으로 모으기';

  @override
  String get moveToMainDescription => '다른 모든 주소의 잔액을 메인 주소로 옮깁니다';

  @override
  String get moveToMainConfirmation => '모든 것을 메인으로 옮길까요?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return '다른 주소 $count개에서 $amount $symbol을(를) 메인 주소로 옮깁니다. 하나 이상의 트랜잭션이 생성되며 네트워크 수수료가 발생합니다.';
  }

  @override
  String get moveToMainNothingToMove => '모든 주소의 잔액이 이미 메인에 있습니다';

  @override
  String get movingToMain => '메인으로 모으는 중';

  @override
  String get moveToMainSuccess => '메인으로 이동 성공';

  @override
  String get moveToMainFailure => '메인으로 이동 실패';

  @override
  String get moveToMainUppercased => '이동';

  @override
  String get manageAccounts => '계정';

  @override
  String get manageAccountsDescription => '이름이 지정된 주소를 추가하고 관리합니다';

  @override
  String get mainAccountLabel => '메인';

  @override
  String get archiveAction => '보관';

  @override
  String get restoreAction => '복원';

  @override
  String get archivedAccountsHeader => '보관됨';

  @override
  String get noAdditionalAccountsYet => '추가 계정이 아직 없습니다';

  @override
  String get renameAccount => '계정 이름 변경';

  @override
  String get accountLabelHint => '계정 이름';

  @override
  String get saveUppercased => '저장';

  @override
  String get addUppercased => '추가';

  @override
  String get sendFromLabel => '보내는 곳';

  @override
  String get sendFromAny => '모두';

  @override
  String get home => '홈';

  @override
  String get activity => '활동';

  @override
  String get totalBalance => '총 잔액';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return '지금 사용 가능 $spendable · 아직 도착 중 $arriving $symbol';
  }

  @override
  String get homeArrivingSoon => '아직 도착 중인 코인은 본인의 것이며 곧 사용할 수 있습니다.';

  @override
  String homeArrivingReadyIn(String time) {
    return '아직 도착 중인 코인은 $time 후에 사용할 수 있습니다.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return '지금 사용 가능 $amount. 나머지는 $time 후에 사용할 수 있습니다.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return '지금 사용 가능 $amount. 나머지는 아직 도착 중입니다.';
  }

  @override
  String get txTagWaiting => '수락 대기 중';

  @override
  String get txTagStatusUnknown => '상태 알 수 없음';

  @override
  String get txTagNotAccepted => '수락되지 않음';

  @override
  String txTagConfirmingOf(String n, String total) {
    return '확인 중 $n / $total';
  }

  @override
  String get submittedTo => '제출 대상';

  @override
  String get testConnection => '연결 테스트';

  @override
  String get accountsOtherWalletHeader => '다른 지갑에서 저장됨 (보기 전용)';

  @override
  String get accountsOtherWalletNote =>
      '이 지갑은 이 자금을 사용할 수 없으므로 총액에 포함되지 않습니다. 사용하려면 해당 자금이 속한 지갑을 여세요.';

  @override
  String get noActivityTitle => '아직 활동이 없습니다';

  @override
  String get txTypeSent => '보냄';

  @override
  String get txTypeReceived => '받음';

  @override
  String get txTypeThisWallet => '지갑 내부';

  @override
  String get txTypeMerged => '병합된 코인';

  @override
  String get noActivityMessage => 'HTN을 보내거나 받으면 여기에 표시됩니다.';

  @override
  String get seeAll => '모두 보기';

  @override
  String get show => '표시';

  @override
  String get myAccounts => '내 계정';

  @override
  String homeGreeting(String walletName) {
    return '안녕하세요, $walletName님';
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
  String get importOptionStandardWalletTitle => '표준 지갑 가져오기';

  @override
  String get importOptionStandardWalletDescription =>
      '표준 파생 방식의 12 또는 24단어 지갑(BIP39 암호 문구는 선택)';

  @override
  String get importOptionLegacyWalletTitle => '레거시 지갑 가져오기';

  @override
  String get importOptionLegacyWalletDescription =>
      '레거시 파생 방식의 12단어 지갑(이전 Web Wallet 및 KDX와 호환)';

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
  String get changeAddressModeTitle => '거스름돈 주소 동작';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      '각 주소가 자기 잔액을 유지하고 거스름돈은 그대로 남습니다';

  @override
  String get changeAddressModeDescriptionPrivate =>
      '매번 새 주소를 사용합니다 (비공개, 잔액이 분산됨)';

  @override
  String get changeAddressModeDialogTitle => '거스름돈 주소 동작';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress => '각 주소에 잔액 유지';

  @override
  String get changeAddressModeDialogOptionPrivate => '비공개';

  @override
  String get requestPasswordHeader => '비밀번호 요청';

  @override
  String get requestPasswordAtLaunch => '실행 시';

  @override
  String get requestPasswordWhenLocked => '잠겼을 때';

  @override
  String get requestPasswordWhenSigning => '서명할 때';

  @override
  String get importWalletAdvancedOptions => '고급 옵션';

  @override
  String get bip39Passphrase => 'BIP39 암호 문구';

  @override
  String get bip39PassphraseWarning =>
      '참고: 지갑 비밀번호가 아닙니다. BIP39 암호 문구가 다르면 다른 지갑이 열립니다.';

  @override
  String get bip39PassphraseEnter => '암호 문구 입력';

  @override
  String get bip39PassphraseConfirm => '암호 문구 확인';

  @override
  String get bip39PassphraseMismatch => '암호 문구가 일치하지 않습니다!';

  @override
  String get bip39PassphraseNote => 'BIP39 암호 문구가 있는 지갑입니다.';

  @override
  String get feePriorityHint => '우선순위 수수료 입력';

  @override
  String get feeBaseUppercase => '기본 수수료';

  @override
  String get feePriorityUppsercase => '우선순위 수수료';

  @override
  String get feeUpdateAddressError => '수신 주소를 인식하지 못했습니다';

  @override
  String get feeUpdateRebuildError => '트랜잭션을 다시 만들지 못했습니다';

  @override
  String get feeUpdateRebuildError2 => '새 수수료로 트랜잭션을 다시 만들지 못했습니다';

  @override
  String get feeUpdateError => '수수료를 업데이트하지 못했습니다';

  @override
  String get feeUpdate => '수수료 업데이트';

  @override
  String get feeUpdateTitle => '수수료 업데이트 중';

  @override
  String get feeSheetRecommendedPriority => '권장 우선순위 수수료';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return '새 우선순위 수수료는 최소 $amount $symbol 이상이어야 합니다';
  }

  @override
  String get txPending => '보류 중';

  @override
  String get txPendingMessage => '이 트랜잭션은 보류 중입니다';

  @override
  String get txPendingTitle => '보류 중인 트랜잭션';

  @override
  String get txPendingContent => '멤풀에 보류 중인 트랜잭션이 있습니다.';

  @override
  String get txPendingActionUpdateFee => '트랜잭션 수수료 업데이트';

  @override
  String get txPendingActionRbf => '수수료로 교체 (RBF)';

  @override
  String get txInMempool => '멤풀에 있음';

  @override
  String get utxoSelectionTitle => 'UTXO 선택';

  @override
  String get utxoSelectionHint => 'UTXO를 더 선택하세요';

  @override
  String get quantumSafeBadge => '양자 안전';

  @override
  String get receiveQuantumNote =>
      '이 주소에는 추가 보안 계층이 있습니다. 일부 지갑과 거래소는 아직 이 주소로 보낼 수 없습니다. 결제가 되지 않으면 일반 주소를 대신 사용하세요.';

  @override
  String get receiveUseStandard => '대신 일반 주소 사용';

  @override
  String get receiveUseQuantum => '양자 안전 주소 사용';

  @override
  String get receiveStandardWarning =>
      '일반 주소는 어디서나 쓸 수 있지만 추가 보안 계층은 없습니다. 여기서 받은 코인은 업그레이드하기 전까지 일반 주소에 머뭅니다.';

  @override
  String get upgradeQuantumTitle => '지갑에 추가 보안을 더하세요';

  @override
  String get upgradeQuantumCardText =>
      '코인에 추가 보안 계층을 더해 보세요. 한 번만 누르면 나머지는 앱이 알아서 합니다.';

  @override
  String get upgradeQuantumButton => '업그레이드';

  @override
  String get upgradeQuantumContinue => '계속';

  @override
  String get upgradeQuantumStop => '중지';

  @override
  String get upgradeQuantumExplain =>
      '양자 안전 주소는 코인에 추가 보안 계층을 더해 줍니다. 업그레이드하면 코인이 일반 주소에서 나만의 양자 안전 주소로 옮겨집니다. 선택 사항이며, 그동안 코인은 계속 내가 직접 관리합니다.';

  @override
  String upgradeQuantumFee(String symbol) {
    return '코인을 하나 옮길 때마다 소액의 네트워크 수수료가 듭니다(약 0.0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen => '몇 분 걸릴 수 있습니다. 앱을 열어 두세요.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '표준 주소에 코인 $count개 ($amount $symbol)';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '양자 안전 주소에 코인 $count개';
  }

  @override
  String get upgradeQuantumAllSafe => '모든 코인에 추가 보안 계층이 적용되어 있습니다.';

  @override
  String get upgradeQuantumDone => '완료되었습니다. 이제 코인에 추가 보안 계층이 적용되었습니다.';

  @override
  String get upgradeQuantumMoreOptions => '옵션 더 보기';

  @override
  String get upgradeQuantumAmountLabel => '대략 이 금액만 업그레이드 (선택)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      '이 지갑은 추가 비밀 단어(패스프레이즈)를 사용하므로 양자 안전 업그레이드를 이용할 수 없습니다. 다른 Hoosat 지갑에서는 해당 코인을 열 수 없기 때문입니다. 코인은 안전하며 지갑은 이전처럼 작동합니다. 추가 보안을 적용하려면 새 지갑을 만들고 코인을 그곳으로 보내세요.';

  @override
  String get upgradeQuantumBlockedViewOnly => '보기 전용 지갑이라 업그레이드할 수 없습니다.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      '이 오래된 유형의 지갑은 업그레이드할 수 없습니다. 추가 보안을 적용하려면 새 지갑을 만들고 코인을 그곳으로 보내세요.';

  @override
  String get upgradeQuantumSetupFailed =>
      '추가 보안 주소를 준비하지 못했습니다. 이동된 코인은 없습니다. 연결 상태를 확인하고 1분 뒤에 다시 시도해 주세요.';

  @override
  String get standardFirstTitle => '일반 주소를 먼저 표시';

  @override
  String get standardFirstOn =>
      '켜짐. 받기 화면이 일반 주소로 열립니다. 양자 안전 주소도 계속 사용할 수 있으며 언제든 바꿀 수 있습니다.';

  @override
  String get standardFirstOff =>
      '꺼짐. 받기 화면이 양자 안전 주소로 열리며, 일반 주소로 바꾸는 스위치가 있습니다.';

  @override
  String get upgradeQuantumNoDestination =>
      '코인을 옮길 곳을 찾지 못했습니다. 이동된 코인은 없습니다. 이 창을 닫고 1분 뒤에 다시 시도해 주세요.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '옮길 코인 $total개 중 $left개 남음';
  }

  @override
  String get walletSetupQuantum => '양자 안전 주소 설정 중…';

  @override
  String get newStandardWalletAdvanced => '고급: 일반 지갑 만들기';

  @override
  String get newStandardWalletNote =>
      '일반 지갑에는 추가 보안 계층이 없습니다. 언제든지 업그레이드할 수 있습니다.';

  @override
  String get upgradeQuantumAccountsNote => '각 계정은 이름이 같은 양자 안전 계정으로 이동합니다.';

  @override
  String get upgradeQuantumChooseCoins => '업그레이드할 코인 선택';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '코인 $count개 선택됨';
  }

  @override
  String get scopeMainStandard => '메인 (일반)';

  @override
  String get scopeMainQuantum => '메인 (양자 안전)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (일반)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (양자 안전)';
  }

  @override
  String get accountsTabQuantum => '양자 안전';

  @override
  String get accountsTabStandard => '일반';

  @override
  String get accountsQuantumIntro => '이 계정들에는 추가 보안 계층이 있습니다(양자 안전 주소).';

  @override
  String get accountsStandardIntro =>
      '이 계정들은 일반 주소를 사용합니다. 업그레이드하면 추가 보안 계층을 더할 수 있습니다.';

  @override
  String get accountsUpgradeStandard => '양자 안전으로 업그레이드';

  @override
  String get accountsQuantumNotReady => '이 지갑에는 아직 양자 안전 주소가 없습니다.';

  @override
  String get upgradeQuantumReadyNothing => '양자 안전 주소가 준비되었습니다. 옮길 항목이 없었습니다.';
}
