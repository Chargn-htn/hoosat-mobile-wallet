// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get account => 'Konto';

  @override
  String get accounts => 'Konten';

  @override
  String get ackBackedUp =>
      'Sind Sie sich sicher, dass Sie Ihre Geheimsequenz oder den Seed gesichert haben?';

  @override
  String get add => 'Hinzufügen';

  @override
  String get addAccount => 'Konto hinzufügen';

  @override
  String get addContact => 'Kontakt hinzufügen';

  @override
  String get addNode => 'Knoten hinzufügen';

  @override
  String get addNodeFailed => 'Hoosat-Knoten hinzufügen fehlgeschlagen';

  @override
  String addNodeFailedMessage(String error) {
    return 'Fehlgeschlagen: $error';
  }

  @override
  String get addNodeSuccess => 'Knoten erfolgreich hinzugefügt';

  @override
  String get addingNodeMessage =>
      'Bitte warten während der Knoten kontaktiert wird';

  @override
  String get addingNodeTitle => 'Knoten wird hinzugefügt';

  @override
  String get address => 'Adresse';

  @override
  String get addressCopied => 'Adresse kopiert';

  @override
  String get addressCopiedFailed => 'Kopieren der Adresse fehlgeschlagen';

  @override
  String get addressHint => 'Adresse eingeben';

  @override
  String get addressMising => 'Bitte Adresse eingeben';

  @override
  String get addressShare => 'Adresse teilen';

  @override
  String get hoosatUriCopied => 'Hoosat URI kopiert';

  @override
  String get hoosatUriCopyFailed => 'Kopieren der Hoosat URI fehlgeschlagen';

  @override
  String get advancedHeader => 'Erweitert';

  @override
  String get amount => 'Betrag';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Betrag $amount $coin';
  }

  @override
  String get amountMissing => 'Bitte Betrag eingeben';

  @override
  String get amountZero => 'Betrag kann nicht 0 sein';

  @override
  String get areYouSure => 'Sind Sie sicher?';

  @override
  String get authBiometricMessage => 'Authentifizieren um Wallet hinzuzufügen';

  @override
  String get authMethod => 'Authentifizierungsverfahren';

  @override
  String get authPinMessage => 'PIN eingeben, um Wallet hinzuzufügen';

  @override
  String get autoLockHeader => 'Automatisch sperren';

  @override
  String get available => 'Verfügbar';

  @override
  String get back => 'Zurück';

  @override
  String get backupConfirmButton => 'Ich habe den Seed gesichert';

  @override
  String get backupSecretPhrase => 'Geheimsequenz sichern';

  @override
  String get missingSecretPhrase => 'Geheimsequenz fehlt';

  @override
  String get biometricsMethod => 'Biometrie';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get change => 'Wechselgeld';

  @override
  String get changeAddress => 'Wechselgeldadresse';

  @override
  String get changeAddressCopied => 'Wechselgeldadresse kopiert';

  @override
  String get changeIndex => 'Index ändern';

  @override
  String changeIndexParam(String addressIndex) {
    return '$addressIndex ändern';
  }

  @override
  String get checkCameraPermission => 'Bitte Kamera-Berechtigung prüfen';

  @override
  String get clipboardEmpty => 'Zwischenablage ist leer';

  @override
  String get close => 'Schließen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get confirmPasswordHint => 'Passwort bestätigen';

  @override
  String confirmations(String confirmations) {
    return '$confirmations Bestätigungen';
  }

  @override
  String get confirmed => 'bestätigt';

  @override
  String get confirmedMaturing => 'bestätigt · reift';

  @override
  String get confirming => 'bestätige';

  @override
  String contactAdded(String contactName) {
    return '$contactName zu Kontakten hinzugefügt!';
  }

  @override
  String contactAddressCopied(String address) {
    return 'Adresse $address kopiert';
  }

  @override
  String get contactExists => 'Kontakt bereits vorhanden';

  @override
  String get contactHeader => 'Kontakt';

  @override
  String get contactInvalid => 'Ungültiger Kontaktname';

  @override
  String get contactNameHint => 'Namen eingeben @';

  @override
  String get contactNameMissing => 'Diesem Kontakt einen Namen geben';

  @override
  String contactRemoved(String contactName) {
    return '$contactName wurde aus den Kontakten gelöscht!';
  }

  @override
  String get contactsHeader => 'Kontakte';

  @override
  String get contactsImportErr => 'Import der Kontakte fehlgeschlagen';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Erfolgreich $noContacts Kontakte importiert';
  }

  @override
  String get copied => 'Kopiert';

  @override
  String get copy => 'Kopieren';

  @override
  String get copyAddress => 'Adresse kopieren';

  @override
  String get copyErrorButton => 'Fehler kopieren';

  @override
  String get createAPasswordHeader => 'Wähle ein Passwort.';

  @override
  String get createPasswordFirstParagraph =>
      'Für zusätzliche Sicherheit können Sie ein Passwort festlegen.';

  @override
  String get createPasswordHint => 'Ein Passwort wählen';

  @override
  String get createPasswordSecondParagraph =>
      'Das Passwort ist optional. Ihr Wallet wird immer mithilfe einer PIN oder biometrischen Daten geschützt.';

  @override
  String get createPasswordSheetHeader => 'Erzeugen';

  @override
  String get currency => 'Währung';

  @override
  String get currencyPoweredBy => 'Zur Verfügung gestellt von CoinGecko';

  @override
  String get defaultAccountName => 'Hauptkonto';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Empfange $addressIndex';
  }

  @override
  String get defaultWalletName => 'Mein Wallet';

  @override
  String get disablePasswordSheetHeader => 'Deaktivieren';

  @override
  String get disablePasswordSuccess => 'Passwort wurde deaktiviert';

  @override
  String get disableWalletPassword => 'Wallet-Passwort deaktivieren';

  @override
  String get doContinue => 'Fortfahren';

  @override
  String get donate => 'Spenden';

  @override
  String get donateTo => 'Spenden an';

  @override
  String get dontShowAgain => 'Nicht mehr anzeigen';

  @override
  String get emptyCardIntroUtxos =>
      'Dies ist der UTXO-Reiter. Alle UTXOs in Ihrem Wallet werden hier aufgeführt.';

  @override
  String get emptyResult => 'Leeres Ergebnis';

  @override
  String get emptyWalletName => 'Wallet-Name kann nicht leer sein';

  @override
  String get encryptionFailedError =>
      'Wallet-Passwort konnte nicht festgelegt werden';

  @override
  String get enterAddress => 'Adresse eingeben';

  @override
  String get enterAmount => 'Betrag eingeben';

  @override
  String get enterFiatValue => 'Fiat-Betrag eingeben';

  @override
  String get enterNote => 'Notiz eingeben';

  @override
  String get enterPasswordHint => 'Passwort eingeben';

  @override
  String get errorMessageCopied =>
      'Fehlermeldung in die Zwischenablage kopiert';

  @override
  String get exampleCardIntro =>
      'Dies ist der Transaktions-Reiter. Wenn Sie HTN senden oder empfangen, wird das hier zu sehen sein.';

  @override
  String get export => 'Exportieren';

  @override
  String get fee => 'Gebühr';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Gebühr $amount $coin';
  }

  @override
  String get feeTitle => 'GEBÜHR';

  @override
  String get fetchingTransactions => 'Rufe Transaktionen ab';

  @override
  String get fingerprintSeedBackup => 'Authentifizieren, um Seed zu sichern.';

  @override
  String get goBackButton => 'Zurück';

  @override
  String get gotItButton => 'Verstanden!';

  @override
  String get import => 'Importieren';

  @override
  String get importSecretPhrase => 'Geheimsequenz importieren';

  @override
  String get importSecretPhraseHint =>
      'Bitte geben Sie unten Ihre 24-wörtige Geheimsequenz ein. Trennen Sie dabei die Wörter mit Leerzeichen.';

  @override
  String get importSecretPhraseHintCombo =>
      'Bitte unten die 12 oder 24 Wörter der Seed Phrase eingeben.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Bitte unten die 12 Wörter der Seed Phrase eingeben.';

  @override
  String get importWallet => 'Wallet importieren';

  @override
  String get importWalletDescription => 'Bitte unten eine Option wählen.';

  @override
  String get instantly => 'Sofort';

  @override
  String get insufficientBalance => 'Nicht genügend Guthaben';

  @override
  String get insufficientBalanceDetails =>
      'Sie haben nicht genügend HTN für diese Transaktion';

  @override
  String get invalidAddress => 'Ungültige Empfänger-Adresse';

  @override
  String get invalidAmount => 'Ungültiger Betrag';

  @override
  String get invalidChecksumMessage =>
      'Bitte prüfen, dass die Geheimsequenz korrekt eingegeben wurde!';

  @override
  String get invalidKpubMessage =>
      'Bitte prüfen, dass der erweiterte öffentliche Schlüssel korrekt eingegeben wurde!';

  @override
  String get invalidDestinationAddress => 'Ungültige Empfängeradresse';

  @override
  String get invalidPassword => 'Ungültiges Passwort';

  @override
  String get hoosatDevFund => 'Hoosat Entwickler Fonds';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Sprache';

  @override
  String get loadingTransactions => 'Lade Transaktionen...';

  @override
  String get lockAppSetting => 'Authentifizierung beim Öffnen';

  @override
  String get locked => 'Gesperrt';

  @override
  String get loggingOutMessage => 'Melde ab...';

  @override
  String get logout => 'Abmelden';

  @override
  String get logoutDialogContent =>
      'Sind Sie sicher, dass Sie sich von diesem Wallet abmelden wollen?';

  @override
  String get logoutOrSwitchWallet => 'Abmelden / Wallet wechseln';

  @override
  String get manage => 'Verwalten';

  @override
  String get manualEntry => 'Manueller Eintrag';

  @override
  String get networkHeader => 'Netzwerk';

  @override
  String get newAddress => 'Neue Adresse';

  @override
  String get newWallet => 'Neues Wallet';

  @override
  String get nextButton => 'Weiter';

  @override
  String get no => 'Nein';

  @override
  String get noContactsExport => 'Keine Kontakte zum Exportieren gefunden';

  @override
  String get noContactsImport => 'Keine Kontakte zum Importieren gefunden';

  @override
  String get noQrCodeFound => 'Kein QR-Code gefunden';

  @override
  String get noSkipButton => 'Nein, überspringen';

  @override
  String get noUppercase => 'NEIN';

  @override
  String get nodeAddress => 'Hoosat-Knoten';

  @override
  String get nodeDeleteMessage => 'Wirklich löschen?';

  @override
  String get nodeDeleteTitle => 'Konfiguration des Hoosat-Knoten löschen?';

  @override
  String get nodeNameEmpty => 'Name des Knoten kann nicht leer sein';

  @override
  String get nodeNameHint => 'Name für Knoten eingeben';

  @override
  String get nodeUrlHint => 'Knoten-URL eingeben';

  @override
  String get nodeUrlInvalid => 'Ungültige Knoten-URL';

  @override
  String get nodesSheetTitle => 'Hoosat-Knoten';

  @override
  String get off => 'Aus';

  @override
  String get on => 'An';

  @override
  String get paperWallet => 'Papier Wallet';

  @override
  String get passwordBlank => 'Passwort darf nicht leer sein';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Zum Öffnen der App wird jetzt kein Passwort mehr benötigt.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Dieses Passwort wird benötigt, um Hoosat Mobile zu öffnen.';

  @override
  String get passwordsDontMatch => 'Passwörter stimmen nicht überein';

  @override
  String get pasteMnemonicError =>
      'Inhalt der Zwischenablage ist keine gültige Geheimsequenz';

  @override
  String get pending => 'ausstehend';

  @override
  String get pinConfirmError => 'PINs stimmen nicht überein';

  @override
  String get pinConfirmTitle => 'Bestätigen Sie Ihre PIN';

  @override
  String get pinCreateTitle => 'Erstellen Sie eine 6-stellige PIN';

  @override
  String get pinEnterTitle => 'PIN eingeben';

  @override
  String get pinInvalid => 'Falsche PIN eingegeben';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'PIN eingeben, um Seed zu sehen.';

  @override
  String get preferences => 'Einstellungen';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get qrInvalidAddress =>
      'QR-Code enthält keine gültige Empfängeradresse';

  @override
  String get qrInvalidSeed =>
      'Der QR-Code enthält keinen gültigen Seed oder Private Key';

  @override
  String get qrMnemonicError =>
      'Der QR-Code enthält keine gültige Geheimsequenz';

  @override
  String get receive => 'Empfangen';

  @override
  String get receiveAddress => 'Empfangsadresse';

  @override
  String get receiveAddressCopied => 'Empfangene Adresse kopiert';

  @override
  String get receiveIndex => 'Empfangsindex';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Empfange $addressIndex ';
  }

  @override
  String get received => 'Empfangen';

  @override
  String get removeContact => 'Kontakt löschen';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Wollen Sie $contactName wirklich löschen?';
  }

  @override
  String get removeWalletAction => 'Wallet entfernen';

  @override
  String get removeWalletBiometricsMessage =>
      'Authentifizieren, um Wallet zu löschen';

  @override
  String get removeWalletDetail =>
      'Das Löschen dieses Wallet wird die Geheimsequenz sowie alle Wallet-relevanten Daten von diesem Gerät entfernen. Wenn die Geheimsequenz nicht gesichert wurde, werden Sie nie wieder auf dieses Guthaben zugreifen können.';

  @override
  String get removeWalletPinMessage => 'Zum Entfernen des Wallet PIN eingeben';

  @override
  String get removeWalletReassurance =>
      'Solange Sie die Geheimsequenz gesichert haben, müssen Sie sich keine Sorgen machen.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Passwortabfrage beim Öffnen der App?';

  @override
  String get restartSetupButton => 'Setup erneut beginnen';

  @override
  String get scanQrCode => 'QR-Code scannen';

  @override
  String get scanQrCodeError => 'Auswertung des QR-Codes fehlgeschlagen';

  @override
  String get scanFromImage => 'Aus Bild scannen';

  @override
  String get toggleFlash => 'Taschenlampe ein/aus';

  @override
  String get riskDisclosureHeader => 'Bevor Sie beginnen';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet ist ein Non-Custodial-Wallet. Ihre Geheimsequenz und Ihre privaten Schlüssel werden ausschließlich auf diesem Gerät erzeugt und gespeichert – wir sehen sie nie, speichern sie auf keinem Server und können sie nicht für Sie wiederherstellen.';

  @override
  String get riskDisclosureWarning =>
      'Wenn Sie Ihre Geheimsequenz verlieren, gibt es kein Zurücksetzen des Passworts und kein Support-Team, das Ihr Guthaben zurückholen kann. Sie allein sind dafür verantwortlich, sie sicher aufzubewahren.';

  @override
  String get riskDisclosureAccept => 'Ich verstehe, weiter';

  @override
  String get secretInfo =>
      'Auf der nächsten Seite sehen Sie Ihre Geheimsequenz. Diese erlaubt den Zugriff auf Ihr Guthaben. Es ist sehr wichtig, dass Sie sie sichern und geheim halten.';

  @override
  String get secretInfoHeader => 'Sicherheit geht vor!';

  @override
  String get secretPhrase => 'Geheimsequenz';

  @override
  String get verifyBackupTitle => 'Backup überprüfen';

  @override
  String get verifyBackupInstruction =>
      'Wählen Sie für jede Position das richtige Wort, um zu bestätigen, dass Sie Ihre Geheimsequenz gesichert haben.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Wie lautet Wort Nr. $index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Das stimmt nicht ganz. Prüfen Sie Ihr Backup und versuchen Sie es erneut.';

  @override
  String get secretPhrase12Words => '12 Wörter';

  @override
  String get secretPhrase24Words => '24 Wörter';

  @override
  String get secretWarning =>
      'Sollten Sie Ihr Gerät verlieren oder die App löschen, benötigen Sie die Geheimsequenz, um auf Ihr Guthaben zugreifen zu können!';

  @override
  String get securityHeader => 'Sicherheit';

  @override
  String get securitySettingsBiometrics =>
      'Authentifizieren Sie sich, um auf die Sicherheitseinstellungen zuzugreifen';

  @override
  String get securitySettingsPin =>
      'PIN eingeben, um auf die Sicherheitseinstellungen zuzugreifen';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Nachricht signieren';

  @override
  String get signMessageCopySignature => 'Signatur kopieren';

  @override
  String get signMessageDescription =>
      'Signieren Sie eine Nachricht mit einer Ihrer Wallet-Adressen';

  @override
  String get signMessageHint => 'Nachricht zum Signieren eingeben';

  @override
  String get signMessageSignatureCopied => 'Signatur kopiert';

  @override
  String get signMessageSigned => 'Nachricht signiert';

  @override
  String get signMessageTooLong => 'Die Nachricht ist zu lang';

  @override
  String get seedInvalid => 'Seed ist ungültig.';

  @override
  String get nodeUnreachable =>
      'Ihr Node ist nicht erreichbar. Die Salden sind möglicherweise veraltet.';

  @override
  String get nodeUnreachableRetry => 'Erneut versuchen';

  @override
  String get send => 'Senden';

  @override
  String get sendConfirm => 'Senden';

  @override
  String get sendError => 'Ein Fehler ist aufgetreten, bitte erneut versuchen';

  @override
  String get sendNote => 'NOTIZ';

  @override
  String get sendToAddressTitle => 'An';

  @override
  String get sendTxProgressDescription =>
      'Bitte warten, Transaktion wird gesendet';

  @override
  String get sendTxProgressTitle => 'Sende Transaktion';

  @override
  String get sending => 'Senden';

  @override
  String get sent => 'Gesendet';

  @override
  String get sentTo => 'Senden an';

  @override
  String get setPassword => 'Passwort festlegen';

  @override
  String get setPasswordSuccess => 'Passwort erfolgreich festgelegt';

  @override
  String get setWalletPassword => 'Wallet-Passwort festlegen';

  @override
  String get settingsHeader => 'Einstellungen';

  @override
  String get settingsTransfer => 'Von Papier-Wallet importieren';

  @override
  String get setupFailedMessage => 'Da hat etwas nicht funktioniert';

  @override
  String get shareHoosatMobile => 'Teile Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Hoosat Mobile-Wallet ausprobieren';

  @override
  String get shareHoosatMobileText =>
      'Probiere Hoosat Mobile, Hoosats offizielles mobiles Wallet!';

  @override
  String get somethingWentWrong => 'Da hat etwas nicht funktioniert';

  @override
  String get systemDefault => 'Standardeinstellung';

  @override
  String get tapToHide => 'Zum Verbergen tippen';

  @override
  String get tapToReveal => 'Zum Anzeigen tippen';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeHeader => 'Thema';

  @override
  String get themeLight => 'Hell';

  @override
  String get toggleTheme => 'Design wechseln';

  @override
  String get thisWallet => '#Dieses Wallet';

  @override
  String get to => 'An';

  @override
  String get toAddress => 'An Adresse';

  @override
  String get tooManyFailedAttempts => 'Zu viele Fehlversuche.';

  @override
  String get totalValue => 'Gesamtbetrag';

  @override
  String get transactionId => 'Transaktions ID';

  @override
  String get transactionsUppercase => 'TRANSAKTIONEN';

  @override
  String get transfer => 'Transferieren';

  @override
  String get transferClose => 'Tippe, um das Fenster zu schließen.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN wurden erfolgreich an Ihr Hoosat Mobile Wallet gesendet.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Ein Wallet mit einem Guthaben von $amount HTN wurde gefunden.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Tippe, um den Transfer zu bestätigen.\n';

  @override
  String get transferConfirmInfoThird =>
      'Der Vorgang kann einige Sekunden dauern.';

  @override
  String get transferError =>
      'Während des Transfers ist ein Fehler aufgetreten. Bitte versuchen Sie es später erneut.';

  @override
  String get transferHeader => 'Guthaben transferieren';

  @override
  String transferIntro(String button) {
    return 'Dieser Vorgang wird das Guthaben vom Papier-Wallet in Ihr Hoosat Mobile Wallet transferieren.\n\nTippe zum Starten auf \"$button\".';
  }

  @override
  String get transferLoading => 'Transfer läuft';

  @override
  String get transferManualHint => 'Bitte Seed eingeben.';

  @override
  String get transferNoFunds => 'Dieser Seed enthält keine HTN.';

  @override
  String get transferQrScanError =>
      'Dieser QR Code enthält keinen gültigen Seed.';

  @override
  String get transferQrScanHint =>
      'Scanne einen Hoosat \nSeed oder Private-Key';

  @override
  String get unconfirmed => 'unbestätigt';

  @override
  String get notAccepted => 'nicht akzeptiert';

  @override
  String get accepted => 'akzeptiert';

  @override
  String get unknown => 'unbekannt';

  @override
  String get unlock => 'Entsperren';

  @override
  String get unlockBiometrics =>
      'Authentifizieren, um Hoosat Mobile zu entsperren';

  @override
  String get unlockPin => 'PIN eingeben, um Hoosat Mobile zu entsperren';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Adresse anzeigen';

  @override
  String get viewTransaction => 'Transaktion anzeigen';

  @override
  String get walletAddresses => 'Wallet-Adressen';

  @override
  String get walletAddress => 'Wallet-Adresse';

  @override
  String get walletName => 'Wallet Name';

  @override
  String get walletNameDescription => 'Bitte Name für das Wallet eingeben';

  @override
  String get walletNameHint => 'Wallet Name';

  @override
  String get walletSetupAddressDiscovery => 'Adressensuche läuft';

  @override
  String get walletSetupMessage => 'Wallet-Einrichtung läuft';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'Warnung';

  @override
  String welcomeMessage(String version) {
    return 'Willkommen!\n\nDies ist Version $version von Hoosat Mobile - dem mobilen Wallet für Hoosat';
  }

  @override
  String get welcomeText =>
      'Willkommen bei Hoosat Mobile. Um fortzufahren, bitte ein neues Wallet erstellen oder ein bereits existierendes Wallet importieren.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString Minuten',
      one: '1 Minute',
    );
    return 'Nach $_temp0';
  }

  @override
  String get yes => 'Ja';

  @override
  String get yesButton => 'Ja';

  @override
  String get yesUppercase => 'JA';

  @override
  String get nodeNotSyncedException => 'Knoten ist nicht synchronisiert';

  @override
  String get nodeNoUTXOIndexException => 'Knoten hat keinen UTXO-Index';

  @override
  String get nodeSecureConnection => 'Sichere Verbindung';

  @override
  String get hoosatUriInvalid => 'Invalide Hoosat URI';

  @override
  String get compoundUtxos => 'Transaktionen zusammenfassen';

  @override
  String get compoundRequired => 'Kleine UTXOs konsolidieren';

  @override
  String get compoundRequiredDescription =>
      'Sie haben viele kleine ungenutzte Ausgaben (UTXOs). Durch Konsolidierung werden sie zu weniger, größeren UTXOs zusammengeführt, sodass zukünftige Sendungen schneller sind und möglicherweise geringere Gebühren erfordern. Dies erstellt eine oder mehrere Transaktionen und verursacht Netzwerkkosten.';

  @override
  String get compoundUtxosDescription => 'Mehrere UTXOs in eine kombinieren';

  @override
  String get compoundUtxosConfirmation => 'Transaktionen zusammenfassen?';

  @override
  String get compoundingUtxos => 'Transaktionen werden zusammengefasst';

  @override
  String get compoundingMessage => 'Bitte warten...';

  @override
  String get compoundSuccess => 'Kummulieren erfolgreich';

  @override
  String get compoundFailure =>
      'Zusammenfassen der Transaktionen fehlgeschlagen';

  @override
  String get fundsStillConfirmingTitle => 'Guthaben wird noch bestätigt';

  @override
  String get fundsStillConfirmingBody =>
      'Ein Teil des Guthabens auf diesem Konto wurde erst vor Kurzem empfangen und kann noch nicht gesendet werden – das Netzwerk verlangt zuerst eine kurze Reifezeit, meist wenige Minuten. Sie können warten und es erneut versuchen oder von einem anderen Konto mit gereiftem Guthaben senden.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Konto wechseln';

  @override
  String get compoundTooFewUtxos => 'Es werden mindestens zwei UTXOs benötigt';

  @override
  String get moveToMain => 'Auf Hauptkonto sammeln';

  @override
  String get moveToMainDescription =>
      'Den Saldo aller anderen Adressen auf Ihre Hauptadresse übertragen';

  @override
  String get moveToMainConfirmation => 'Alles auf das Hauptkonto verschieben?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Dadurch werden $amount $symbol von $count anderen Adresse(n) auf Ihre Hauptadresse verschoben. Es werden eine oder mehrere Transaktionen erstellt, für die Netzwerkgebühren anfallen.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Der Saldo aller Adressen liegt bereits auf dem Hauptkonto';

  @override
  String get movingToMain => 'Wird auf dem Hauptkonto gesammelt';

  @override
  String get moveToMainSuccess => 'Verschiebung auf das Hauptkonto erfolgreich';

  @override
  String get moveToMainFailure =>
      'Verschiebung auf das Hauptkonto fehlgeschlagen';

  @override
  String get moveToMainUppercased => 'VERSCHIEBEN';

  @override
  String get manageAccounts => 'Konten';

  @override
  String get manageAccountsDescription =>
      'Benannte Adressen hinzufügen und verwalten';

  @override
  String get mainAccountLabel => 'Hauptkonto';

  @override
  String get archiveAction => 'Archivieren';

  @override
  String get restoreAction => 'Wiederherstellen';

  @override
  String get archivedAccountsHeader => 'Archiviert';

  @override
  String get noAdditionalAccountsYet => 'Noch keine weiteren Konten';

  @override
  String get renameAccount => 'Konto umbenennen';

  @override
  String get accountLabelHint => 'Kontoname';

  @override
  String get saveUppercased => 'SPEICHERN';

  @override
  String get addUppercased => 'HINZUFÜGEN';

  @override
  String get sendFromLabel => 'Von';

  @override
  String get sendFromAny => 'Beliebig';

  @override
  String get home => 'Start';

  @override
  String get activity => 'Aktivität';

  @override
  String get totalBalance => 'Gesamtsaldo';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Jetzt verfügbar $spendable · Noch unterwegs $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Noch eintreffende Coins gehören Ihnen und können bald ausgegeben werden.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Die noch eintreffenden Coins können in $time ausgegeben werden.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Jetzt verfügbar $amount. Der Rest kann in $time ausgegeben werden.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Jetzt verfügbar $amount. Der Rest trifft noch ein.';
  }

  @override
  String get txTagWaiting => 'wartet auf Akzeptanz';

  @override
  String get txTagStatusUnknown => 'Status unbekannt';

  @override
  String get txTagNotAccepted => 'nicht akzeptiert';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'Bestätigung $n / $total';
  }

  @override
  String get submittedTo => 'Übermittelt an';

  @override
  String get testConnection => 'Verbindung testen';

  @override
  String get accountsOtherWalletHeader =>
      'Aus einem anderen Wallet gespeichert (nur Ansicht)';

  @override
  String get accountsOtherWalletNote =>
      'Dieses Wallet kann sie nicht ausgeben, daher werden sie nicht in seine Summe einbezogen. Öffnen Sie das Wallet, zu dem sie gehören, um sie zu verwenden.';

  @override
  String get noActivityTitle => 'Noch keine Aktivität';

  @override
  String get txTypeSent => 'Gesendet';

  @override
  String get txTypeReceived => 'Empfangen';

  @override
  String get txTypeThisWallet => 'Innerhalb des Wallets';

  @override
  String get txTypeMerged => 'Zusammengeführte Coins';

  @override
  String get noActivityMessage =>
      'Wenn Sie HTN senden oder empfangen, erscheint es hier.';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get show => 'Anzeigen';

  @override
  String get myAccounts => 'Meine Konten';

  @override
  String homeGreeting(String walletName) {
    return 'Hallo, $walletName';
  }

  @override
  String get balance => 'Saldo';

  @override
  String get maxSend => 'Sende Maximum';

  @override
  String get compoundUppercased => 'KUMMULIEREN';

  @override
  String get closeUppercased => 'SCHLIESSEN';

  @override
  String get scanMoreAddresses => 'Nach weiteren Adressen suchen';

  @override
  String get addressDiscovery => 'Adresssuche';

  @override
  String get scanningTitle => 'Suche';

  @override
  String get scanningDescription => 'Suche neue Adressen...';

  @override
  String get scanMore => 'NACH WEITEREN SUCHEN';

  @override
  String get scanFailedMessage =>
      'Suche fehlgeschlagen, bitte später erneut versuchen';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Aktuell';

  @override
  String get scannedIndex => 'Gesucht';

  @override
  String get newIndex => 'Neu';

  @override
  String get addressFilterDialogTitle => 'Adressfilter';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Zeige alle Adressen';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Zeige Adressen mit Guthaben';

  @override
  String get importOption24WordsTitle => '24 Wort Seed Phrase importieren';

  @override
  String get importOption24WordsDescription =>
      'Kompatibel mit Cli Wallet und Ledger';

  @override
  String get importOption12WordsTitle => '12 Wort Seed Phrase importieren';

  @override
  String get importOption12WordsDescription =>
      'Kompatibel mit Web Wallet und KDX';

  @override
  String get importOptionStandardWalletTitle => 'Standard-Wallet importieren';

  @override
  String get importOptionStandardWalletDescription =>
      'Wallets mit Standard-Ableitung und 12 oder 24 Wörtern, optional mit BIP39-Passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Legacy-Wallet importieren';

  @override
  String get importOptionLegacyWalletDescription =>
      'Wallets mit Legacy-Ableitung und 12 Wörtern, kompatibel mit dem alten Web Wallet und KDX';

  @override
  String get importOptionKpubTitle => 'Beobachtungswallet importieren';

  @override
  String get importOptionKpubDescription =>
      'Saldo und Transaktionen eines Wallet mit einem erweiterten öffentlichen Schlüssel überwachen';

  @override
  String get importKpub => 'Beobachtungswallet importieren';

  @override
  String get importKpubHint =>
      'Bitte erweiterten öffentlichen Schlüssel eingeben';

  @override
  String get importKpubClipboardError =>
      'Inhalt der Zwischenablage ist kein gültiger erweiterter öffentlicher Schlüssel';

  @override
  String get importKpubQrCodeError =>
      'QR-Code enthält keinen gültigen erweiterten öffentlichen Schlüssel';

  @override
  String get importKpubInvalidMessage =>
      'Bitte prüfen, dass der erweiterte öffentliche Schlüssel korrekt eingegeben wurde!';

  @override
  String get receiveAddressListEmpty => 'Liste der Empfangsadressen ist leer';

  @override
  String get changeAddressListEmpty => 'Liste der Wechsel-Adressen ist leer';

  @override
  String get hintAddressListEmpty =>
      'Adressfilter in der oberen rechten Ecke prüfen';

  @override
  String get invalidSecretPhrase => 'Ungültige Geheimwörter';

  @override
  String get invalidSecretPhraseDetails =>
      'Die eingegebenen Geheimwörter haben eine ungültige Prüfsumme.';

  @override
  String get invalidSecretPhraseConfirmation => 'Ich weiss was ich tue';

  @override
  String get contactSupport => 'Support kontaktieren';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Notiz:';

  @override
  String get optionalLabel => '(Optional)';

  @override
  String get buyHoosatSubtitle => 'Via Topper von Uphold';

  @override
  String get buyHoosatTitle => 'Kaufe Hoosat';

  @override
  String get buyHoosatMessage => 'Kaufe \$HTN schnell und einfach.';

  @override
  String get buyHoosatMessageSecondary =>
      'Service angeboten von Topper, Upholds Fiat-zu-Crypto-Einstieg';

  @override
  String get getStarted => 'Beginne';

  @override
  String get aboutTopperTitle => 'Über Topper';

  @override
  String get aboutTopperDescription =>
      'Topper von Uphold ist ein leicht zu verwendender Fiat-zu-Crypo-Einstieg, welcher es den Anwendern erlaubt, Crypto-Währungen via Kredit- bzw. Debitkarte oder Bankkonto zu kaufen.';

  @override
  String get moreInfo => 'Mehr Informationen';

  @override
  String get selectAddress => 'Adresse auswählen';

  @override
  String get kpubTitle => 'Erweiterter öffentlicher Schlüssel';

  @override
  String get kpubAuth => 'Zeige erweiterten öffentlichen Schlüssel';

  @override
  String get kpubDescription =>
      'Der erweiterte öffentliche Schlüssel kann verwendet werden, um ein Wallet \"nur-zum-anzeigen\" zu verwenden.';

  @override
  String get copyKpub => 'Kopiere Kpub';

  @override
  String get kpubCopied => 'Erweiterter öffentlicher Schlüssel kopiert';

  @override
  String get kpubCopyFailed =>
      'Kopieren des erweiterten öffentlichen Schlüssels fehlgeschlagen';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Wallet $addressType Adressen in die Zwischenablage kopiert';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Kopieren der Wallet $addressType Adressen fehlgeschlagen';
  }

  @override
  String get txReport => 'Transaktionsbericht';

  @override
  String get txReportSubtitle =>
      'CSV-Datei des Transaktionsverlaufen herunterladen';

  @override
  String get txReportDetails =>
      'Transaktionsbericht im CSV-Format erzeugen, welcher die gesamte Liste der Transaktionen dieses Wallet enthält.';

  @override
  String get txReportOptionIgnoreCompound =>
      'Vermischungstransaktionen ignorieren';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Transaktionen an sich selbst ignorieren';

  @override
  String get txReportOptionRefreshTxs => 'Transaktionen neu laden';

  @override
  String get txReportGenerate => 'Erzeugen';

  @override
  String get txReportStatusRefreshing => 'Transaktionen werden neu geladen';

  @override
  String get txReportStatusLoading => 'Lade Transaktionen';

  @override
  String get txReportStatusReady => 'Transaktionsbericht ist fertig!';

  @override
  String get txReportGetReport => 'Bericht herunterladen';

  @override
  String get txReportDate => 'Datum';

  @override
  String get txReportSentAmount => 'Gesendeter Betrag';

  @override
  String get txReportSentCurrency => 'Gesendete Währung';

  @override
  String get txReportReceivedAmount => 'Empfangener Betrag';

  @override
  String get txReportReceivedCurrency => 'Empfangene Währung';

  @override
  String get txReportFeeAmount => 'Betrag der Gebühren';

  @override
  String get txReportFeeCurrency => 'Währung der Gebühren';

  @override
  String get txReportLabel => 'Bezeichnung';

  @override
  String get txReportDescription => 'Beschreibung';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Notiz';

  @override
  String get txReportLabelCost => 'kostet';

  @override
  String get txReportFeeForCompound => 'Gebühr für Mischungstransaktion';

  @override
  String get txReportFeeForSelfSend => 'Gebühr um an eigene Adresse zu senden';

  @override
  String get txReportError => 'Fehler beim Erzeugen des Berichtes';

  @override
  String txReportNoTxs(int numberOf) {
    return '$numberOf Transaktionen gefunden.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs von $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Transaktionsfilter';

  @override
  String get txFilterDialogOptionAllTxs => 'Zeige alle Transaktionen';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Verberge alle nicht akzeptierten Coinbase-Transaktionen';

  @override
  String get changeAddressModeTitle => 'Verhalten der Wechselgeld-Adresse';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Jede Adresse behält ihren eigenen Saldo, und das Wechselgeld bleibt dort';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Jedes Mal wird eine neue Adresse verwendet (privat, der Saldo verteilt sich)';

  @override
  String get changeAddressModeDialogTitle =>
      'Verhalten der Wechselgeld-Adresse';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Salden auf jeder Adresse behalten';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Privat';

  @override
  String get requestPasswordHeader => 'Passwort abfragen';

  @override
  String get requestPasswordAtLaunch => 'Beim Start';

  @override
  String get requestPasswordWhenLocked => 'Wenn gesperrt';

  @override
  String get requestPasswordWhenSigning => 'Beim Signieren';

  @override
  String get importWalletAdvancedOptions => 'Erweiterte Optionen';

  @override
  String get bip39Passphrase => 'BIP39-Passphrase';

  @override
  String get bip39PassphraseWarning =>
      'HINWEIS: Dies ist kein Wallet-Passwort. Unterschiedliche BIP39-Passphrasen öffnen unterschiedliche Wallets.';

  @override
  String get bip39PassphraseEnter => 'Passphrase eingeben';

  @override
  String get bip39PassphraseConfirm => 'Passphrase bestätigen';

  @override
  String get bip39PassphraseMismatch =>
      'Die Passphrasen stimmen nicht überein!';

  @override
  String get bip39PassphraseNote => 'Wallet mit BIP39-Passphrase.';

  @override
  String get feePriorityHint => 'Prioritätsgebühr eingeben';

  @override
  String get feeBaseUppercase => 'BASISGEBÜHR';

  @override
  String get feePriorityUppsercase => 'PRIORITÄTSGEBÜHR';

  @override
  String get feeUpdateAddressError => 'Zieladresse wurde nicht erkannt';

  @override
  String get feeUpdateRebuildError =>
      'Transaktion konnte nicht neu erstellt werden';

  @override
  String get feeUpdateRebuildError2 =>
      'Transaktion konnte mit der neuen Gebühr nicht neu erstellt werden';

  @override
  String get feeUpdateError => 'Gebühr konnte nicht aktualisiert werden';

  @override
  String get feeUpdate => 'Gebühr aktualisieren';

  @override
  String get feeUpdateTitle => 'Gebühr wird aktualisiert';

  @override
  String get feeSheetRecommendedPriority => 'Empfohlene Prioritätsgebühren';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Die neue Prioritätsgebühr muss mindestens $amount $symbol betragen';
  }

  @override
  String get txPending => 'AUSSTEHEND';

  @override
  String get txPendingMessage => 'Diese Transaktion steht aus';

  @override
  String get txPendingTitle => 'Ausstehende Transaktion';

  @override
  String get txPendingContent =>
      'Im Mempool befinden sich ausstehende Transaktionen.';

  @override
  String get txPendingActionUpdateFee => 'Transaktionsgebühr aktualisieren';

  @override
  String get txPendingActionRbf => 'Per Gebühr ersetzen (RBF)';

  @override
  String get txInMempool => 'im Mempool';

  @override
  String get utxoSelectionTitle => 'UTXOs auswählen';

  @override
  String get utxoSelectionHint => 'Bitte wählen Sie weitere UTXOs aus';

  @override
  String get quantumSafeBadge => 'Quantensicher';

  @override
  String get receiveQuantumNote =>
      'Diese Adresse hat die zusätzliche Sicherheitsebene. Einige Wallets und Börsen können noch nicht an sie senden. Wenn eine Zahlung nicht durchgeht, nutze stattdessen eine Standard-Adresse.';

  @override
  String get receiveUseStandard => 'Stattdessen Standardadresse verwenden';

  @override
  String get receiveUseQuantum => 'Quantensichere Adresse verwenden';

  @override
  String get receiveStandardWarning =>
      'Eine Standard-Adresse funktioniert überall, hat aber nicht die zusätzliche Sicherheitsebene. Coins, die hier eingehen, bleiben auf einer Standard-Adresse, bis du sie aktualisierst.';

  @override
  String get upgradeQuantumTitle => 'Mehr Sicherheit für dein Wallet';

  @override
  String get upgradeQuantumCardText =>
      'Gib deinen Coins eine zusätzliche Sicherheitsebene. Ein Tipp, den Rest erledigt die App.';

  @override
  String get upgradeQuantumButton => 'Upgrade';

  @override
  String get upgradeQuantumContinue => 'Weiter';

  @override
  String get upgradeQuantumStop => 'Stopp';

  @override
  String get upgradeQuantumExplain =>
      'Quantensichere Adressen fügen deinen Coins eine zusätzliche Sicherheitsebene hinzu. Beim Upgrade werden deine Coins von deinen Standard-Adressen auf deine eigene quantensichere Adresse verschoben. Es ist freiwillig, und du behältst die ganze Zeit die Kontrolle über deine Coins.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Jede verschobene Coin kostet eine kleine Netzwerkgebühr (etwa 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Das kann einige Minuten dauern. Lass die App geöffnet.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count Coins ($amount $symbol) auf Standardadressen';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count Coins auf deiner quantensicheren Adresse';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Alle deine Coins haben die zusätzliche Sicherheitsebene.';

  @override
  String get upgradeQuantumDone =>
      'Fertig. Deine Coins haben jetzt die zusätzliche Sicherheitsebene.';

  @override
  String get upgradeQuantumMoreOptions => 'Weitere Optionen';

  @override
  String get upgradeQuantumAmountLabel =>
      'Nur etwa diesen Betrag upgraden (optional)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Dieses Wallet verwendet ein zusätzliches geheimes Wort (eine Passphrase), daher ist das quantensichere Upgrade dafür nicht verfügbar: Andere Hoosat-Wallets könnten diese Coins nicht öffnen. Deine Coins sind sicher und das Wallet funktioniert wie bisher. Für die zusätzliche Sicherheit erstelle ein neues Wallet und sende deine Coins dorthin.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Das ist ein reines Ansichts-Wallet und kann daher nicht aktualisiert werden.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Diese ältere Wallet-Art kann nicht aktualisiert werden. Für die zusätzliche Sicherheit erstelle ein neues Wallet und sende deine Coins dorthin.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Die Adressen für die zusätzliche Sicherheit konnten nicht vorbereitet werden. Es wurden keine Coins verschoben. Bitte prüfe deine Verbindung und versuche es in einer Minute erneut.';

  @override
  String get standardFirstTitle => 'Standardadressen zuerst anzeigen';

  @override
  String get standardFirstOn =>
      'An. Die Empfangen-Bildschirme öffnen mit einer Standardadresse. Quantensichere Adressen bleiben verfügbar, und du kannst jederzeit wechseln.';

  @override
  String get standardFirstOff =>
      'Aus. Die Empfangen-Bildschirme öffnen mit der quantensicheren Adresse, mit einem Schalter zu einer Standardadresse.';

  @override
  String get upgradeQuantumNoDestination =>
      'Es konnte nicht ermittelt werden, wohin deine Coins verschoben werden sollen. Es wurden keine Coins verschoben. Bitte schließe dieses Fenster und versuche es in einer Minute erneut.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Noch $left von $total Coins zu verschieben';
  }

  @override
  String get walletSetupQuantum =>
      'Quantensichere Adressen werden eingerichtet…';

  @override
  String get newStandardWalletAdvanced =>
      'Erweitert: Standard-Wallet erstellen';

  @override
  String get newStandardWalletNote =>
      'Ein Standard-Wallet hat nicht die zusätzliche Sicherheitsebene. Du kannst es jederzeit aktualisieren.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Jedes deiner Konten wird in ein quantensicheres Konto mit demselben Namen verschoben.';

  @override
  String get upgradeQuantumChooseCoins => 'Wähle die Coins für das Upgrade';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count Coins ausgewählt';
  }

  @override
  String get scopeMainStandard => 'Hauptkonto (Standard)';

  @override
  String get scopeMainQuantum => 'Hauptkonto (quantensicher)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standard)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (quantensicher)';
  }

  @override
  String get accountsTabQuantum => 'Quantensicher';

  @override
  String get accountsTabStandard => 'Standard';

  @override
  String get accountsQuantumIntro =>
      'Diese Konten haben die zusätzliche Sicherheitsebene (quantensichere Adressen).';

  @override
  String get accountsStandardIntro =>
      'Diese Konten verwenden Standard-Adressen. Du kannst sie für eine zusätzliche Sicherheitsebene aktualisieren.';

  @override
  String get accountsUpgradeStandard => 'Auf quantensicher upgraden';

  @override
  String get accountsQuantumNotReady =>
      'Dieses Wallet hat noch keine quantensicheren Adressen.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Deine quantensicheren Adressen sind bereit. Es gab nichts zu verschieben.';
}
