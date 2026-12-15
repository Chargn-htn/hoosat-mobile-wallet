// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get account => 'Fiók';

  @override
  String get accounts => 'Fiókok';

  @override
  String get ackBackedUp => 'Biztos, hogy elmentetted a Seed Phrase-t?';

  @override
  String get add => 'Hozzáadás';

  @override
  String get addAccount => 'Fiók hozzáadása';

  @override
  String get addContact => 'Cím felvétele';

  @override
  String get addNode => 'Csomópont hozzáadása';

  @override
  String get addNodeFailed => 'Hoosat csomópont hozzáadása sikertelen';

  @override
  String addNodeFailedMessage(String error) {
    return 'Hiba: $error';
  }

  @override
  String get addNodeSuccess => 'Csomópont sikeresen hozzáadva';

  @override
  String get addingNodeMessage =>
      'Kérlek várj, kapcsolatfelvétel a csomóponttal... ';

  @override
  String get addingNodeTitle => 'Csomópont hozzáadása';

  @override
  String get address => 'Cím';

  @override
  String get addressCopied => 'Cím másolva';

  @override
  String get addressCopiedFailed => 'A cím másolása sikertelen';

  @override
  String get addressHint => 'Cím megadása';

  @override
  String get addressMising => 'Adj meg egy Hoosat címet';

  @override
  String get addressShare => 'Cím megosztása';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'Haladó';

  @override
  String get amount => 'Összeg';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Összeg $amount $coin';
  }

  @override
  String get amountMissing => 'Adj meg egy összeget';

  @override
  String get amountZero => 'Az összeg nem lehet nulla';

  @override
  String get areYouSure => 'Biztos?';

  @override
  String get authBiometricMessage => 'Hitelesítés tárca hozzáadásához';

  @override
  String get authMethod => 'Hitelesítési módszer';

  @override
  String get authPinMessage => 'PIN megadás tárca hozzáadáshoz';

  @override
  String get autoLockHeader => 'Automatikus zárolás';

  @override
  String get available => 'Egyenleg';

  @override
  String get back => 'Vissza';

  @override
  String get backupConfirmButton => 'Mentés kész!';

  @override
  String get backupSecretPhrase => 'Seed Phrase mentése';

  @override
  String get missingSecretPhrase => 'Hiányzik a Seed Phrase';

  @override
  String get biometricsMethod => 'Biometrikus';

  @override
  String get blockExplorer => 'Blokk megjelenítő kiválasztása';

  @override
  String get cancel => 'Mégse';

  @override
  String get change => 'Cserélt';

  @override
  String get changeAddress => 'Cserélt cím';

  @override
  String get changeAddressCopied => 'Cserélt cím kimásolva';

  @override
  String get changeIndex => 'Cserélt Index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Cserélt $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Ellenőrizd a kamera engedélyeit';

  @override
  String get clipboardEmpty => 'Nincs mit beilleszteni';

  @override
  String get close => 'Bezárás';

  @override
  String get confirm => 'Megerősít';

  @override
  String get confirmPasswordHint => 'Jelszó megerősítése';

  @override
  String confirmations(String confirmations) {
    return '$confirmations megerősítés';
  }

  @override
  String get confirmed => 'megerősített';

  @override
  String get confirmedMaturing => 'megerősítve · érlelődik';

  @override
  String get confirming => 'megerősítve';

  @override
  String contactAdded(String contactName) {
    return '$contactName hozzá lett adva a címjegyzékhez!';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address cím kimásolva';
  }

  @override
  String get contactExists => 'Ez a cím már szerepel a listán!';

  @override
  String get contactHeader => 'Cím';

  @override
  String get contactInvalid => 'Helytelen cím elnevezés';

  @override
  String get contactNameHint => 'Írj be egy nevet @';

  @override
  String get contactNameMissing => 'Nincsenek exportálható címek';

  @override
  String contactRemoved(String contactName) {
    return 'Törlöd $contactName-t a címjegyzékből?';
  }

  @override
  String get contactsHeader => 'Címjegyzék';

  @override
  String get contactsImportErr => 'Sikertelen cím importálás';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Sikeresen importáltál $noContacts címet';
  }

  @override
  String get copied => 'Másolva';

  @override
  String get copy => 'Másol';

  @override
  String get copyAddress => 'Cím másolása';

  @override
  String get copyErrorButton => 'Másolási hiba';

  @override
  String get createAPasswordHeader => 'Jelszó létrehozása';

  @override
  String get createPasswordFirstParagraph =>
      'Megadhatsz egy jelszót, amivel Hoosat Mobile tárcád megnyitását védheted. A biztonság mértéke a jelszó erősségétől függ.';

  @override
  String get createPasswordHint => 'Írd be a jelszót';

  @override
  String get createPasswordSecondParagraph =>
      'A jelszó nem kötelező, a tárcához való hozzáférés PIN kód használatával, vagy biometrikus azonosítással biztosítható.';

  @override
  String get createPasswordSheetHeader => 'Jelszó beállítás';

  @override
  String get currency => 'Pénznem';

  @override
  String get currencyPoweredBy => 'CoinGecko adatait használva';

  @override
  String get defaultAccountName => 'Cím 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Saját cím $addressIndex';
  }

  @override
  String get defaultWalletName => 'Tárcám';

  @override
  String get disablePasswordSheetHeader => 'Kikapcsolás';

  @override
  String get disablePasswordSuccess => 'Jelszókérés letiltva';

  @override
  String get disableWalletPassword => 'Jelszókérés tiltása';

  @override
  String get doContinue => 'Tovább';

  @override
  String get donate => 'Adományozás';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'Ne mutasd újra';

  @override
  String get emptyCardIntroUtxos =>
      'Itt találod majd a tárcába érkezett utalások maradékait.';

  @override
  String get emptyResult => 'Nincs találat';

  @override
  String get emptyWalletName => 'Adnod kell egy nevet a tárcának!';

  @override
  String get encryptionFailedError => 'Jelszó beállítása sikertelen';

  @override
  String get enterAddress => 'Küldés erre a címre';

  @override
  String get enterAmount => 'Küldött mennyiség';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Megjegyzés';

  @override
  String get enterPasswordHint => 'Írd be a jelszót';

  @override
  String get errorMessageCopied => 'Hibaüzenet a vágólapra másolva';

  @override
  String get exampleCardIntro =>
      'Itt találod majd a tárcához tartozó tranzakciókat.';

  @override
  String get export => 'Export';

  @override
  String get fee => 'Hálózati díj';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Díj $amount $coin';
  }

  @override
  String get feeTitle => 'DÍJ';

  @override
  String get fetchingTransactions => 'Tranzakciók lekérése';

  @override
  String get fingerprintSeedBackup =>
      'Erősítsd meg, hogy szeretnéd elmenteni a Seed Phrase-t.';

  @override
  String get goBackButton => 'Vissza';

  @override
  String get gotItButton => 'Rendben';

  @override
  String get import => 'Import';

  @override
  String get importSecretPhrase => 'Seed Phrase importálása';

  @override
  String get importSecretPhraseHint => 'Írd be a 24 szóból álló Seed Phrase-t.';

  @override
  String get importSecretPhraseHintCombo =>
      'Add meg a 12, vagy 24 szóból álló Seed Phrase-t.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Add meg a 12 szóból álló Seed Phrase-t.';

  @override
  String get importWallet => 'HTN tárca importálása';

  @override
  String get importWalletDescription => 'Válassz az alábbi lehetőségek közül.';

  @override
  String get instantly => 'Azonnal';

  @override
  String get insufficientBalance => 'Fedezethiány';

  @override
  String get insufficientBalanceDetails => 'Nincs elegendő HTN a tranzakcióhoz';

  @override
  String get invalidAddress => 'A megadott cím érvénytelen';

  @override
  String get invalidAmount => 'Érvénytelen összeg';

  @override
  String get invalidChecksumMessage =>
      'Ellenőrizd a Seed Phrase-t,\nhogy helyesen legyen megadva!';

  @override
  String get invalidKpubMessage =>
      'Ellenőrizd, hogy a kibővített nyilvános kulcs helyesen van-e megadva!';

  @override
  String get invalidDestinationAddress => 'Érvénytelen a megadott cím';

  @override
  String get invalidPassword => 'Helytelen jelszó';

  @override
  String get hoosatDevFund => 'Hoosat fejlesztői alap';

  @override
  String get hoosatMobile => 'Hoosat Mobile tárca';

  @override
  String get language => 'Nyelv';

  @override
  String get loadingTransactions => 'Tranzakciók betöltése...';

  @override
  String get lockAppSetting => 'Megnyitás hitelesítéssel';

  @override
  String get locked => 'Lezárva';

  @override
  String get loggingOutMessage => 'Kijelentkezés...';

  @override
  String get logout => 'Kijelentkezés';

  @override
  String get logoutDialogContent =>
      'Szeretnél kijelentkezni ebből a HTN tárcából?';

  @override
  String get logoutOrSwitchWallet => 'Ki-, vagy átjelentkezés';

  @override
  String get manage => 'Kezelés';

  @override
  String get manualEntry => 'Kézi bevitel';

  @override
  String get networkHeader => 'Hálózat';

  @override
  String get newAddress => 'Új cím';

  @override
  String get newWallet => 'Új tárca';

  @override
  String get nextButton => 'Tovább';

  @override
  String get no => 'Nem';

  @override
  String get noContactsExport => 'Nincsenek exportálható címek';

  @override
  String get noContactsImport => 'Nincsenek importálható címek';

  @override
  String get noQrCodeFound => 'Nem található QR-kód';

  @override
  String get noSkipButton => 'Nem, kihagyom';

  @override
  String get noUppercase => 'NEM';

  @override
  String get nodeAddress => 'Hoosat csomópont';

  @override
  String get nodeDeleteMessage => 'Biztos, hogy TÖRÖLNI akarod?';

  @override
  String get nodeDeleteTitle => 'Törlöd a Hoosat csomópont beállítását?';

  @override
  String get nodeNameEmpty => 'Adj nevet a csomópontnak!';

  @override
  String get nodeNameHint => 'Csomópont neve';

  @override
  String get nodeUrlHint => 'Csomópont URL';

  @override
  String get nodeUrlInvalid => 'Helytelen csomópont URL';

  @override
  String get nodesSheetTitle => 'Hoosat csomópontok';

  @override
  String get off => 'Ki';

  @override
  String get on => 'Be';

  @override
  String get paperWallet => 'Papír tárca';

  @override
  String get passwordBlank => 'Adj meg egy jelszót!';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Kikapcsolás után nincs szükség jelszó megadásra a pénztárca megnyitásához.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Ezzel a jelszóval tudod majd a tárcát megnyitni.';

  @override
  String get passwordsDontMatch => 'A jelszavak nem egyeznek';

  @override
  String get pasteMnemonicError =>
      'A vágólap nem tartalmaz érvényes Seed Phrase-t.';

  @override
  String get pending => 'függőben';

  @override
  String get pinConfirmError => 'A PIN-kódok nem egyeznek';

  @override
  String get pinConfirmTitle => 'Erősítsd meg a PIN-kódod';

  @override
  String get pinCreateTitle => 'Hozz létre egy 6 számjegyű PIN-kódot';

  @override
  String get pinEnterTitle => 'Írd be a PIN-kódot';

  @override
  String get pinInvalid => 'Helytelen PIN-kód';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'a Seed Phrase megjelenítéséhez.';

  @override
  String get preferences => 'Beállítások';

  @override
  String get privacyPolicy => 'Adatvédelmi Szabályzat';

  @override
  String get qrInvalidAddress => 'A QR-kód nem tartalmaz érvényes címet';

  @override
  String get qrInvalidSeed =>
      'A QR-kód nem tartalmaz érvényes Seed Phrase-t, vagy privát kulcsot';

  @override
  String get qrMnemonicError =>
      'A QR-kód nem tartalmaz érvényes Seed Phrase-t.';

  @override
  String get receive => 'Saját cím';

  @override
  String get receiveAddress => 'Saját cím';

  @override
  String get receiveAddressCopied => 'Saját cím kimásolva';

  @override
  String get receiveIndex => 'Saját Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Saját cím $addressIndex';
  }

  @override
  String get received => 'Fogadott';

  @override
  String get removeContact => 'Cím törlése';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Biztos, hogy $contactName-t törölni szeretnéd?';
  }

  @override
  String get removeWalletAction => 'Tárca eltávolítása';

  @override
  String get removeWalletBiometricsMessage =>
      'Hitelesítés a tárca eltávolításához';

  @override
  String get removeWalletDetail =>
      'A Hoosat Mobile tárca eltávolításával eltávolítod a Seed Phrase-t és a tárcával kapcsolatos összes adatot erről az eszközről. Amennyiben a Seed Phrase-ről NEM készült másolat, SOHA többé nem fogsz hozzáférni a tárcádhoz.';

  @override
  String get removeWalletPinMessage => 'PIN megadása a tárca eltávolításához';

  @override
  String get removeWalletReassurance =>
      'Amennyiben elmentetted a Seed Phrase-t, akkor nincs miért aggódnod, mert annak a használatával, bármikor vissza tudsz lépni a tárcádba. ';

  @override
  String get requireAPasswordToOpenHeader =>
      'Szeretnél jelszót használni a megnyitáshoz?    ';

  @override
  String get restartSetupButton => 'Beállítás újraindítása';

  @override
  String get scanQrCode => 'QR-kód beolvasás';

  @override
  String get scanQrCodeError => 'Nem sikerült a QR-kód elemzése';

  @override
  String get scanFromImage => 'Beolvasás képből';

  @override
  String get toggleFlash => 'Zseblámpa be/ki';

  @override
  String get riskDisclosureHeader => 'Mielőtt elkezdenéd';

  @override
  String get riskDisclosureBody =>
      'A Hoosat Mobile Wallet nem letétkezelő (non-custodial) tárca. A Seed Phrase-ed és a privát kulcsaid kizárólag ezen az eszközön jönnek létre és tárolódnak – soha nem látjuk őket, nem tároljuk őket semmilyen szerveren, és nem tudjuk helyetted visszaállítani őket.';

  @override
  String get riskDisclosureWarning =>
      'Ha elveszíted a Seed Phrase-t, nincs jelszó-visszaállítás, és nincs olyan ügyfélszolgálat, amely visszaszerezhetné a pénzedet. Kizárólag te vagy felelős a biztonságos megőrzéséért.';

  @override
  String get riskDisclosureAccept => 'Értem, folytatom';

  @override
  String get secretInfo =>
      'A következő képernyőn látni fogod a Seed Phrase-t. Ez a 24 szó az, amivel mindig el fogod tudni érni a tárcád. NAGYON fontos, hogy  másolatot készíts róla -ÍRD LE- és soha ne oszd meg senkivel.  ';

  @override
  String get secretInfoHeader => 'Első a biztonság!';

  @override
  String get secretPhrase => 'Seed Phrase';

  @override
  String get verifyBackupTitle => 'Mentés ellenőrzése';

  @override
  String get verifyBackupInstruction =>
      'Minden pozícióhoz válaszd ki a helyes szót, hogy megerősítsd, hogy elmentetted a Seed Phrase-t.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Mi a(z) $index. szó?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Ez nem egészen helyes. Ellenőrizd a mentésedet, és próbáld újra.';

  @override
  String get secretPhrase12Words => '12 szó';

  @override
  String get secretPhrase24Words => '24 szó';

  @override
  String get secretWarning =>
      'Ha elveszted ezt az eszközt, vagy eltávolítod az alkalmazást, szükség lesz a Seed Phrase-re a Hoosat Mobile tárcád ismételt eléréséhez. ';

  @override
  String get securityHeader => 'Biztonság';

  @override
  String get securitySettingsBiometrics =>
      'Hitelesítsd magad a biztonsági beállítások eléréséhez';

  @override
  String get securitySettingsPin =>
      'Add meg a PIN-kódot a biztonsági beállítások eléréséhez';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Üzenet aláírása';

  @override
  String get signMessageCopySignature => 'Aláírás másolása';

  @override
  String get signMessageDescription =>
      'Írj alá egy üzenetet a tárcád egyik címével';

  @override
  String get signMessageHint => 'Add meg az aláírandó üzenetet';

  @override
  String get signMessageSignatureCopied => 'Aláírás másolva';

  @override
  String get signMessageSigned => 'Üzenet aláírva';

  @override
  String get signMessageTooLong => 'Az üzenet túl hosszú';

  @override
  String get seedInvalid => 'Helytelen Seed Phrase';

  @override
  String get nodeUnreachable =>
      'A csomópontod nem érhető el. Az egyenlegek elavultak lehetnek.';

  @override
  String get nodeUnreachableRetry => 'Újra';

  @override
  String get send => 'Küldés';

  @override
  String get sendConfirm => 'Küldök';

  @override
  String get sendError => 'Hiba történt. Próbálkozz később.';

  @override
  String get sendNote => 'JEGYZET';

  @override
  String get sendToAddressTitle => 'erre a címre';

  @override
  String get sendTxProgressDescription =>
      'Kérjük várj, amíg a tranzakció elküldésre kerül';

  @override
  String get sendTxProgressTitle => 'Tranzakció küldése';

  @override
  String get sending => 'Küldés folyamatban';

  @override
  String get sent => 'Küldött';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Jelszó mentése';

  @override
  String get setPasswordSuccess => 'Jelszó sikeresen beállítva';

  @override
  String get setWalletPassword => 'Jelszó beállítása';

  @override
  String get settingsHeader => 'Beállítások';

  @override
  String get settingsTransfer => 'Betöltés egy papírtárcából';

  @override
  String get setupFailedMessage => 'Valami hiba történt.';

  @override
  String get shareHoosatMobile => 'Hoosat Mobile megosztása';

  @override
  String get shareHoosatMobileSubject => 'Nézd meg a Hoosat Mobile tárcát';

  @override
  String get shareHoosatMobileText =>
      'Próbáld ki a Hoosatot, a Hoosat mobiltárcáját!\nWebsite - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Valami hiba történt.';

  @override
  String get systemDefault => 'Alapértelmezett';

  @override
  String get tapToHide => 'Koppints az elrejtéshez';

  @override
  String get tapToReveal => 'Koppints a felfedéshez';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeHeader => 'Megjelenés';

  @override
  String get themeLight => 'Világos';

  @override
  String get toggleTheme => 'Téma váltása';

  @override
  String get thisWallet => '#Ez a tárca';

  @override
  String get to => 'Küldés ide';

  @override
  String get toAddress => 'címre';

  @override
  String get tooManyFailedAttempts => 'Túl sok hibás feloldási kísérlet.';

  @override
  String get totalValue => 'Összérték';

  @override
  String get transactionId => 'Tranzakció azonosítója';

  @override
  String get transactionsUppercase => 'TRANZAKCIÓK';

  @override
  String get transfer => 'Küldés';

  @override
  String get transferClose => 'Koppints bárhova az ablak bezárásához.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN sikeresen átkerült a Hoosat Mobile tárcádba.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount HTN egyenlegű tárca észlelve.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Koppints az átutalás megerősítéséhez.\n';

  @override
  String get transferConfirmInfoThird =>
      'Az átvitel néhány másodpercig tarthat.';

  @override
  String get transferError =>
      'Hiba történt az átvitel során. Kérlek, próbáld újra később.';

  @override
  String get transferHeader => 'Átutalás';

  @override
  String transferIntro(String button) {
    return 'Ez a folyamat egy papírtárcán lévő HTN-t a Hoosat Mobile tárcába helyezi át.\n\nA kezdéshez érintsd meg a \"$button\" gombot.';
  }

  @override
  String get transferLoading => 'Átutalás folyamatban';

  @override
  String get transferManualHint => 'Írd be a Seed Phrase-t.';

  @override
  String get transferNoFunds => 'A Seed Phrase-hez tartózó tárcában nincs HTN';

  @override
  String get transferQrScanError =>
      'Ez a QR-kód nem tartalmaz érvényes Seed Phrase-t';

  @override
  String get transferQrScanHint =>
      'Olvass be Hoosat\nSeed Phrase-t, vagy privát kulcsot';

  @override
  String get unconfirmed => 'nem megerősített';

  @override
  String get notAccepted => 'elutasítva';

  @override
  String get accepted => 'elfogadva';

  @override
  String get unknown => 'ismeretlen';

  @override
  String get unlock => 'Feloldás';

  @override
  String get unlockBiometrics =>
      'Hitelesítés szükséges a Hoosatba való bejelentkezéshez';

  @override
  String get unlockPin => 'a tárca megnyitásához.';

  @override
  String get utxosUppercase => 'MARADÉKOK';

  @override
  String get viewAddress => 'Cím megtekintése';

  @override
  String get viewTransaction => 'Tranzakció megtekintése';

  @override
  String get walletAddresses => 'Tárca címek';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Tárca neve';

  @override
  String get walletNameDescription => 'Adj egy nevet a tárcának';

  @override
  String get walletNameHint => 'Tárca neve';

  @override
  String get walletSetupAddressDiscovery => 'Címek felderítése';

  @override
  String get walletSetupMessage => 'Tárca beállítása';

  @override
  String get walletsTitle => 'HTN tárcák';

  @override
  String get warning => 'FIGYELEM';

  @override
  String welcomeMessage(String version) {
    return 'Légy üdvözölve!\n\nEz a Hoosat mobiltárca $version verziója.';
  }

  @override
  String get welcomeText =>
      'Üdv Hoosatban! Hozz létre egy új tárcát, vagy importálj egy meglévőt.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString perc után',
      one: '1 perc után',
    );
    return '$_temp0';
  }

  @override
  String get yes => 'Igen';

  @override
  String get yesButton => 'Igen';

  @override
  String get yesUppercase => 'IGEN';

  @override
  String get nodeNotSyncedException => 'A csomópont nincs szinkronizálva';

  @override
  String get nodeNoUTXOIndexException => 'A csomóponton nincs UTXO index ';

  @override
  String get nodeSecureConnection => 'Biztonságos kapcsolat';

  @override
  String get hoosatUriInvalid => 'Helytelen Hoosat URI';

  @override
  String get compoundUtxos => 'Tranzakciók egyesítése';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Sok kicsi el nem költött kimenete van. A konszolidálás ezeket kevesebb, nagyobb UTXO-ba egyesíti, így a jövőbeni küldések gyorsabbak lehetnek és alacsonyabb díjakkal járhatnak. Ez egy vagy több tranzakciót hoz létre, és hálózati díjakat von maga után.';

  @override
  String get compoundUtxosDescription => 'Több Maradék (UTXOs) egyesítése';

  @override
  String get compoundUtxosConfirmation => 'Egyesíted a tranzakciókat?';

  @override
  String get compoundingUtxos => 'Egyesített tranzakciók';

  @override
  String get compoundingMessage => 'Kérlek várj...';

  @override
  String get compoundSuccess => 'Sikeres egyesítés';

  @override
  String get compoundFailure => 'Tranzakciók egyesítése sikertelen';

  @override
  String get fundsStillConfirmingTitle => 'A pénz még megerősítés alatt áll';

  @override
  String get fundsStillConfirmingBody =>
      'Az ezen a fiókon lévő pénz egy része túl nemrég érkezett ahhoz, hogy elküldhető legyen – a hálózat először rövid érlelési időt kér, általában néhány percet. Várhatsz és újra próbálkozhatsz, vagy küldhetsz egy másik fiókból, amelyen érett pénz van.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Fiókváltás';

  @override
  String get compoundTooFewUtxos => 'Legalább két Maradék szükséges';

  @override
  String get moveToMain => 'Gyűjtés a Főre';

  @override
  String get moveToMainDescription =>
      'Az összes többi cím egyenlegének átvitele a fő címedre';

  @override
  String get moveToMainConfirmation => 'Mindent átviszel a Főre?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Ez $amount $symbol összeget visz át $count másik címről a fő címedre. Egy vagy több tranzakció jön létre, és hálózati díj terheli.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Az összes cím egyenlege már a Fő fiókon van';

  @override
  String get movingToMain => 'Gyűjtés a Főre';

  @override
  String get moveToMainSuccess => 'Az átvitel a Főre sikerült';

  @override
  String get moveToMainFailure => 'Az átvitel a Főre nem sikerült';

  @override
  String get moveToMainUppercased => 'ÁTVITEL';

  @override
  String get manageAccounts => 'Fiókok';

  @override
  String get manageAccountsDescription =>
      'Elnevezett címek hozzáadása és kezelése';

  @override
  String get mainAccountLabel => 'Fő';

  @override
  String get archiveAction => 'Archiválás';

  @override
  String get restoreAction => 'Visszaállítás';

  @override
  String get archivedAccountsHeader => 'Archivált';

  @override
  String get noAdditionalAccountsYet => 'Még nincsenek további fiókok';

  @override
  String get renameAccount => 'Fiók átnevezése';

  @override
  String get accountLabelHint => 'Fiók neve';

  @override
  String get saveUppercased => 'MENTÉS';

  @override
  String get addUppercased => 'HOZZÁADÁS';

  @override
  String get sendFromLabel => 'Honnan';

  @override
  String get sendFromAny => 'Bármelyik';

  @override
  String get home => 'Kezdőlap';

  @override
  String get activity => 'Tevékenység';

  @override
  String get totalBalance => 'Teljes egyenleg';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Most elkölthető $spendable · Még érkezik $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'A még érkező érmék a tieid, és hamarosan elkölthetők lesznek.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'A még érkező érmék $time múlva költhetők el.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Most elkölthető $amount. A többi $time múlva költhető el.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Most elkölthető $amount. A többi még érkezik.';
  }

  @override
  String get txTagWaiting => 'elfogadásra vár';

  @override
  String get txTagStatusUnknown => 'ismeretlen állapot';

  @override
  String get txTagNotAccepted => 'nem fogadták el';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'megerősítés $n / $total';
  }

  @override
  String get submittedTo => 'Elküldve ide';

  @override
  String get testConnection => 'Kapcsolat tesztelése';

  @override
  String get accountsOtherWalletHeader =>
      'Másik tárcából mentve (csak megtekintés)';

  @override
  String get accountsOtherWalletNote =>
      'Ez a tárca nem tudja elkölteni ezeket, ezért nem számítanak bele az összegébe. Nyisd meg azt a tárcát, amelyikhez tartoznak, hogy használhasd őket.';

  @override
  String get noActivityTitle => 'Még nincs tevékenység';

  @override
  String get txTypeSent => 'Elküldve';

  @override
  String get txTypeReceived => 'Megérkezett';

  @override
  String get txTypeThisWallet => 'A tárcán belül';

  @override
  String get txTypeMerged => 'Összevont érmék';

  @override
  String get noActivityMessage =>
      'Amikor HTN-t küldesz vagy kapsz, itt jelenik meg.';

  @override
  String get seeAll => 'Összes megtekintése';

  @override
  String get show => 'Mutat';

  @override
  String get myAccounts => 'Fiókjaim';

  @override
  String homeGreeting(String walletName) {
    return 'Szia, $walletName';
  }

  @override
  String get balance => 'Egyenleg';

  @override
  String get maxSend => 'Egyesítve';

  @override
  String get compoundUppercased => 'EGYESÍTÉS';

  @override
  String get closeUppercased => 'BEZÁR';

  @override
  String get scanMoreAddresses => 'További címek keresése';

  @override
  String get addressDiscovery => 'Címek felfedezése';

  @override
  String get scanningTitle => 'Keresés';

  @override
  String get scanningDescription => 'Új címek keresése...';

  @override
  String get scanMore => 'KERESÉS';

  @override
  String get scanFailedMessage => 'Sikertelen keresés, próbáld később';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Jelenlegi';

  @override
  String get scannedIndex => 'Beolvasva';

  @override
  String get newIndex => 'Új';

  @override
  String get addressFilterDialogTitle => 'Cím szűrő';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Minden cím látható';

  @override
  String get addressFilterDialogOptionNonZeroBalances => 'Címek egyenleggel';

  @override
  String get importOption24WordsTitle => '24 szavas Secret Phrase importálása';

  @override
  String get importOption24WordsDescription =>
      'Kompatibilis Cli pénztárcával és Ledger-rel ';

  @override
  String get importOption12WordsTitle => '12 szavas Secret Phrase importálása';

  @override
  String get importOption12WordsDescription =>
      'Kompatibilis a webes pénztárcával és KDX mentéssel.';

  @override
  String get importOptionStandardWalletTitle => 'Szabványos tárca importálása';

  @override
  String get importOptionStandardWalletDescription =>
      '12 vagy 24 szavas, szabványos levezetésű tárcák, opcionális BIP39 jelmondattal';

  @override
  String get importOptionLegacyWalletTitle => 'Régi tárca importálása';

  @override
  String get importOptionLegacyWalletDescription =>
      '12 szavas, régi levezetésű tárcák, a régi Web Wallettel és a KDX-szel kompatibilisek';

  @override
  String get importOptionKpubTitle => 'Tárca figyelés importálása';

  @override
  String get importOptionKpubDescription =>
      'Egy kibővített nyilvános kulcs segítségével nyomon követhető egy pénztárca egyenlege és tranzakciói.';

  @override
  String get importKpub => 'Tárca figyelés importálása';

  @override
  String get importKpubHint => 'Add meg a kibővített nyilvános kulcsod.';

  @override
  String get importKpubClipboardError =>
      'A vágólap nem tartalmaz érvényes kibővített nyilvános kulcsot';

  @override
  String get importKpubQrCodeError =>
      'A QR kód nem tartalmaz érvényes kibővített nyilvános kulcsot';

  @override
  String get importKpubInvalidMessage =>
      'Ellenőrizd, hogy a kibővített nyilvános kulcs helyesen van-e megadva!';

  @override
  String get receiveAddressListEmpty => 'Saját címek listája üres';

  @override
  String get changeAddressListEmpty => 'Cserélt címek listája üres';

  @override
  String get hintAddressListEmpty =>
      'Ellenőrizd a cím szűrőt a jobb felső sarokban';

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
  String get changeAddressModeTitle => 'Visszajáró cím viselkedése';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Minden cím megtartja a saját egyenlegét, és a visszajáró a helyén marad';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Minden alkalommal új címet használ (privát, az egyenleg szétoszlik)';

  @override
  String get changeAddressModeDialogTitle => 'Visszajáró cím viselkedése';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Egyenlegek megtartása minden címen';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Privát';

  @override
  String get requestPasswordHeader => 'Jelszó kérése';

  @override
  String get requestPasswordAtLaunch => 'Indításkor';

  @override
  String get requestPasswordWhenLocked => 'Zároláskor';

  @override
  String get requestPasswordWhenSigning => 'Aláíráskor';

  @override
  String get importWalletAdvancedOptions => 'Speciális beállítások';

  @override
  String get bip39Passphrase => 'BIP39 jelmondat';

  @override
  String get bip39PassphraseWarning =>
      'MEGJEGYZÉS: Ez nem tárcajelszó; a különböző BIP39 jelmondatok különböző tárcákat nyitnak meg.';

  @override
  String get bip39PassphraseEnter => 'Add meg a jelmondatot';

  @override
  String get bip39PassphraseConfirm => 'Erősítsd meg a jelmondatot';

  @override
  String get bip39PassphraseMismatch => 'A jelmondatok nem egyeznek!';

  @override
  String get bip39PassphraseNote => 'Tárca BIP39 jelmondattal.';

  @override
  String get feePriorityHint => 'Add meg a prioritási díjat';

  @override
  String get feeBaseUppercase => 'ALAPDÍJ';

  @override
  String get feePriorityUppsercase => 'PRIORITÁSI DÍJ';

  @override
  String get feeUpdateAddressError => 'A célcím nem ismerhető fel';

  @override
  String get feeUpdateRebuildError => 'A tranzakciót nem sikerült újraépíteni';

  @override
  String get feeUpdateRebuildError2 =>
      'A tranzakciót nem sikerült az új díjjal újraépíteni';

  @override
  String get feeUpdateError => 'A díj frissítése nem sikerült';

  @override
  String get feeUpdate => 'Díj frissítése';

  @override
  String get feeUpdateTitle => 'Díj frissítése folyamatban';

  @override
  String get feeSheetRecommendedPriority => 'Ajánlott prioritási díjak';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Az új prioritási díj legalább $amount $symbol kell legyen';
  }

  @override
  String get txPending => 'FÜGGŐBEN';

  @override
  String get txPendingMessage => 'Ez a tranzakció függőben van';

  @override
  String get txPendingTitle => 'Függő tranzakció';

  @override
  String get txPendingContent => 'A mempoolban függő tranzakciók vannak.';

  @override
  String get txPendingActionUpdateFee => 'Tranzakciós díj frissítése';

  @override
  String get txPendingActionRbf => 'Cseréje díjjal (RBF)';

  @override
  String get txInMempool => 'a mempoolban';

  @override
  String get utxoSelectionTitle => 'UTXO-k kiválasztása';

  @override
  String get utxoSelectionHint => 'Válassz további UTXO-kat';

  @override
  String get quantumSafeBadge => 'Kvantumbiztos';

  @override
  String get receiveQuantumNote =>
      'Ez a cím rendelkezik a további biztonsági réteggel. Néhány tárca és tőzsde még nem tud ide küldeni. Ha egy fizetés nem megy át, használj helyette normál címet.';

  @override
  String get receiveUseStandard => 'Használj inkább normál címet';

  @override
  String get receiveUseQuantum => 'Kvantumbiztos cím használata';

  @override
  String get receiveStandardWarning =>
      'A normál cím mindenhol működik, de nincs további biztonsági rétege. Az ide érkező érmék normál címen maradnak, amíg frissíted őket.';

  @override
  String get upgradeQuantumTitle => 'Adj további biztonságot a tárcádhoz';

  @override
  String get upgradeQuantumCardText =>
      'Adj az érméidnek egy további biztonsági réteget. Egy koppintás, a többit az app elintézi.';

  @override
  String get upgradeQuantumButton => 'Frissítés';

  @override
  String get upgradeQuantumContinue => 'Tovább';

  @override
  String get upgradeQuantumStop => 'Leállítás';

  @override
  String get upgradeQuantumExplain =>
      'A kvantumbiztos címek további biztonsági réteget adnak az érméidhez. A frissítés a normál címeidről a saját kvantumbiztos címedre helyezi át az érméidet. Ez nem kötelező, és végig te irányítod az érméidet.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Minden áthelyezett érme kis hálózati díjba kerül (kb. 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Ez eltarthat néhány percig. Tartsd nyitva az appot.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count érme ($amount $symbol) szokásos címeken';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count érme a kvantumbiztos címeden';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Minden érmédnek megvan a további biztonsági rétege.';

  @override
  String get upgradeQuantumDone =>
      'Kész. Az érméidnek most már megvan a további biztonsági rétege.';

  @override
  String get upgradeQuantumMoreOptions => 'További lehetőségek';

  @override
  String get upgradeQuantumAmountLabel =>
      'Csak körülbelül ennyit frissítsen (nem kötelező)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Ez a tárca egy extra titkos szót (jelmondatot) használ, ezért a kvantumbiztos frissítés nem érhető el hozzá: más Hoosat-tárcák nem tudnák megnyitni ezeket az érméket. Az érméid biztonságban vannak, a tárca pedig a megszokott módon működik. A további biztonság hozzáadásához hozz létre új tárcát, és küldd át oda az érméidet.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Ez egy csak megtekintésre szolgáló tárca, ezért nem frissíthető.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Ez a régebbi típusú tárca nem frissíthető. A további biztonság hozzáadásához hozz létre új tárcát, és küldd át oda az érméidet.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Nem sikerült előkészíteni a további biztonsághoz tartozó címeidet. Egyetlen érme sem került át. Kérjük, ellenőrizd a kapcsolatot, és egy perc múlva próbáld újra.';

  @override
  String get standardFirstTitle => 'Normál címek megjelenítése elöl';

  @override
  String get standardFirstOn =>
      'Bekapcsolva. A cím-képernyők normál címmel nyílnak meg. A kvantumbiztos címek továbbra is elérhetők, és bármikor válthatsz.';

  @override
  String get standardFirstOff =>
      'Kikapcsolva. A cím-képernyők a kvantumbiztos címmel nyílnak meg, egy kapcsolóval a normál címre váltáshoz.';

  @override
  String get upgradeQuantumNoDestination =>
      'Nem találtuk meg, hová kell átvinni az érméidet. Egyetlen érme sem került át. Kérjük, zárd be ezt az ablakot, és egy perc múlva próbáld újra.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Még $left / $total érme áthelyezése van hátra';
  }

  @override
  String get walletSetupQuantum => 'Kvantumbiztos címek beállítása…';

  @override
  String get newStandardWalletAdvanced => 'Haladó: normál tárca létrehozása';

  @override
  String get newStandardWalletNote =>
      'A normál tárcának nincs további biztonsági rétege. Bármikor frissítheted.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Minden fiókod egy azonos nevű kvantumbiztos fiókba kerül át.';

  @override
  String get upgradeQuantumChooseCoins => 'Válaszd ki, mely érméket frissítsd';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count érme kiválasztva';
  }

  @override
  String get scopeMainStandard => 'Fő (Normál)';

  @override
  String get scopeMainQuantum => 'Fő (kvantumbiztos)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Normál)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (kvantumbiztos)';
  }

  @override
  String get accountsTabQuantum => 'Kvantumbiztos';

  @override
  String get accountsTabStandard => 'Normál';

  @override
  String get accountsQuantumIntro =>
      'Ezeknek a fiókoknak megvan a további biztonsági rétege (kvantumbiztos címek).';

  @override
  String get accountsStandardIntro =>
      'Ezek a fiókok normál címeket használnak. Frissítheted őket, hogy további biztonsági réteget kapjanak.';

  @override
  String get accountsUpgradeStandard => 'Frissítés kvantumbiztosra';

  @override
  String get accountsQuantumNotReady =>
      'Ennek a tárcának még nincsenek kvantumbiztos címei.';

  @override
  String get upgradeQuantumReadyNothing =>
      'A kvantumbiztos címeid készen állnak. Nem volt mit átmozgatni.';
}
