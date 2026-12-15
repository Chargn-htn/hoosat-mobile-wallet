// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get account => 'Account';

  @override
  String get accounts => 'Accounts';

  @override
  String get ackBackedUp =>
      'Weet je zeker dat je een back-up hebt gemaakt van jouw Secret Phrase?';

  @override
  String get add => 'Toevoegen';

  @override
  String get addAccount => 'Account toevoegen';

  @override
  String get addContact => 'Contact toevoegen';

  @override
  String get addNode => 'Node toevoegen';

  @override
  String get addNodeFailed => 'Hoosat node toevoegen mislukt';

  @override
  String addNodeFailedMessage(String error) {
    return 'Mislukt: $error';
  }

  @override
  String get addNodeSuccess => 'Node Succesvol Toegevoegd';

  @override
  String get addingNodeMessage => 'Wacht even terwijl de node wordt verbonden';

  @override
  String get addingNodeTitle => 'Node wordt toegevoegd';

  @override
  String get address => 'Adres';

  @override
  String get addressCopied => 'Adres gekopieerd';

  @override
  String get addressCopiedFailed => 'Adres kopiëren is mislukt';

  @override
  String get addressHint => 'Voer adres in';

  @override
  String get addressMising => 'Voer a.u.b. een adres in';

  @override
  String get addressShare => 'Deel adres';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'Geavanceerd';

  @override
  String get amount => 'Hoeveelheid';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Hoeveelheid $amount $coin';
  }

  @override
  String get amountMissing => 'Voer a.u.b. een hoeveelheid in';

  @override
  String get amountZero => 'Hoeveelheid kan geen nul zijn';

  @override
  String get areYouSure => 'Weet je het zeker?';

  @override
  String get authBiometricMessage => 'Verificatie om wallet toe te voegen';

  @override
  String get authMethod => 'Verificatiemethode';

  @override
  String get authPinMessage => 'Vul pincode in om wallet toe te voegen';

  @override
  String get autoLockHeader => 'Automatisch vergrendelen';

  @override
  String get available => 'Beschikbaar';

  @override
  String get back => 'Terug';

  @override
  String get backupConfirmButton => 'Ik heb er een back-up van gemaakt';

  @override
  String get backupSecretPhrase => 'Backup Secret Phrase';

  @override
  String get missingSecretPhrase => 'Secret Phrase ontbreekt';

  @override
  String get biometricsMethod => 'Biometrie';

  @override
  String get blockExplorer => 'Blok verkenner';

  @override
  String get cancel => 'Annuleer';

  @override
  String get change => 'Verander';

  @override
  String get changeAddress => 'Verander adres';

  @override
  String get changeAddressCopied => 'Verander adres gekopiëerd';

  @override
  String get changeIndex => 'Verander Index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Verander $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Controleer aub camera toestemming';

  @override
  String get clipboardEmpty => 'Klembord is leeg';

  @override
  String get close => 'Sluiten';

  @override
  String get confirm => 'Bevestig';

  @override
  String get confirmPasswordHint => 'Bevestig het wachtwoord';

  @override
  String confirmations(String confirmations) {
    return '$confirmations bevestigingen';
  }

  @override
  String get confirmed => 'bevestigd';

  @override
  String get confirmedMaturing => 'bevestigd · rijpt';

  @override
  String get confirming => 'bevestigen';

  @override
  String contactAdded(String contactName) {
    return '$contactName is toegevoegd aan contacten';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adres gekopieerd';
  }

  @override
  String get contactExists => 'Contact bestaat al';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Ongeldige contact naam';

  @override
  String get contactNameHint => 'Voer naam in @';

  @override
  String get contactNameMissing => 'Kies een naam voor dit contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName is verwijderd uit contacten!';
  }

  @override
  String get contactsHeader => 'Contacten';

  @override
  String get contactsImportErr => 'Contacten importeren mislukt';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts contacten succesvol geïmporteerd';
  }

  @override
  String get copied => 'Gekopieerd';

  @override
  String get copy => 'Kopiëren';

  @override
  String get copyAddress => 'Kopieer adres';

  @override
  String get copyErrorButton => 'Kopieer fout';

  @override
  String get createAPasswordHeader => 'Creëer een wachtwoord.';

  @override
  String get createPasswordFirstParagraph =>
      'Je kan een wachtwoord maken om extra beveiliging aan jouw wallet toe te voegen.';

  @override
  String get createPasswordHint => 'Creëer een wachtwoord';

  @override
  String get createPasswordSecondParagraph =>
      'Wachtwoord is optioneel en jouw wallet wordt in ieder geval met je pincode of biometrisch beveiligd.';

  @override
  String get createPasswordSheetHeader => 'Creëer';

  @override
  String get currency => 'Valuta';

  @override
  String get currencyPoweredBy => 'Powered by CoinGecko';

  @override
  String get defaultAccountName => 'Adres 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Ontvang $addressIndex';
  }

  @override
  String get defaultWalletName => 'Mijn wallet';

  @override
  String get disablePasswordSheetHeader => 'Uitschakelen';

  @override
  String get disablePasswordSuccess => 'Wachtwoord is uitgeschakeld';

  @override
  String get disableWalletPassword => 'Wachtwoord van je wallet uitschakelen';

  @override
  String get doContinue => 'Doorgaan';

  @override
  String get donate => 'Doneer';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'Niet meer laten zien';

  @override
  String get emptyCardIntroUtxos =>
      'Dit is de UTXOs tab. Alle UTXOs in je wallet zullen hier te zien zijn';

  @override
  String get emptyResult => 'Leeg resultaat';

  @override
  String get emptyWalletName => 'Naam wallet kan niet leeg zijn';

  @override
  String get encryptionFailedError =>
      'Kan geen wachtwoord voor je wallet instellen';

  @override
  String get enterAddress => 'Vul adres in';

  @override
  String get enterAmount => 'Vul bedrag in';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Notitie invoeren';

  @override
  String get enterPasswordHint => 'Voer je wachtwoord in';

  @override
  String get errorMessageCopied => 'Fout melding gekopieerd naar klembord';

  @override
  String get exampleCardIntro =>
      'Dit is de transactie Tab. Wanneer je een transactie stuurt of ontvangt, is deze hier te zien.';

  @override
  String get export => 'Exporteren';

  @override
  String get fee => 'Tarief';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Tarief $amount $coin';
  }

  @override
  String get feeTitle => 'TARIEF';

  @override
  String get fetchingTransactions => 'Transacties ophalen';

  @override
  String get fingerprintSeedBackup =>
      'Authoriseer om een back-up van je Secret Phrase te maken';

  @override
  String get goBackButton => 'Ga terug';

  @override
  String get gotItButton => 'Begrepen!';

  @override
  String get import => 'Importeren';

  @override
  String get importSecretPhrase => 'Importeer Secret Phrase';

  @override
  String get importSecretPhraseHint =>
      'Vul hieronder jouw uit 24 woorden bestaande Secret Phrase in';

  @override
  String get importSecretPhraseHintCombo =>
      'Voer hieronder alsjeblieft jouw seed phrase bestaande uit 12 of 24 woorden in.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Voer hieronder uw seed phrase van 12 woorden in.';

  @override
  String get importWallet => 'Importeer wallet';

  @override
  String get importWalletDescription => 'Selecteer hieronder een optie.';

  @override
  String get instantly => 'Direct';

  @override
  String get insufficientBalance => 'Onvoldoende saldo';

  @override
  String get insufficientBalanceDetails =>
      'Je hebt niet genoeg HTN voor deze transactie';

  @override
  String get invalidAddress => 'Ongeldig adres van ontvanger';

  @override
  String get invalidAmount => 'Ongeldige hoeveelheid';

  @override
  String get invalidChecksumMessage =>
      'Controleer a.u.b. of je Secret Phrase\n goed is ingevoerd!';

  @override
  String get invalidKpubMessage =>
      'Controleer alsjeblieft of je extended public key juist is ingevoerd!';

  @override
  String get invalidDestinationAddress => 'Ongeldig ontvangstadres';

  @override
  String get invalidPassword => 'Wachtwoord ongeldig';

  @override
  String get hoosatDevFund => 'Hoosat Dev Fund';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Taal';

  @override
  String get loadingTransactions => 'Laden Transacties...';

  @override
  String get lockAppSetting => 'Authoriseer bij opstarten';

  @override
  String get locked => 'Vergrendeld';

  @override
  String get loggingOutMessage => 'Uitloggen...';

  @override
  String get logout => 'Uitloggen';

  @override
  String get logoutDialogContent =>
      'Weet je zeker dat je uit wil loggen bij deze portemonnee?';

  @override
  String get logoutOrSwitchWallet => 'Uitloggen / Portemonnee wisselen';

  @override
  String get manage => 'Beheren';

  @override
  String get manualEntry => 'Handmatige invoer';

  @override
  String get networkHeader => 'Netwerk';

  @override
  String get newAddress => 'Nieuw adres';

  @override
  String get newWallet => 'Nieuwe wallet';

  @override
  String get nextButton => 'Volgende';

  @override
  String get no => 'Nee';

  @override
  String get noContactsExport =>
      'Er zijn geen contacten aanwezig om te exporteren';

  @override
  String get noContactsImport =>
      'Geen nieuwe contacten gevonden om te importeren';

  @override
  String get noQrCodeFound => 'Geen QR code gevonden';

  @override
  String get noSkipButton => 'Nee, overslaan';

  @override
  String get noUppercase => 'Nee';

  @override
  String get nodeAddress => 'Hoosat Node';

  @override
  String get nodeDeleteMessage => 'Weet je zeker dat je het wil verwijderen?';

  @override
  String get nodeDeleteTitle => 'Verwijderen Hoosat Node configuratie?';

  @override
  String get nodeNameEmpty => 'Node naam kan niet leeg zijn';

  @override
  String get nodeNameHint => 'Node Naam invoeren';

  @override
  String get nodeUrlHint => 'Invoeren Node URL';

  @override
  String get nodeUrlInvalid => 'Invalide node URL';

  @override
  String get nodesSheetTitle => 'Hoosat Nodes';

  @override
  String get off => 'Uit';

  @override
  String get on => 'Aan';

  @override
  String get paperWallet => 'Paper wallet';

  @override
  String get passwordBlank => 'Wachtwoord mag niet leeg zijn';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Je hebt geen wachtwoord meer nodig deze wallet te openen.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Dit wachtwoord is vereist om deze wallet mee te openen.';

  @override
  String get passwordsDontMatch => 'Wachtwoorden komen niet overeen';

  @override
  String get pasteMnemonicError =>
      'Klembord inhoud is geen geldige Secret Phrase';

  @override
  String get pending => 'Afwachten';

  @override
  String get pinConfirmError => 'Pincodes komen niet overeen';

  @override
  String get pinConfirmTitle => 'Bevestig pincode';

  @override
  String get pinCreateTitle => 'Creëer een 6-cijferige pincode';

  @override
  String get pinEnterTitle => 'Voer pincode in';

  @override
  String get pinInvalid => 'Ongeldige pincode ingevoerd';

  @override
  String get pinMethod => 'Pincode';

  @override
  String get pinSeedBackup =>
      'Vul je pincode in om een back up te maken van je Secret Phrase';

  @override
  String get preferences => 'Voorkeuren';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get qrInvalidAddress => 'QR code bevat geen geldig adres';

  @override
  String get qrInvalidSeed => 'QR code bevat geen geldige seed of private key';

  @override
  String get qrMnemonicError => 'QR code bevat geen geldige Secret Phrase';

  @override
  String get receive => 'Ontvang';

  @override
  String get receiveAddress => 'Ontvangstadres';

  @override
  String get receiveAddressCopied => 'Ontvangstadres gekopieerd';

  @override
  String get receiveIndex => 'Ontvang Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Ontvang $addressIndex';
  }

  @override
  String get received => 'Ontvangen';

  @override
  String get removeContact => 'Verwijder contact';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Weet je zeker dat je het contact $contactName wilt verwijderen?';
  }

  @override
  String get removeWalletAction => 'Verwijder wallet';

  @override
  String get removeWalletBiometricsMessage =>
      'Authenticatie om wallet te verwijderen';

  @override
  String get removeWalletDetail =>
      'Als u deze wallet verwijdert, worden je Secret Phrase en alle aan de wallet gerelateerde gegevens van dit apparaat verwijderd. Als er geen back-up wordt gemaakt van je Secret Phrase, heb je nooit meer toegang tot je fondsen.';

  @override
  String get removeWalletPinMessage => 'Vul PIN in om wallet te verwijderen';

  @override
  String get removeWalletReassurance =>
      'Zolang je een back-up van de Secret Phrase hebt gemaakt, hoef je je nergens zorgen over te maken.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Wachtwoord vereist om deze wallet te openen';

  @override
  String get restartSetupButton => 'Setup herstarten';

  @override
  String get scanQrCode => 'Scan QR Code';

  @override
  String get scanQrCodeError => 'Kan QR-code niet analyseren';

  @override
  String get scanFromImage => 'Scannen vanuit afbeelding';

  @override
  String get toggleFlash => 'Zaklamp aan/uit';

  @override
  String get riskDisclosureHeader => 'Voordat je begint';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet is een non-custodial wallet. Je Secret Phrase en privésleutels worden alleen op dit apparaat aangemaakt en opgeslagen – wij zien ze nooit, slaan ze op geen enkele server op en kunnen ze niet voor je herstellen.';

  @override
  String get riskDisclosureWarning =>
      'Als je je Secret Phrase kwijtraakt, bestaat er geen wachtwoordreset en geen supportteam dat je geld kan terughalen. Je bent zelf als enige verantwoordelijk voor het veilig bewaren ervan.';

  @override
  String get riskDisclosureAccept => 'Ik begrijp het, doorgaan';

  @override
  String get secretInfo =>
      'In het volgende scherm zie je jouw Secret Phrase. Het is een wachtwoord voor toegang tot jouw fondsen. Het is cruciaal dat je er een back-up van maakt en het nooit met iemand deelt.';

  @override
  String get secretInfoHeader => 'Veiligheid eerst!';

  @override
  String get secretPhrase => 'Secret Phrase';

  @override
  String get verifyBackupTitle => 'Controleer je back-up';

  @override
  String get verifyBackupInstruction =>
      'Kies voor elke positie het juiste woord om te bevestigen dat je je Secret Phrase hebt opgeslagen.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Wat is woord #$index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Dat klopt niet helemaal. Controleer je back-up en probeer het opnieuw.';

  @override
  String get secretPhrase12Words => '12 woorden';

  @override
  String get secretPhrase24Words => '24 woorden';

  @override
  String get secretWarning =>
      'Als je jouw apparaat verliest of deze app verwijdert, heb je jouw Secret Phrase nodig om je fondsen te herstellen!';

  @override
  String get securityHeader => 'Beveiliging';

  @override
  String get securitySettingsBiometrics =>
      'Verifieer om de beveiligingsinstellingen te openen';

  @override
  String get securitySettingsPin =>
      'Voer je pincode in om de beveiligingsinstellingen te openen';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Bericht ondertekenen';

  @override
  String get signMessageCopySignature => 'Handtekening kopiëren';

  @override
  String get signMessageDescription =>
      'Onderteken een bericht met een van de adressen van je wallet';

  @override
  String get signMessageHint => 'Voer een bericht in om te ondertekenen';

  @override
  String get signMessageSignatureCopied => 'Handtekening gekopieerd';

  @override
  String get signMessageSigned => 'Bericht ondertekend';

  @override
  String get signMessageTooLong => 'Het bericht is te lang';

  @override
  String get seedInvalid => 'Seed is ongeldig';

  @override
  String get nodeUnreachable =>
      'Je node is niet bereikbaar. Saldi kunnen verouderd zijn.';

  @override
  String get nodeUnreachableRetry => 'Opnieuw proberen';

  @override
  String get send => 'Verstuur';

  @override
  String get sendConfirm => 'Stuur';

  @override
  String get sendError =>
      'Er is een fout opgetreden. Probeer het later nog eens.';

  @override
  String get sendNote => 'NOTITIE';

  @override
  String get sendToAddressTitle => 'naar';

  @override
  String get sendTxProgressDescription =>
      'Wacht even tot de transactie is verstuurd';

  @override
  String get sendTxProgressTitle => 'Transactie versturen';

  @override
  String get sending => 'Versturen';

  @override
  String get sent => 'Verstuurd';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Wachtwoord aanmaken';

  @override
  String get setPasswordSuccess =>
      'Wachtwoord van je wallet is succesvol ingesteld';

  @override
  String get setWalletPassword => 'Stel een wachtwoord voor je portemonnee in';

  @override
  String get settingsHeader => 'Instellingen';

  @override
  String get settingsTransfer => 'Van Paper Wallet importeren';

  @override
  String get setupFailedMessage => 'Er is iets verkeerd gegaan';

  @override
  String get shareHoosatMobile => 'Deel Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Probeer de Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText =>
      'Probeer Hoosat Mobile! Hoosat Mobiele Wallet.\nWebsite - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Er is iets verkeerd gegaan';

  @override
  String get systemDefault => 'Systeem standaardinsteliingen';

  @override
  String get tapToHide => 'Tik om te verbergen';

  @override
  String get tapToReveal => 'Tik om zichtbaar te maken';

  @override
  String get themeDark => 'Donker thema';

  @override
  String get themeHeader => 'Thema';

  @override
  String get themeLight => 'Licht thema';

  @override
  String get toggleTheme => 'Thema wisselen';

  @override
  String get thisWallet => '#Deze Wallet';

  @override
  String get to => 'Naar';

  @override
  String get toAddress => 'Naar Adres';

  @override
  String get tooManyFailedAttempts => 'Te veel mislukte ontgrendelpogingen.';

  @override
  String get totalValue => 'Totale Waarde';

  @override
  String get transactionId => 'Transactie ID';

  @override
  String get transactionsUppercase => 'TRANSACTIES';

  @override
  String get transfer => 'Overzetten';

  @override
  String get transferClose => 'Tik ergens om het venster te sluiten.';

  @override
  String transferComplete(String amount) {
    return '$amount Hoosat succesvol overgezet naar jouw Hoosat Mobile Wallet.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Een wallet met een saldo van $amount HTN is gedetecteerd.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Tik op bevestigen om het saldo over te zetten.\n';

  @override
  String get transferConfirmInfoThird =>
      'Het overzetten kan enkele seconden duren om te voltooien.';

  @override
  String get transferError =>
      'Tijdens het overzetten is er een fout opgetreden. Probeer het later nog eens.';

  @override
  String get transferHeader => 'Saldo overzetten';

  @override
  String transferIntro(String button) {
    return 'Met dit proces wordt het saldo van een paper wallet overgezet naar jouw Hoosat Mobile Wallet.\n\nTik op de \"$button\" knop om te starten.';
  }

  @override
  String get transferLoading => 'Overzetten';

  @override
  String get transferManualHint => 'A.u.b. hieronder de seed invoeren.';

  @override
  String get transferNoFunds => 'Op deze seed staat geen HTN.';

  @override
  String get transferQrScanError => 'Deze QR-code bevat geen geldige seed.';

  @override
  String get transferQrScanHint => 'Scan een Hoosat \nseed of een private key';

  @override
  String get unconfirmed => 'onbevestigd';

  @override
  String get notAccepted => 'niet geaccepteerd';

  @override
  String get accepted => 'geaccepteerd';

  @override
  String get unknown => 'Onbekend';

  @override
  String get unlock => 'Ontgrendelen';

  @override
  String get unlockBiometrics => 'Verifiëren om wallet te ontgrendelen';

  @override
  String get unlockPin => 'PIN invoeren om wallet te ontgrendelen';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Bekijk adres';

  @override
  String get viewTransaction => 'Bekijk transactie';

  @override
  String get walletAddresses => 'Adressen van je Wallet';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Naam van je wallet';

  @override
  String get walletNameDescription => 'Vul een naam voor je Wallet in';

  @override
  String get walletNameHint => 'Naam van je Wallet';

  @override
  String get walletSetupAddressDiscovery => 'Lopende adresdetectie';

  @override
  String get walletSetupMessage => 'Set up van je Wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'WAARSCHUWING';

  @override
  String welcomeMessage(String version) {
    return 'Welkom!\n\nDit is versie $version van Hoosat Mobile - de mobiele wallet voor Hoosat';
  }

  @override
  String get welcomeText =>
      'Welkom bij Hoosat Mobile. Creëer een nieuwe wallet of importeer een bestaande wallet om verder te gaan.';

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
    return 'Na $_temp0';
  }

  @override
  String get yes => 'Ja';

  @override
  String get yesButton => 'Ja';

  @override
  String get yesUppercase => 'JA';

  @override
  String get nodeNotSyncedException => 'Node draait niet synchroon';

  @override
  String get nodeNoUTXOIndexException => 'Node heeft geen UTXO index';

  @override
  String get nodeSecureConnection => 'Beveiligde verbinding';

  @override
  String get hoosatUriInvalid => 'Ongeldige Hoosat URI';

  @override
  String get compoundUtxos => 'Transacties compounden';

  @override
  String get compoundRequired => 'Kleine UTXO\'s consolideren';

  @override
  String get compoundRequiredDescription =>
      'Je hebt veel kleine onbestede outputs. Consolideren voegt ze samen tot minder, grotere UTXO\'s zodat toekomstige betalingen sneller zijn en mogelijk lagere kosten hebben. Dit maakt één of meer transacties aan en brengt netwerkkosten met zich mee.';

  @override
  String get compoundUtxosDescription => 'Combineer meerdere UTXOs in één';

  @override
  String get compoundUtxosConfirmation => 'Transacties compounden?';

  @override
  String get compoundingUtxos => 'Transacties aan het compounden';

  @override
  String get compoundingMessage => 'Even wachten...';

  @override
  String get compoundSuccess => 'Compounden gelukt';

  @override
  String get compoundFailure => 'Transacties compounden is mislukt';

  @override
  String get fundsStillConfirmingTitle => 'Tegoed wordt nog bevestigd';

  @override
  String get fundsStillConfirmingBody =>
      'Een deel van het tegoed op dit account is te recent ontvangen om al te versturen – het netwerk vereist eerst een korte rijpingstijd, meestal een paar minuten. Je kunt wachten en het opnieuw proberen, of versturen vanaf een ander account met gerijpt tegoed.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Account wisselen';

  @override
  String get compoundTooFewUtxos => 'Ten minste twee UTXO\'s zijn vereist';

  @override
  String get moveToMain => 'Verzamelen op Hoofd';

  @override
  String get moveToMainDescription =>
      'Verplaats het saldo van alle andere adressen naar je hoofdadres';

  @override
  String get moveToMainConfirmation => 'Alles naar Hoofd verplaatsen?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Hiermee verplaats je $amount $symbol van $count ander(e) adres(sen) naar je hoofdadres. Er worden een of meer transacties aangemaakt en er worden netwerkkosten in rekening gebracht.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Het saldo van alle adressen staat al op Hoofd';

  @override
  String get movingToMain => 'Verzamelen op Hoofd';

  @override
  String get moveToMainSuccess => 'Verplaatsen naar Hoofd geslaagd';

  @override
  String get moveToMainFailure => 'Verplaatsen naar Hoofd mislukt';

  @override
  String get moveToMainUppercased => 'VERPLAATS';

  @override
  String get manageAccounts => 'Accounts';

  @override
  String get manageAccountsDescription =>
      'Voeg benoemde adressen toe en beheer ze';

  @override
  String get mainAccountLabel => 'Hoofd';

  @override
  String get archiveAction => 'Archiveren';

  @override
  String get restoreAction => 'Herstellen';

  @override
  String get archivedAccountsHeader => 'Gearchiveerd';

  @override
  String get noAdditionalAccountsYet => 'Nog geen extra accounts';

  @override
  String get renameAccount => 'Account hernoemen';

  @override
  String get accountLabelHint => 'Accountnaam';

  @override
  String get saveUppercased => 'OPSLAAN';

  @override
  String get addUppercased => 'TOEVOEGEN';

  @override
  String get sendFromLabel => 'Van';

  @override
  String get sendFromAny => 'Elk';

  @override
  String get home => 'Start';

  @override
  String get activity => 'Activiteit';

  @override
  String get totalBalance => 'Totaalsaldo';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Nu beschikbaar $spendable · Nog onderweg $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Coins die nog onderweg zijn, zijn van jou en kunnen binnenkort worden uitgegeven.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'De coins die nog onderweg zijn, kunnen over $time worden uitgegeven.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Nu beschikbaar $amount. De rest kan over $time worden uitgegeven.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Nu beschikbaar $amount. De rest is nog onderweg.';
  }

  @override
  String get txTagWaiting => 'wacht op acceptatie';

  @override
  String get txTagStatusUnknown => 'status onbekend';

  @override
  String get txTagNotAccepted => 'niet geaccepteerd';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'bevestigen $n / $total';
  }

  @override
  String get submittedTo => 'Ingediend bij';

  @override
  String get testConnection => 'Verbinding testen';

  @override
  String get accountsOtherWalletHeader =>
      'Opgeslagen vanuit een andere wallet (alleen weergave)';

  @override
  String get accountsOtherWalletNote =>
      'Deze wallet kan ze niet uitgeven, dus ze tellen niet mee in het totaal. Open de wallet waartoe ze behoren om ze te gebruiken.';

  @override
  String get noActivityTitle => 'Nog geen activiteit';

  @override
  String get txTypeSent => 'Verzonden';

  @override
  String get txTypeReceived => 'Ontvangen';

  @override
  String get txTypeThisWallet => 'Binnen wallet';

  @override
  String get txTypeMerged => 'Samengevoegde coins';

  @override
  String get noActivityMessage =>
      'Wanneer je HTN verstuurt of ontvangt, verschijnt het hier.';

  @override
  String get seeAll => 'Alles bekijken';

  @override
  String get show => 'Tonen';

  @override
  String get myAccounts => 'Mijn accounts';

  @override
  String homeGreeting(String walletName) {
    return 'Hoi, $walletName';
  }

  @override
  String get balance => 'Saldo';

  @override
  String get maxSend => 'Max verzonden';

  @override
  String get compoundUppercased => 'COMPOUND';

  @override
  String get closeUppercased => 'SLUITEN';

  @override
  String get scanMoreAddresses => 'Scan voor meer adressen';

  @override
  String get addressDiscovery => 'Adres opzoeken';

  @override
  String get scanningTitle => 'Scannen';

  @override
  String get scanningDescription => 'Scannen naar nieuwe adressen...';

  @override
  String get scanMore => 'MEER SCANNEN';

  @override
  String get scanFailedMessage => 'Scan mislukt, probeer het later opnieuw';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Huidige';

  @override
  String get scannedIndex => 'Gescand';

  @override
  String get newIndex => 'Nieuw';

  @override
  String get addressFilterDialogTitle => 'Filter adressen';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Bekijk alle adressen';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Bekijk alle adressen met saldo';

  @override
  String get importOption24WordsTitle => 'Importeer 24-woordige seed phrase';

  @override
  String get importOption24WordsDescription =>
      'Compatibel met de Cli Wallet en Ledger';

  @override
  String get importOption12WordsTitle => 'Importeer 12-woordige seed phrase';

  @override
  String get importOption12WordsDescription =>
      'Compatibel met web wallet en KDX';

  @override
  String get importOptionStandardWalletTitle => 'Standaardwallet importeren';

  @override
  String get importOptionStandardWalletDescription =>
      'Wallets van 12 of 24 woorden met standaardafleiding en optionele BIP39-passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Oude wallet importeren';

  @override
  String get importOptionLegacyWalletDescription =>
      'Wallets van 12 woorden met oude afleiding, compatibel met de oude Web Wallet en KDX';

  @override
  String get importOptionKpubTitle => 'Importeer Watch Only Wallet';

  @override
  String get importOptionKpubDescription =>
      'Monitor de balans en transacties van een wallet met behulp van een extended public key';

  @override
  String get importKpub => 'Importeer Watch Only Wallet';

  @override
  String get importKpubHint => 'Voer alsjeblieft je extended public key in.';

  @override
  String get importKpubClipboardError =>
      'Klembordinhoud is geen geldige extended public key';

  @override
  String get importKpubQrCodeError =>
      'QR-code bevat geen geldige extended public key';

  @override
  String get importKpubInvalidMessage =>
      'Controleer alsjeblieft of je extended public key correct is ingevoerd!';

  @override
  String get receiveAddressListEmpty => 'Ontvangstadreslijst is leeg';

  @override
  String get changeAddressListEmpty => 'Wisseladreslijst is leeg';

  @override
  String get hintAddressListEmpty =>
      'Controleer het adresfilter vanuit de rechterbovenhoek';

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
  String get changeAddressModeTitle => 'Gedrag van wisselgeldadres';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Elk adres houdt zijn eigen saldo en het wisselgeld blijft staan';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Elke keer wordt een nieuw adres gebruikt (privé, het saldo spreidt zich)';

  @override
  String get changeAddressModeDialogTitle => 'Gedrag van wisselgeldadres';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Saldi per adres bewaren';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Privé';

  @override
  String get requestPasswordHeader => 'Wachtwoord vragen';

  @override
  String get requestPasswordAtLaunch => 'Bij het starten';

  @override
  String get requestPasswordWhenLocked => 'Bij vergrendeling';

  @override
  String get requestPasswordWhenSigning => 'Bij ondertekenen';

  @override
  String get importWalletAdvancedOptions => 'Geavanceerde opties';

  @override
  String get bip39Passphrase => 'BIP39-passphrase';

  @override
  String get bip39PassphraseWarning =>
      'LET OP: Dit is geen walletwachtwoord; verschillende BIP39-passphrases openen verschillende wallets.';

  @override
  String get bip39PassphraseEnter => 'Voer passphrase in';

  @override
  String get bip39PassphraseConfirm => 'Bevestig passphrase';

  @override
  String get bip39PassphraseMismatch => 'Passphrases komen niet overeen!';

  @override
  String get bip39PassphraseNote => 'Wallet met BIP39-passphrase.';

  @override
  String get feePriorityHint => 'Voer prioriteitstarief in';

  @override
  String get feeBaseUppercase => 'BASISTARIEF';

  @override
  String get feePriorityUppsercase => 'PRIORITEITSTARIEF';

  @override
  String get feeUpdateAddressError => 'Bestemmingsadres niet herkend';

  @override
  String get feeUpdateRebuildError => 'Transactie opnieuw opbouwen mislukt';

  @override
  String get feeUpdateRebuildError2 =>
      'Transactie opnieuw opbouwen met nieuw tarief mislukt';

  @override
  String get feeUpdateError => 'Tarief bijwerken mislukt';

  @override
  String get feeUpdate => 'Tarief bijwerken';

  @override
  String get feeUpdateTitle => 'Tarief wordt bijgewerkt';

  @override
  String get feeSheetRecommendedPriority => 'Aanbevolen prioriteitstarieven';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Het nieuwe prioriteitstarief moet minimaal $amount $symbol zijn';
  }

  @override
  String get txPending => 'IN BEHANDELING';

  @override
  String get txPendingMessage => 'Deze transactie is in behandeling';

  @override
  String get txPendingTitle => 'Transactie in behandeling';

  @override
  String get txPendingContent =>
      'Er staan transacties in behandeling in de mempool.';

  @override
  String get txPendingActionUpdateFee => 'Transactietarief bijwerken';

  @override
  String get txPendingActionRbf => 'Vervangen door tarief (RBF)';

  @override
  String get txInMempool => 'in mempool';

  @override
  String get utxoSelectionTitle => 'UTXO\'s selecteren';

  @override
  String get utxoSelectionHint => 'Selecteer meer UTXO\'s';

  @override
  String get quantumSafeBadge => 'Quantumveilig';

  @override
  String get receiveQuantumNote =>
      'Dit adres heeft de extra beveiligingslaag. Een paar wallets en beurzen kunnen er nog niet naar versturen. Als een betaling niet doorgaat, gebruik dan een standaardadres.';

  @override
  String get receiveUseStandard =>
      'Gebruik in plaats daarvan een standaardadres';

  @override
  String get receiveUseQuantum => 'Gebruik het quantumveilige adres';

  @override
  String get receiveStandardWarning =>
      'Een standaardadres werkt overal, maar heeft niet de extra beveiligingslaag. Coins die je hier ontvangt, blijven op een standaardadres staan tot je ze upgradet.';

  @override
  String get upgradeQuantumTitle => 'Voeg extra beveiliging toe aan je wallet';

  @override
  String get upgradeQuantumCardText =>
      'Geef je coins een extra beveiligingslaag. Eén tik en de app doet de rest.';

  @override
  String get upgradeQuantumButton => 'Upgraden';

  @override
  String get upgradeQuantumContinue => 'Doorgaan';

  @override
  String get upgradeQuantumStop => 'Stop';

  @override
  String get upgradeQuantumExplain =>
      'Quantumveilige adressen voegen een extra beveiligingslaag toe aan je coins. Bij het upgraden gaan je coins van je standaardadressen naar je eigen quantumveilige adres. Het is optioneel en je houdt de hele tijd zelf de controle over je coins.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Elke verplaatste coin kost een kleine netwerkvergoeding (ongeveer 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Dit kan enkele minuten duren. Houd de app open.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count coins ($amount $symbol) op standaardadressen';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count coins op je quantumveilige adres';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Al je coins hebben de extra beveiligingslaag.';

  @override
  String get upgradeQuantumDone =>
      'Klaar. Je coins hebben nu de extra beveiligingslaag.';

  @override
  String get upgradeQuantumMoreOptions => 'Meer opties';

  @override
  String get upgradeQuantumAmountLabel =>
      'Upgrade slechts ongeveer dit bedrag (optioneel)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Deze wallet gebruikt een extra geheim woord (een passphrase), dus de quantumveilige upgrade is hiervoor niet beschikbaar: andere Hoosat-wallets zouden deze coins niet kunnen openen. Je coins zijn veilig en de wallet werkt zoals voorheen. Maak voor de extra beveiliging een nieuwe wallet en stuur je coins daarheen.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Dit is een alleen-lezen wallet, dus hij kan niet worden geüpgraded.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Dit oudere type wallet kan niet worden geüpgraded. Maak voor de extra beveiliging een nieuwe wallet en stuur je coins daarheen.';

  @override
  String get upgradeQuantumSetupFailed =>
      'De adressen voor je extra beveiliging konden niet worden klaargemaakt. Er zijn geen coins verplaatst. Controleer je verbinding en probeer het over een minuut opnieuw.';

  @override
  String get standardFirstTitle => 'Standaardadressen eerst tonen';

  @override
  String get standardFirstOn =>
      'Aan. Ontvangschermen openen met een standaardadres. Quantumveilige adressen blijven beschikbaar en je kunt op elk moment wisselen.';

  @override
  String get standardFirstOff =>
      'Uit. Ontvangschermen openen met het quantumveilige adres, met een schakelaar naar een standaardadres.';

  @override
  String get upgradeQuantumNoDestination =>
      'We konden niet vinden waarheen je coins moeten worden verplaatst. Er zijn geen coins verplaatst. Sluit dit venster en probeer het over een minuut opnieuw.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Nog $left van $total coins te verplaatsen';
  }

  @override
  String get walletSetupQuantum => 'Quantumveilige adressen instellen…';

  @override
  String get newStandardWalletAdvanced =>
      'Geavanceerd: maak een standaardwallet';

  @override
  String get newStandardWalletNote =>
      'Een standaardwallet heeft niet de extra beveiligingslaag. Je kunt hem op elk moment upgraden.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Elk van je accounts verhuist naar een quantumveilig account met dezelfde naam.';

  @override
  String get upgradeQuantumChooseCoins => 'Kies welke coins je wilt upgraden';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count coins gekozen';
  }

  @override
  String get scopeMainStandard => 'Hoofd (Standaard)';

  @override
  String get scopeMainQuantum => 'Hoofd (quantumveilig)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standaard)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (quantumveilig)';
  }

  @override
  String get accountsTabQuantum => 'Quantumveilig';

  @override
  String get accountsTabStandard => 'Standaard';

  @override
  String get accountsQuantumIntro =>
      'Deze accounts hebben de extra beveiligingslaag (quantumveilige adressen).';

  @override
  String get accountsStandardIntro =>
      'Deze accounts gebruiken standaardadressen. Je kunt ze upgraden voor een extra beveiligingslaag.';

  @override
  String get accountsUpgradeStandard => 'Upgraden naar quantumveilig';

  @override
  String get accountsQuantumNotReady =>
      'Deze wallet heeft nog geen quantumveilige adressen.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Je quantumveilige adressen zijn klaar. Er was niets om te verplaatsen.';
}
