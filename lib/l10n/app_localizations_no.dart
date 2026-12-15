// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get account => 'Konto';

  @override
  String get accounts => 'Kontoer';

  @override
  String get ackBackedUp =>
      'Er du sikker på at du har sikkerhetskopiert den hemmelige frasen din?';

  @override
  String get add => 'Legg til';

  @override
  String get addAccount => 'Legg til konto';

  @override
  String get addContact => 'Legg til kontakt';

  @override
  String get addNode => 'Legg til node';

  @override
  String get addNodeFailed => 'Klarte ikke å legge til node';

  @override
  String addNodeFailedMessage(String error) {
    return 'Feilet: $error';
  }

  @override
  String get addNodeSuccess => 'Node lagt til';

  @override
  String get addingNodeMessage => 'Vent mens noden kontaktes';

  @override
  String get addingNodeTitle => 'Legger til node';

  @override
  String get address => 'Adresse';

  @override
  String get addressCopied => 'Adresse kopiert';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Angi adresse';

  @override
  String get addressMising => 'Angi en adresse';

  @override
  String get addressShare => 'Del adresse';

  @override
  String get hoosatUriCopied => 'Hoosat URI Copied';

  @override
  String get hoosatUriCopyFailed => 'Failed to copy Hoosat URI';

  @override
  String get advancedHeader => 'Avansert';

  @override
  String get amount => 'Beløp';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Beløp $amount $coin';
  }

  @override
  String get amountMissing => 'Tast inn beløp';

  @override
  String get amountZero => 'Beløp kan ikke være null';

  @override
  String get areYouSure => 'Er du sikker?';

  @override
  String get authBiometricMessage => 'Autentiser for å legge til lommebok';

  @override
  String get authMethod => 'Autentiseringsmetode';

  @override
  String get authPinMessage => 'Angi PIN for å legge til lommebok';

  @override
  String get autoLockHeader => 'Lås automatisk';

  @override
  String get available => 'Tilgjengelig';

  @override
  String get back => 'Tilbake';

  @override
  String get backupConfirmButton => 'Jeg har tatt sikkerhetskopi';

  @override
  String get backupSecretPhrase => 'Sikkerhetskopier hemmelig frase';

  @override
  String get missingSecretPhrase => 'Hemmelig frase mangler';

  @override
  String get biometricsMethod => 'Biometri';

  @override
  String get blockExplorer => 'Blokkutforsker';

  @override
  String get cancel => 'Avbryt';

  @override
  String get change => 'Veksel';

  @override
  String get changeAddress => 'Vekseladresse';

  @override
  String get changeAddressCopied => 'Vekseladresse kopiert';

  @override
  String get changeIndex => 'Vekselindeks';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Veksel $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Sjekk rettigheter for kamera';

  @override
  String get clipboardEmpty => 'Utklippstavlen er tom';

  @override
  String get close => 'Lukk';

  @override
  String get confirm => 'Bekreft';

  @override
  String get confirmPasswordHint => 'Bekreft passordet';

  @override
  String confirmations(String confirmations) {
    return '$confirmations bekreftelser';
  }

  @override
  String get confirmed => 'bekreftet';

  @override
  String get confirmedMaturing => 'bekreftet · modnes';

  @override
  String get confirming => 'bekrefter';

  @override
  String contactAdded(String contactName) {
    return '$contactName er lagt til i kontakter';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresse kopiert';
  }

  @override
  String get contactExists => 'Kontakt eksisterer allerede';

  @override
  String get contactHeader => 'Kontakt';

  @override
  String get contactInvalid => 'Ugyldig navn på kontakt';

  @override
  String get contactNameHint => 'Angi navn @';

  @override
  String get contactNameMissing => 'Velg et navn på denne kontakten';

  @override
  String contactRemoved(String contactName) {
    return '$contactName har blitt fjernet fra kontakter!';
  }

  @override
  String get contactsHeader => 'Kontakter';

  @override
  String get contactsImportErr => 'Kunne ikke importere kontakter';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts kontakter importert';
  }

  @override
  String get copied => 'Kopiert';

  @override
  String get copy => 'Kopier';

  @override
  String get copyAddress => 'Kopier adresse';

  @override
  String get copyErrorButton => 'Kopiering feilet';

  @override
  String get createAPasswordHeader => 'Lag et passord.';

  @override
  String get createPasswordFirstParagraph =>
      'Du kan opprette et passord for ekstra sikkerhet på din lommebok.';

  @override
  String get createPasswordHint => 'Lag et passord';

  @override
  String get createPasswordSecondParagraph =>
      'Passord er valgfritt, og din lommebok vil uansett være beskyttet med din PIN-kode eller biometri.';

  @override
  String get createPasswordSheetHeader => 'Opprett';

  @override
  String get currency => 'Valuta';

  @override
  String get currencyPoweredBy => 'Leveres av CoinGecko';

  @override
  String get defaultAccountName => 'Adresse 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Motta $addressIndex';
  }

  @override
  String get defaultWalletName => 'Min lommebok';

  @override
  String get disablePasswordSheetHeader => 'Deaktiver';

  @override
  String get disablePasswordSuccess => 'Passordet har blitt deaktivert';

  @override
  String get disableWalletPassword => 'Deaktiver passord på lommebok';

  @override
  String get doContinue => 'Fortsett';

  @override
  String get donate => 'Doner';

  @override
  String get donateTo => 'Donate To';

  @override
  String get dontShowAgain => 'Ikke vis på nytt';

  @override
  String get emptyCardIntroUtxos =>
      'Dette er UTXO-fanen. Alle UTXOene i din lommebok vil vises her';

  @override
  String get emptyResult => 'Tøm resultat';

  @override
  String get emptyWalletName => 'Navn på lommebok kan ikke være tom';

  @override
  String get encryptionFailedError => 'Klarte ikke å sette passord på lommebok';

  @override
  String get enterAddress => 'Angi adresse';

  @override
  String get enterAmount => 'Tast inn beløp';

  @override
  String get enterFiatValue => 'Enter Fiat Value';

  @override
  String get enterNote => 'Angi notis';

  @override
  String get enterPasswordHint => 'Tast inn ditt passord';

  @override
  String get errorMessageCopied => 'Feilmelding ble kopiert til utklippstavlen';

  @override
  String get exampleCardIntro =>
      'Dette er transaksjonsfanen. Når du sender eller mottar en transaksjon vil den vises her.';

  @override
  String get export => 'Eksporter';

  @override
  String get fee => 'Avgift';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Avgift $amount $coin';
  }

  @override
  String get feeTitle => 'AVGIFT';

  @override
  String get fetchingTransactions => 'Henter transaksjoner';

  @override
  String get fingerprintSeedBackup =>
      'Autentiser for å sikkerhetskopiere hemmelig frase.';

  @override
  String get goBackButton => 'Gå tilbake';

  @override
  String get gotItButton => 'Forstått!';

  @override
  String get import => 'Importer';

  @override
  String get importSecretPhrase => 'Importer hemmelig frase';

  @override
  String get importSecretPhraseHint =>
      'Vennligst angi din hemmelige 24-ords frase nedenfor.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Importer lommebok';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Øyeblikkelig';

  @override
  String get insufficientBalance => 'Saldo er utilstrekkelig';

  @override
  String get insufficientBalanceDetails =>
      'Du har ikke nok HTN for denne transaksjonen';

  @override
  String get invalidAddress => 'Den angitte adressen er ugyldig';

  @override
  String get invalidAmount => 'Ugyldig beløp';

  @override
  String get invalidChecksumMessage =>
      'Sjekk at den hemmelige frasen er riktig angitt!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Ugyldig destinasjonsadresse';

  @override
  String get invalidPassword => 'Ugyldig passord';

  @override
  String get hoosatDevFund => 'Hoosat utviklerfond';

  @override
  String get hoosatMobile => 'Hoosat Mobile Wallet';

  @override
  String get language => 'Språk';

  @override
  String get loadingTransactions => 'Laster transaksjoner...';

  @override
  String get lockAppSetting => 'Verifiser ved oppstart';

  @override
  String get locked => 'Låst';

  @override
  String get loggingOutMessage => 'Logger ut...';

  @override
  String get logout => 'Logg ut';

  @override
  String get logoutDialogContent =>
      'Er du sikker på at du vil logge ut fra denne lommeboken?';

  @override
  String get logoutOrSwitchWallet => 'Logg ut / bytt lommebok';

  @override
  String get manage => 'Administrer';

  @override
  String get manualEntry => 'Manuell inntasting';

  @override
  String get networkHeader => 'Nettverk';

  @override
  String get newAddress => 'Ny adresse';

  @override
  String get newWallet => 'Ny lommebok';

  @override
  String get nextButton => 'Neste';

  @override
  String get no => 'Nei';

  @override
  String get noContactsExport => 'Det er ingen kontakter å eksportere';

  @override
  String get noContactsImport => 'Ingen nye kontakter å importere';

  @override
  String get noQrCodeFound => 'Ingen QR-kode funnet';

  @override
  String get noSkipButton => 'Nei, hopp over';

  @override
  String get noUppercase => 'NEI';

  @override
  String get nodeAddress => 'Hoosat node';

  @override
  String get nodeDeleteMessage => 'Er du sikker på at du vil slette?';

  @override
  String get nodeDeleteTitle => 'Slett Hoosat nodekonfigurasjon?';

  @override
  String get nodeNameEmpty => 'Nodenavn kan ikke være tom';

  @override
  String get nodeNameHint => 'Angi nodenavn';

  @override
  String get nodeUrlHint => 'Angi URL til noden';

  @override
  String get nodeUrlInvalid => 'Ugyldig URL til node';

  @override
  String get nodesSheetTitle => 'Hoosat noder';

  @override
  String get off => 'Av';

  @override
  String get on => 'På';

  @override
  String get paperWallet => 'Papirlommebok';

  @override
  String get passwordBlank => 'Passordet kan ikke være tomt';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Du kommer ikke til å trenge et passord for å åpne denne lommeboken.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Dette passordet vil være påkrevd for å åpne lommeboken.';

  @override
  String get passwordsDontMatch => 'Passordene stemmer ikke overens';

  @override
  String get pasteMnemonicError =>
      'Utklippstavlen inneholder ikke en gyldig hemmelig frase';

  @override
  String get pending => 'venter';

  @override
  String get pinConfirmError => 'PIN-kodene stemmer ikke overens';

  @override
  String get pinConfirmTitle => 'Bekreft din PIN-kode';

  @override
  String get pinCreateTitle => 'Opprett en 6-sifret PIN-kode';

  @override
  String get pinEnterTitle => 'Tast inn PIN-kode';

  @override
  String get pinInvalid => 'Den inntastede PIN-koden er ugyldig';

  @override
  String get pinMethod => 'PIN-kode';

  @override
  String get pinSeedBackup =>
      'Angi PIN-kode for a sikkerhetskopiere hemmelig frase';

  @override
  String get preferences => 'Preferanser';

  @override
  String get privacyPolicy => 'Personvernerklæring';

  @override
  String get qrInvalidAddress => 'QR-koden inneholder ikke en gyldig adresse';

  @override
  String get qrInvalidSeed =>
      'QR-koden inneholder ikke en gyldig seed eller privatnøkkel';

  @override
  String get qrMnemonicError =>
      'QR-kode inneholder ikke en gyldig hemmelig frase';

  @override
  String get receive => 'Motta';

  @override
  String get receiveAddress => 'Mottaksadresse';

  @override
  String get receiveAddressCopied => 'Mottaksadresse kopiert';

  @override
  String get receiveIndex => 'Mottaksindeks';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Mottak $addressIndex';
  }

  @override
  String get received => 'Mottatt';

  @override
  String get removeContact => 'Fjern kontakt';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Er du sikker på at du vil slette $contactName?';
  }

  @override
  String get removeWalletAction => 'Fjern lommebok';

  @override
  String get removeWalletBiometricsMessage =>
      'Autentiser for å fjerne lommebok';

  @override
  String get removeWalletDetail =>
      'Fjerning av lommeboken vil fjerne den hemmelige frasen og alle relaterte data fra denne enheten. Hvis den hemmelige frasen ikke er sikkerhetskopiert, så vil du aldri få tilgang til midlene på den igjen.';

  @override
  String get removeWalletPinMessage => 'Angi PIN-kode for å fjerne lommebok';

  @override
  String get removeWalletReassurance =>
      'Så lenge du har sikkerhetskopi av den hemmelige frasen så har du ingenting å bekymre deg over.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Krev et passord for å åpne denne lommeboken?';

  @override
  String get restartSetupButton => 'Start oppsett på nytt';

  @override
  String get scanQrCode => 'Skan QR-kode';

  @override
  String get scanQrCodeError => 'Klarte ikke å lese QR-kode';

  @override
  String get scanFromImage => 'Skann fra bilde';

  @override
  String get toggleFlash => 'Slå lommelykten av/på';

  @override
  String get riskDisclosureHeader => 'Før du begynner';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet er en ikke-forvarende (non-custodial) lommebok. Din hemmelige frase og dine private nøkler opprettes og lagres bare på denne enheten – vi ser dem aldri, lagrer dem ikke på noen server og kan ikke gjenopprette dem for deg.';

  @override
  String get riskDisclosureWarning =>
      'Hvis du mister den hemmelige frasen din, finnes det ingen tilbakestilling av passord og ingen supportteam som kan få tilbake pengene dine. Du er alene ansvarlig for å holde den trygg.';

  @override
  String get riskDisclosureAccept => 'Jeg forstår, fortsett';

  @override
  String get secretInfo =>
      'På neste skjerm vil du se din hemmelige frase. Den er et passord som gir tilgang til midlene dine. Det er avgjørende at du sikkerhetskopierer denne og aldri deler den med noen.';

  @override
  String get secretInfoHeader => 'Sikkerhet først!';

  @override
  String get secretPhrase => 'Hemmelig frase';

  @override
  String get verifyBackupTitle => 'Bekreft sikkerhetskopien';

  @override
  String get verifyBackupInstruction =>
      'Velg riktig ord for hver posisjon for å bekrefte at du har lagret den hemmelige frasen.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Hva er ord nr. $index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Det stemmer ikke helt. Sjekk sikkerhetskopien og prøv igjen.';

  @override
  String get secretPhrase12Words => '12 ord';

  @override
  String get secretPhrase24Words => '24 ord';

  @override
  String get secretWarning =>
      'Om du mister denne enheten eller avinstallerer applikasjonen, trenger du din hemmelige frase for å få tilgang til midlene dine!';

  @override
  String get securityHeader => 'Sikkerhet';

  @override
  String get securitySettingsBiometrics =>
      'Autentiser deg for å få tilgang til sikkerhetsinnstillinger';

  @override
  String get securitySettingsPin =>
      'Skriv inn PIN-kode for å få tilgang til sikkerhetsinnstillinger';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Signer melding';

  @override
  String get signMessageCopySignature => 'Kopier signatur';

  @override
  String get signMessageDescription =>
      'Signer en melding med en av adressene i lommeboken din';

  @override
  String get signMessageHint => 'Skriv inn en melding som skal signeres';

  @override
  String get signMessageSignatureCopied => 'Signaturen er kopiert';

  @override
  String get signMessageSigned => 'Meldingen er signert';

  @override
  String get signMessageTooLong => 'Meldingen er for lang';

  @override
  String get seedInvalid => 'Seed er ugyldig';

  @override
  String get nodeUnreachable =>
      'Får ikke kontakt med noden din. Saldoer kan være utdaterte.';

  @override
  String get nodeUnreachableRetry => 'Prøv igjen';

  @override
  String get send => 'Send';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'En feil oppstod. Prøv på nytt';

  @override
  String get sendNote => 'NOTIS';

  @override
  String get sendToAddressTitle => 'Til';

  @override
  String get sendTxProgressDescription => 'Vent mens transaksjonen sendes';

  @override
  String get sendTxProgressTitle => 'Sender transaksjon';

  @override
  String get sending => 'Sender';

  @override
  String get sent => 'Sendt';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Sett passord';

  @override
  String get setPasswordSuccess => 'Lommebokens passord er satt';

  @override
  String get setWalletPassword => 'Sett lommebokens passord';

  @override
  String get settingsHeader => 'Innstillinger';

  @override
  String get settingsTransfer => 'Last fra papirlommebok';

  @override
  String get setupFailedMessage => 'Noe gikk galt';

  @override
  String get shareHoosatMobile => 'Del Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Sjekk ut Hoosat Mobile Wallet';

  @override
  String get shareHoosatMobileText =>
      'Sjekk ut Hoosat Mobile - Den mobile lommeboken for Hoosat.\nNettsted - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Noe gikk galt';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get tapToHide => 'Trykk for å skjule';

  @override
  String get tapToReveal => 'Trykk for å vise';

  @override
  String get themeDark => 'Mørkt tema';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Lyst tema';

  @override
  String get toggleTheme => 'Bytt tema';

  @override
  String get thisWallet => '#Denne lommeboken';

  @override
  String get to => 'Til';

  @override
  String get toAddress => 'Til adresse';

  @override
  String get tooManyFailedAttempts => 'For mange mislykkede opplåsingsforsøk';

  @override
  String get totalValue => 'Totalverdi';

  @override
  String get transactionId => 'Transaksjons-ID';

  @override
  String get transactionsUppercase => 'TRANSAKSJONER';

  @override
  String get transfer => 'Overføre';

  @override
  String get transferClose => 'Trykk hvor som helst for å lukke vinduet.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN ble overført til din Hoosat Mobile lommebok.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'En lommebok med balanse $amount HTN ble oppdaget.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Trykk bekreft for å overføre midlene.\n';

  @override
  String get transferConfirmInfoThird =>
      'Det kan ta flere sekunder å gjennomføre overførselen.';

  @override
  String get transferError =>
      'Det oppsto en feil under overføringen. Prøv igjen senere.';

  @override
  String get transferHeader => 'Overfør midler';

  @override
  String transferIntro(String button) {
    return 'Denne prosessen vil overføre midler fra en papirlommebok til din Hoosat Mobile lommebok.\n\nTrykk på \"$button\"-knappen for å starte.';
  }

  @override
  String get transferLoading => 'Overfører';

  @override
  String get transferManualHint => 'Tast inn seed nedenfor.';

  @override
  String get transferNoFunds => 'Det er ingen HTN på denne seeden';

  @override
  String get transferQrScanError =>
      'Denne QR-koden inneholder ikke et gyldig seed.';

  @override
  String get transferQrScanHint => 'Skan HTN \nSeed eller privat nøkkel';

  @override
  String get unconfirmed => 'ubekreftet';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'ukjent';

  @override
  String get unlock => 'Lås opp';

  @override
  String get unlockBiometrics => 'Autentiser for å låse opp lommebok';

  @override
  String get unlockPin => 'Angi PIN-kode for å låse opp lommebok';

  @override
  String get utxosUppercase => 'UTXOer';

  @override
  String get viewAddress => 'Vis adresse';

  @override
  String get viewTransaction => 'Vis transaksjoner';

  @override
  String get walletAddresses => 'Adresser i lommebok';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Navn på lommebok';

  @override
  String get walletNameDescription => 'Angi et navn for din lommebok';

  @override
  String get walletNameHint => 'Navn på lommebok';

  @override
  String get walletSetupAddressDiscovery => 'Oppdager adresser';

  @override
  String get walletSetupMessage => 'Setter opp lommebok';

  @override
  String get walletsTitle => 'Lommebøker';

  @override
  String get warning => 'Advarsel';

  @override
  String welcomeMessage(String version) {
    return 'Velkommen!\n\nDette er versjon $version av Hoosat Mobile - Den mobile lommeboken for Hoosat';
  }

  @override
  String get welcomeText =>
      'Velkommen til Hoosat Mobile. Opprett en ny lommebok eller importer en eksisterende for å begynne.';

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
    return 'Etter $_temp0';
  }

  @override
  String get yes => 'Ja';

  @override
  String get yesButton => 'Ja';

  @override
  String get yesUppercase => 'JA';

  @override
  String get nodeNotSyncedException => 'Noden er ikke synkronisert';

  @override
  String get nodeNoUTXOIndexException =>
      'Noden har ikke UTXO-indeksering aktivert';

  @override
  String get nodeSecureConnection => 'Sikker tilkobling';

  @override
  String get hoosatUriInvalid => 'Invalid Hoosat URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Du har mange små ubrukte utganger (UTXO). Konsolidering vil slå dem sammen til færre, større UTXO-er slik at fremtidige sendinger går raskere og kanskje med lavere gebyrer. Dette oppretter én eller flere transaksjoner og påløper nettverksgebyrer.';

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
  String get fundsStillConfirmingTitle => 'Midlene bekreftes fortsatt';

  @override
  String get fundsStillConfirmingBody =>
      'Noen av midlene på denne kontoen ble mottatt for nylig til at de kan sendes ennå – nettverket krever først en kort modningstid, vanligvis noen minutter. Du kan vente og prøve igjen, eller sende fra en annen konto med modne midler.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Bytt konto';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get moveToMain => 'Samle på Hoved';

  @override
  String get moveToMainDescription =>
      'Flytt saldoen fra alle andre adresser til hovedadressen din';

  @override
  String get moveToMainConfirmation => 'Flytte alt til Hoved?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Dette flytter $amount $symbol fra $count andre adresse(r) til hovedadressen din. Det opprettes en eller flere transaksjoner, og det påløper nettverksavgifter.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Saldoen på alle adresser ligger allerede på Hoved';

  @override
  String get movingToMain => 'Samler på Hoved';

  @override
  String get moveToMainSuccess => 'Flyttingen til Hoved var vellykket';

  @override
  String get moveToMainFailure => 'Kunne ikke flytte til Hoved';

  @override
  String get moveToMainUppercased => 'FLYTT';

  @override
  String get manageAccounts => 'Kontoer';

  @override
  String get manageAccountsDescription =>
      'Legg til og administrer navngitte adresser';

  @override
  String get mainAccountLabel => 'Hoved';

  @override
  String get archiveAction => 'Arkiver';

  @override
  String get restoreAction => 'Gjenopprett';

  @override
  String get archivedAccountsHeader => 'Arkivert';

  @override
  String get noAdditionalAccountsYet => 'Ingen flere kontoer ennå';

  @override
  String get renameAccount => 'Gi kontoen nytt navn';

  @override
  String get accountLabelHint => 'Kontonavn';

  @override
  String get saveUppercased => 'LAGRE';

  @override
  String get addUppercased => 'LEGG TIL';

  @override
  String get sendFromLabel => 'Fra';

  @override
  String get sendFromAny => 'Hvilken som helst';

  @override
  String get home => 'Hjem';

  @override
  String get activity => 'Aktivitet';

  @override
  String get totalBalance => 'Total saldo';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Kan brukes nå $spendable · Fortsatt på vei $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Mynter som fortsatt er på vei, er dine og kan snart brukes.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Myntene som fortsatt er på vei, kan brukes om $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Kan brukes nå $amount. Resten kan brukes om $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Kan brukes nå $amount. Resten er fortsatt på vei.';
  }

  @override
  String get txTagWaiting => 'venter på å bli akseptert';

  @override
  String get txTagStatusUnknown => 'ukjent status';

  @override
  String get txTagNotAccepted => 'ikke akseptert';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'bekrefter $n / $total';
  }

  @override
  String get submittedTo => 'Sendt til';

  @override
  String get testConnection => 'Test tilkobling';

  @override
  String get accountsOtherWalletHeader =>
      'Lagret fra en annen lommebok (bare visning)';

  @override
  String get accountsOtherWalletNote =>
      'Denne lommeboken kan ikke bruke dem, så de teller ikke med i totalen. Åpne lommeboken de tilhører for å bruke dem.';

  @override
  String get noActivityTitle => 'Ingen aktivitet ennå';

  @override
  String get txTypeSent => 'Sendt';

  @override
  String get txTypeReceived => 'Mottatt';

  @override
  String get txTypeThisWallet => 'Innen lommeboken';

  @override
  String get txTypeMerged => 'Sammenslåtte mynter';

  @override
  String get noActivityMessage =>
      'Når du sender eller mottar HTN, vises det her.';

  @override
  String get seeAll => 'Se alle';

  @override
  String get show => 'Vis';

  @override
  String get myAccounts => 'Mine kontoer';

  @override
  String homeGreeting(String walletName) {
    return 'Hei, $walletName';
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
  String get importOptionStandardWalletTitle => 'Importer standard lommebok';

  @override
  String get importOptionStandardWalletDescription =>
      'Lommebøker med 12 eller 24 ord og standard utledning, med valgfri BIP39-passfrase';

  @override
  String get importOptionLegacyWalletTitle => 'Importer eldre lommebok';

  @override
  String get importOptionLegacyWalletDescription =>
      'Lommebøker med 12 ord og eldre utledning, kompatible med gamle Web Wallet og KDX';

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
  String get changeAddressModeTitle => 'Oppførsel for vekseladresse';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Hver adresse beholder sin egen saldo, og vekselen blir liggende';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'En ny adresse brukes hver gang (privat, saldoen spres)';

  @override
  String get changeAddressModeDialogTitle => 'Oppførsel for vekseladresse';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Behold saldoer på hver adresse';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Privat';

  @override
  String get requestPasswordHeader => 'Be om passord';

  @override
  String get requestPasswordAtLaunch => 'Ved oppstart';

  @override
  String get requestPasswordWhenLocked => 'Når låst';

  @override
  String get requestPasswordWhenSigning => 'Ved signering';

  @override
  String get importWalletAdvancedOptions => 'Avanserte alternativer';

  @override
  String get bip39Passphrase => 'BIP39-passfrase';

  @override
  String get bip39PassphraseWarning =>
      'MERK: Dette er ikke et lommebokpassord; ulike BIP39-passfraser åpner ulike lommebøker.';

  @override
  String get bip39PassphraseEnter => 'Skriv inn passfrase';

  @override
  String get bip39PassphraseConfirm => 'Bekreft passfrase';

  @override
  String get bip39PassphraseMismatch => 'Passfrasene stemmer ikke overens!';

  @override
  String get bip39PassphraseNote => 'Lommebok med BIP39-passfrase.';

  @override
  String get feePriorityHint => 'Skriv inn prioritetsavgift';

  @override
  String get feeBaseUppercase => 'GRUNNAVGIFT';

  @override
  String get feePriorityUppsercase => 'PRIORITETSAVGIFT';

  @override
  String get feeUpdateAddressError => 'Kunne ikke gjenkjenne mottakeradressen';

  @override
  String get feeUpdateRebuildError => 'Kunne ikke bygge transaksjonen på nytt';

  @override
  String get feeUpdateRebuildError2 =>
      'Kunne ikke bygge transaksjonen på nytt med ny avgift';

  @override
  String get feeUpdateError => 'Kunne ikke oppdatere avgiften';

  @override
  String get feeUpdate => 'Oppdater avgift';

  @override
  String get feeUpdateTitle => 'Oppdaterer avgift';

  @override
  String get feeSheetRecommendedPriority => 'Anbefalte prioritetsavgifter';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Den nye prioritetsavgiften må være minst $amount $symbol';
  }

  @override
  String get txPending => 'VENTER';

  @override
  String get txPendingMessage => 'Denne transaksjonen venter';

  @override
  String get txPendingTitle => 'Ventende transaksjon';

  @override
  String get txPendingContent => 'Det finnes ventende transaksjoner i mempool.';

  @override
  String get txPendingActionUpdateFee => 'Oppdater transaksjonsavgift';

  @override
  String get txPendingActionRbf => 'Erstatt med avgift (RBF)';

  @override
  String get txInMempool => 'i mempool';

  @override
  String get utxoSelectionTitle => 'Velg UTXO-er';

  @override
  String get utxoSelectionHint => 'Velg flere UTXO-er';

  @override
  String get quantumSafeBadge => 'Kvantesikker';

  @override
  String get receiveQuantumNote =>
      'Denne adressen har det ekstra sikkerhetslaget. Noen få lommebøker og børser kan ikke sende til den ennå. Hvis en betaling ikke går gjennom, bruk en standardadresse i stedet.';

  @override
  String get receiveUseStandard => 'Bruk en standardadresse i stedet';

  @override
  String get receiveUseQuantum => 'Bruk den kvantesikre adressen';

  @override
  String get receiveStandardWarning =>
      'En standardadresse fungerer overalt, men har ikke det ekstra sikkerhetslaget. Mynter du mottar her, blir på en standardadresse til du oppgraderer dem.';

  @override
  String get upgradeQuantumTitle =>
      'Legg til ekstra sikkerhet i lommeboken din';

  @override
  String get upgradeQuantumCardText =>
      'Gi myntene dine et ekstra sikkerhetslag. Ett trykk, så gjør appen resten.';

  @override
  String get upgradeQuantumButton => 'Oppgrader';

  @override
  String get upgradeQuantumContinue => 'Fortsett';

  @override
  String get upgradeQuantumStop => 'Stopp';

  @override
  String get upgradeQuantumExplain =>
      'Kvantesikre adresser legger til et ekstra sikkerhetslag for myntene dine. Oppgraderingen flytter myntene dine fra standardadressene til din egen kvantesikre adresse. Det er valgfritt, og du har hele tiden kontroll over myntene dine.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Hver flyttede mynt koster et lite nettverksgebyr (ca. 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Dette kan ta flere minutter. Hold appen åpen.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count mynter ($amount $symbol) på standardadresser';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count mynter på din kvantesikre adresse';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Alle myntene dine har det ekstra sikkerhetslaget.';

  @override
  String get upgradeQuantumDone =>
      'Ferdig. Myntene dine har nå det ekstra sikkerhetslaget.';

  @override
  String get upgradeQuantumMoreOptions => 'Flere alternativer';

  @override
  String get upgradeQuantumAmountLabel =>
      'Oppgrader bare omtrent dette beløpet (valgfritt)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Denne lommeboken bruker et ekstra hemmelig ord (en passfrase), så den kvantesikre oppgraderingen er ikke tilgjengelig for den: andre Hoosat-lommebøker ville ikke kunne åpne disse myntene. Myntene dine er trygge, og lommeboken fungerer som før. For å legge til den ekstra sikkerheten, opprett en ny lommebok og send myntene dine dit.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Dette er en lommebok kun for visning, så den kan ikke oppgraderes.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Denne eldre typen lommebok kan ikke oppgraderes. For å legge til den ekstra sikkerheten, opprett en ny lommebok og send myntene dine dit.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Kunne ikke gjøre adressene for ekstra sikkerhet klare. Ingen mynter er flyttet. Sjekk tilkoblingen din og prøv igjen om et minutt.';

  @override
  String get standardFirstTitle => 'Vis standardadresser først';

  @override
  String get standardFirstOn =>
      'På. Mottaksskjermer åpnes med en standardadresse. Kvantesikre adresser er fortsatt tilgjengelige, og du kan bytte når som helst.';

  @override
  String get standardFirstOff =>
      'Av. Mottaksskjermer åpnes med den kvantesikre adressen, med en bryter til en standardadresse.';

  @override
  String get upgradeQuantumNoDestination =>
      'Kunne ikke finne ut hvor myntene dine skal flyttes. Ingen mynter er flyttet. Lukk dette vinduet og prøv igjen om et minutt.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return '$left av $total mynter gjenstår å flytte';
  }

  @override
  String get walletSetupQuantum => 'Setter opp kvantesikre adresser…';

  @override
  String get newStandardWalletAdvanced =>
      'Avansert: opprett en standardlommebok';

  @override
  String get newStandardWalletNote =>
      'En standard lommebok har ikke det ekstra sikkerhetslaget. Du kan oppgradere den når som helst.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Hver av kontoene dine flyttes til en kvantesikker konto med samme navn.';

  @override
  String get upgradeQuantumChooseCoins =>
      'Velg hvilke mynter som skal oppgraderes';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count mynter valgt';
  }

  @override
  String get scopeMainStandard => 'Hoved (Standard)';

  @override
  String get scopeMainQuantum => 'Hoved (kvantesikker)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standard)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (kvantesikker)';
  }

  @override
  String get accountsTabQuantum => 'Kvantesikker';

  @override
  String get accountsTabStandard => 'Standard';

  @override
  String get accountsQuantumIntro =>
      'Disse kontoene har det ekstra sikkerhetslaget (kvantesikre adresser).';

  @override
  String get accountsStandardIntro =>
      'Disse kontoene bruker standardadresser. Du kan oppgradere dem for å få et ekstra sikkerhetslag.';

  @override
  String get accountsUpgradeStandard => 'Oppgrader til kvantesikker';

  @override
  String get accountsQuantumNotReady =>
      'Denne lommeboken har ikke sine kvantesikre adresser ennå.';

  @override
  String get upgradeQuantumReadyNothing =>
      'De kvantesikre adressene dine er klare. Det var ingenting å flytte.';
}
