// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get account => 'Cont';

  @override
  String get accounts => 'Conturi';

  @override
  String get ackBackedUp =>
      'Ești sigur/ă că ai salvat formula secretă ori seed-ul portofelului?';

  @override
  String get add => 'Adaugă';

  @override
  String get addAccount => 'Adaugă cont';

  @override
  String get addContact => 'Adaugă contact';

  @override
  String get addNode => 'Adaugă notă';

  @override
  String get addNodeFailed => 'Adăugare eșuată a nodului Hoosat';

  @override
  String addNodeFailedMessage(String error) {
    return 'Eroare: $error';
  }

  @override
  String get addNodeSuccess => 'Nodul a fost adăugat cu succes';

  @override
  String get addingNodeMessage =>
      'Vă rugăm să așteptați cât se contactează nodul';

  @override
  String get addingNodeTitle => 'Se adaugă nodul';

  @override
  String get address => 'Adresă';

  @override
  String get addressCopied => 'Adresă copiată';

  @override
  String get addressCopiedFailed => 'Adresa nu a putut fi copiată';

  @override
  String get addressHint => 'Introdu adresa';

  @override
  String get addressMising => 'Introduceți o Adresă';

  @override
  String get addressShare => 'Distribuie Adresa';

  @override
  String get hoosatUriCopied => 'Hoosat URI a fost copiat';

  @override
  String get hoosatUriCopyFailed => 'Hoosat URI nu a putut fi copiat';

  @override
  String get advancedHeader => 'Avansat';

  @override
  String get amount => 'Cantitate';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Cantitate $amount $coin';
  }

  @override
  String get amountMissing => 'Introduceți o sumă';

  @override
  String get amountZero => 'Cantitatea nu poate fi zero';

  @override
  String get areYouSure => 'Sunteți sigur?';

  @override
  String get authBiometricMessage =>
      'Autentificați-vă pentru a adăuga portofelul';

  @override
  String get authMethod => 'Metoda de Autentificare';

  @override
  String get authPinMessage =>
      'Introduceți codul PIN pentru a adăuga portofelul';

  @override
  String get autoLockHeader => 'Blocare automată';

  @override
  String get available => 'Disponibil';

  @override
  String get back => 'Înapoi';

  @override
  String get backupConfirmButton => 'Am salvat-o într-un loc sigur';

  @override
  String get backupSecretPhrase => 'Backup formulă secretă';

  @override
  String get missingSecretPhrase => 'Formula secretă lipsește';

  @override
  String get biometricsMethod => 'Biometria';

  @override
  String get blockExplorer => 'Explorator de blocuri';

  @override
  String get cancel => 'Anulare';

  @override
  String get change => 'Schimbare';

  @override
  String get changeAddress => 'Modifică adresa';

  @override
  String get changeAddressCopied => 'Modificarea adresei a fost copiată';

  @override
  String get changeIndex => 'Modifică indexul';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Modifică $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Vă rugăm să verificați permisiunile camerei foto';

  @override
  String get clipboardEmpty => 'Clipboard-ul este gol';

  @override
  String get close => 'Închide';

  @override
  String get confirm => 'Confirmare';

  @override
  String get confirmPasswordHint => 'Confirmă parola';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmări';
  }

  @override
  String get confirmed => 'confirmat';

  @override
  String get confirmedMaturing => 'confirmat · se maturizează';

  @override
  String get confirming => 'în confirmare';

  @override
  String contactAdded(String contactName) {
    return '$contactName a fost adăugat la contacte';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresa copiată';
  }

  @override
  String get contactExists => 'Contactul deja există';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Nume de Contact invalid';

  @override
  String get contactNameHint => 'Introdu un nume @';

  @override
  String get contactNameMissing => 'Alege un Nume pentru acest Contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName a fost șters din lista contactelor!';
  }

  @override
  String get contactsHeader => 'Contacte';

  @override
  String get contactsImportErr => 'Importarea contactelor a eșuat';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Am importat $noContacts contacte';
  }

  @override
  String get copied => 'Copiat';

  @override
  String get copy => 'Copiere';

  @override
  String get copyAddress => 'Copiază adresa';

  @override
  String get copyErrorButton => 'Copiaza eroarea';

  @override
  String get createAPasswordHeader => 'Creați o parolă.';

  @override
  String get createPasswordFirstParagraph =>
      'Puteți adauga o parolă pentru a spori securitatea portofelului.';

  @override
  String get createPasswordHint => 'Creează parola';

  @override
  String get createPasswordSecondParagraph =>
      'Parola este opțională, portofelul este protejat indiferent de către codul PIN sau datele biometrice.';

  @override
  String get createPasswordSheetHeader => 'Creează';

  @override
  String get currency => 'Valută';

  @override
  String get currencyPoweredBy => 'Susținut de CoinGecko';

  @override
  String get defaultAccountName => 'Adresa 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Primește $addressIndex';
  }

  @override
  String get defaultWalletName => 'Portofelul meu';

  @override
  String get disablePasswordSheetHeader => 'Dezactivează';

  @override
  String get disablePasswordSuccess => 'Parola a fost dezactivată';

  @override
  String get disableWalletPassword => 'Dezactivați parola portofelului';

  @override
  String get doContinue => 'Continuă';

  @override
  String get donate => 'Donează';

  @override
  String get donateTo => 'Donează către';

  @override
  String get dontShowAgain => 'Nu arăta din nou';

  @override
  String get emptyCardIntroUtxos =>
      'Aceasta este fila UTXO. Toate UTXO-urile din portofelul tău vor apărea aici';

  @override
  String get emptyResult => 'Rezultatul este gol';

  @override
  String get emptyWalletName =>
      'Numele portofelului nu poate rămâne necompletat';

  @override
  String get encryptionFailedError => 'Setarea parolei a eșuat';

  @override
  String get enterAddress => 'Introdu adresa';

  @override
  String get enterAmount => 'Introdu suma';

  @override
  String get enterFiatValue => 'Introduceți valoarea fiat';

  @override
  String get enterNote => 'Introdu nota';

  @override
  String get enterPasswordHint => 'Introdu parola';

  @override
  String get errorMessageCopied =>
      'Mesajul de eroare a fost copiat în clipboard';

  @override
  String get exampleCardIntro =>
      'Bine ai venit! Odată ce primești sau trimiți HTN, tranzacțiile vor fi afișate aici.';

  @override
  String get export => 'Exportă';

  @override
  String get fee => 'Taxă';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Taxă $amount $coin';
  }

  @override
  String get feeTitle => 'TAXĂ';

  @override
  String get fetchingTransactions => 'Tranzactiile sunt în curs de primire';

  @override
  String get fingerprintSeedBackup =>
      'Autentifică-te pentru a efectua back-up-ul cuvintelor secrete.';

  @override
  String get goBackButton => 'Înapoi';

  @override
  String get gotItButton => 'Am înțeles!';

  @override
  String get import => 'Importă';

  @override
  String get importSecretPhrase => 'Importare formulă secretă';

  @override
  String get importSecretPhraseHint =>
      'Introduceți fraza de 24 de cuvinte mai jos. Fiecare cuvânt trebuie să fie separat printr-un spațiu.';

  @override
  String get importSecretPhraseHintCombo =>
      'Te rog să introduci cele 12 sau 24 cuvinte secrete mai jos.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Te rog să introduci cele 12 cuvinte secrete mai jos.';

  @override
  String get importWallet => 'Importă portofelul';

  @override
  String get importWalletDescription => 'Selectează o opțiune de mai jos.';

  @override
  String get instantly => 'Instant';

  @override
  String get insufficientBalance => 'Fonduri insuficiente';

  @override
  String get insufficientBalanceDetails =>
      'Nu aveți destui HTN pentru această tranzacție';

  @override
  String get invalidAddress => 'Adresa introdusă este invalidă';

  @override
  String get invalidAmount => 'Cantitate greșită';

  @override
  String get invalidChecksumMessage =>
      'Vă rugăm să verifcați dacă fraza secretă\neste introdusă corect!';

  @override
  String get invalidKpubMessage =>
      'Verifică dacă cheia ta publică extinsă este introdusă corect!';

  @override
  String get invalidDestinationAddress => 'Adresa destinatarului este greșită';

  @override
  String get invalidPassword => 'Parolă incorectă';

  @override
  String get hoosatDevFund => 'Fondul Hoosat Dev';

  @override
  String get hoosatMobile => 'Portofelul Hoosat Mobile';

  @override
  String get language => 'Limba';

  @override
  String get loadingTransactions => 'Tranzacțiile se încarcă...';

  @override
  String get lockAppSetting => 'Autentificare la deschidere';

  @override
  String get locked => 'Închis';

  @override
  String get loggingOutMessage => 'Deconectare...';

  @override
  String get logout => 'Deconectare';

  @override
  String get logoutDialogContent =>
      'Sunteți sigur că doriți să vă deconectați de la acest portofel?';

  @override
  String get logoutOrSwitchWallet => 'Deconectare / Schimbare Portofel';

  @override
  String get manage => 'Administrare';

  @override
  String get manualEntry => 'Introducere manuală';

  @override
  String get networkHeader => 'Rețea';

  @override
  String get newAddress => 'Adresă nouă';

  @override
  String get newWallet => 'Portofel nou';

  @override
  String get nextButton => 'Continuă';

  @override
  String get no => 'Nu';

  @override
  String get noContactsExport => 'Nu există contacte pentru export';

  @override
  String get noContactsImport => ' Nu am gasit contacte pentru import';

  @override
  String get noQrCodeFound => 'Codul QR nu a fost găsit';

  @override
  String get noSkipButton => 'Sari peste';

  @override
  String get noUppercase => 'NU';

  @override
  String get nodeAddress => 'Nod Hoosat';

  @override
  String get nodeDeleteMessage => 'Sigur doriți să ștergeți?';

  @override
  String get nodeDeleteTitle => 'Ștergeți configurația nodului Hoosat?';

  @override
  String get nodeNameEmpty => 'Numele nodului nu poate rămâne necompletat';

  @override
  String get nodeNameHint => 'Introduceți numele nodului';

  @override
  String get nodeUrlHint => 'Introduceți URL-ul nodului';

  @override
  String get nodeUrlInvalid => 'URL-ul nodului este greșit';

  @override
  String get nodesSheetTitle => 'Noduri Hoosat';

  @override
  String get off => 'Dezactivate';

  @override
  String get on => 'Activate';

  @override
  String get paperWallet => 'Paper Wallet';

  @override
  String get passwordBlank => 'Parola nu poate fi goală';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Deschideți aplicația fără a mai introduce parola.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Această parolă va fi necesară pentru a deschide Hoosat Mobile.';

  @override
  String get passwordsDontMatch => 'Parolele nu corespund';

  @override
  String get pasteMnemonicError =>
      'Clipboard-ul nu conține o frază secretă validă';

  @override
  String get pending => 'în așteptare';

  @override
  String get pinConfirmError => 'PIN-urile nu corespund';

  @override
  String get pinConfirmTitle => 'Confirmă PIN-ul';

  @override
  String get pinCreateTitle => 'Creați un PIN cu 6 cifre';

  @override
  String get pinEnterTitle => 'Introdu PIN-ul';

  @override
  String get pinInvalid => 'PIN invalid';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup =>
      'Introdu PIN-ul pentru a vedea seed-ul portofelului.';

  @override
  String get preferences => 'Preferințe';

  @override
  String get privacyPolicy => 'Politica de confidențialitate';

  @override
  String get qrInvalidAddress => 'Codul QR nu conține o adresă validă';

  @override
  String get qrInvalidSeed =>
      'Codul QR nu conține un seed sau private key valid';

  @override
  String get qrMnemonicError => 'Codul QR nu conține o formulă secretă corectă';

  @override
  String get receive => 'Primește';

  @override
  String get receiveAddress => 'Adresa destinatarului';

  @override
  String get receiveAddressCopied => 'Adresa destinatarului este copiată';

  @override
  String get receiveIndex => 'Indexul destinatarului';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Primește $addressIndex';
  }

  @override
  String get received => 'Ai primit';

  @override
  String get removeContact => 'Șterge contactul';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Dorești să elimini contactul $contactName?';
  }

  @override
  String get removeWalletAction => 'Șterge portofelul';

  @override
  String get removeWalletBiometricsMessage =>
      'Autentificați-vă pentru a șterge portofelul';

  @override
  String get removeWalletDetail =>
      'Ștergerea acestui portofel va înlătura de pe dspozitiv fraza secretă și toate datele refertoare la acest portofel. Dacă fraza secretă nu a fost salvată de Dvs., nu veți putea accesa acest portofel niciodată. ';

  @override
  String get removeWalletPinMessage =>
      'Introduceți codul PIN pentru a șterge portofelul';

  @override
  String get removeWalletReassurance =>
      'Atât timp cât ați salvat faza secretă, nu aveți de ce sa vă faceți griji. ';

  @override
  String get requireAPasswordToOpenHeader =>
      'Doriți să setați o parolă pentru a deschide Hoosat Mobile?';

  @override
  String get restartSetupButton => 'Reporniți configurarea';

  @override
  String get scanQrCode => 'Scanare cod QR';

  @override
  String get scanQrCodeError => 'Codul QR nu a putut fi analizat';

  @override
  String get scanFromImage => 'Scanează dintr-o imagine';

  @override
  String get toggleFlash => 'Pornește/oprește lanterna';

  @override
  String get riskDisclosureHeader => 'Înainte să începi';

  @override
  String get riskDisclosureBody =>
      'Hoosat Mobile Wallet este un portofel non-custodial. Formula ta secretă și cheile private sunt generate și stocate doar pe acest dispozitiv – nu le vedem niciodată, nu le stocăm pe niciun server și nu le putem recupera pentru tine.';

  @override
  String get riskDisclosureWarning =>
      'Dacă îți pierzi formula secretă, nu există resetare de parolă și nici echipă de suport care să-ți poată recupera fondurile. Ești singurul responsabil pentru păstrarea ei în siguranță.';

  @override
  String get riskDisclosureAccept => 'Am înțeles, continuă';

  @override
  String get secretInfo =>
      'În continuare, veți vedea formula secretă a portofelului. Aceasta este o parolă care permite accesul la fonduri. Este vital să fie notată într-un caiet și să nu fie arătată vreodată nimănui.';

  @override
  String get secretInfoHeader => 'Siguranța înainte de toate!';

  @override
  String get secretPhrase => 'Formula secretă';

  @override
  String get verifyBackupTitle => 'Verifică copia de siguranță';

  @override
  String get verifyBackupInstruction =>
      'Selectează cuvântul corect pentru fiecare poziție pentru a confirma că ți-ai salvat formula secretă.';

  @override
  String verifyBackupWordPrompt(int index) {
    return 'Care este cuvântul nr. $index?';
  }

  @override
  String get verifyBackupWrongAnswer =>
      'Nu e tocmai corect. Verifică copia de siguranță și încearcă din nou.';

  @override
  String get secretPhrase12Words => '12 cuvinte';

  @override
  String get secretPhrase24Words => '24 de cuvinte';

  @override
  String get secretWarning =>
      'Dacă vă pierdeți dispozitivul sau dezinstalați aplicația, aveți nevoie de seed sau de formula secretă pentru a recupera fondurile!';

  @override
  String get securityHeader => 'Securitate';

  @override
  String get securitySettingsBiometrics =>
      'Autentifică-te pentru a accesa setările de securitate';

  @override
  String get securitySettingsPin =>
      'Introdu PIN-ul pentru a accesa setările de securitate';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Semnează mesajul';

  @override
  String get signMessageCopySignature => 'Copiază semnătura';

  @override
  String get signMessageDescription =>
      'Semnează un mesaj cu una dintre adresele portofelului tău';

  @override
  String get signMessageHint => 'Introdu un mesaj de semnat';

  @override
  String get signMessageSignatureCopied => 'Semnătură copiată';

  @override
  String get signMessageSigned => 'Mesaj semnat';

  @override
  String get signMessageTooLong => 'Mesajul este prea lung';

  @override
  String get seedInvalid => 'Seed invalid';

  @override
  String get nodeUnreachable =>
      'Nu se poate ajunge la nodul tău. Soldurile pot fi neactualizate.';

  @override
  String get nodeUnreachableRetry => 'Încearcă din nou';

  @override
  String get send => 'Trimite';

  @override
  String get sendConfirm => 'Trimite';

  @override
  String get sendError => 'A apărut o eroare. Încercați din nou mai târziu.';

  @override
  String get sendNote => 'NOTĂ';

  @override
  String get sendToAddressTitle => 'Către';

  @override
  String get sendTxProgressDescription =>
      'Vă rugăm să așteptați cât se timp se efectuează tranzacția';

  @override
  String get sendTxProgressTitle => 'Se efectuează tranzacția';

  @override
  String get sending => 'Trimitere...';

  @override
  String get sent => 'Trimis';

  @override
  String get sentTo => 'Trimis către';

  @override
  String get setPassword => 'Setează parola';

  @override
  String get setPasswordSuccess => 'Parola a fost setată cu succes';

  @override
  String get setWalletPassword => 'Setați o parolă portofelului';

  @override
  String get settingsHeader => 'Setări';

  @override
  String get settingsTransfer => 'Încarcă din Paper Wallet';

  @override
  String get setupFailedMessage => 'Ceva nu a mers bine';

  @override
  String get shareHoosatMobile => 'Distribuie Hoosat Mobile';

  @override
  String get shareHoosatMobileSubject => 'Verifică portofelul Hoosat Mobile';

  @override
  String get shareHoosatMobileText =>
      'Descoperă Hoosat Mobile - Portofelul mobil HTN.\nWebsite - hoosatworld.net';

  @override
  String get somethingWentWrong => 'Ceva nu a mers bine';

  @override
  String get systemDefault => 'Limba implicită';

  @override
  String get tapToHide => 'Apăsați pentru a ascunde';

  @override
  String get tapToReveal => 'Apăsați pentru a afișa';

  @override
  String get themeDark => 'Aspect întunecat';

  @override
  String get themeHeader => 'Aspect';

  @override
  String get themeLight => 'Aspect deschis';

  @override
  String get toggleTheme => 'Schimbă tema';

  @override
  String get thisWallet => '#Acest Portofel';

  @override
  String get to => 'Către';

  @override
  String get toAddress => 'Către adresa';

  @override
  String get tooManyFailedAttempts =>
      'Prea multe încercări de deblocare eșuate.';

  @override
  String get totalValue => 'Valoare totală';

  @override
  String get transactionId => 'ID-ul tranzacției';

  @override
  String get transactionsUppercase => 'TRANZACȚII';

  @override
  String get transfer => 'Transferă';

  @override
  String get transferClose =>
      'Apăsați oriunde pentru a închide această fereastră.';

  @override
  String transferComplete(String amount) {
    return '$amount HTN au fost transferate cu succes în portofelul dvs. Hoosat Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Un portofel cu un sold de $amount HTN a fost găsit.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Apăsați pentru a confirma transferul.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transferul poate dura câteva secunde.';

  @override
  String get transferError =>
      'A avut loc o eroare în timpul transferului. Vă rugăm să încercați din nou mai târziu.';

  @override
  String get transferHeader => 'Transferă Fonduri';

  @override
  String transferIntro(String button) {
    return 'Acest proces va transfera fondurile dintr-un Paper Wallet către contul dvs. Hoosat Mobile.\n\nAtingeți butonul \"$button\" pentru a începe.';
  }

  @override
  String get transferLoading => 'Se transferă...';

  @override
  String get transferManualHint => 'Introduceți seed-ul mai jos.';

  @override
  String get transferNoFunds => 'Acest seed nu conține HTN.';

  @override
  String get transferQrScanError => 'Acest cod QR nu conține un seed valid.';

  @override
  String get transferQrScanHint =>
      'Scanați un seed pentru HTN\n sau un private key';

  @override
  String get unconfirmed => 'neconfirmat';

  @override
  String get notAccepted => 'neacceptat';

  @override
  String get accepted => 'acceptat';

  @override
  String get unknown => 'necunoscut';

  @override
  String get unlock => 'Deblochează';

  @override
  String get unlockBiometrics =>
      'Autentificaţi-vă pentru a debloca Hoosat Mobile';

  @override
  String get unlockPin =>
      'Introduceți codul PIN pentru a debloca Hoosat Mobile';

  @override
  String get utxosUppercase => 'UTXO-uri';

  @override
  String get viewAddress => 'Vezi adresa';

  @override
  String get viewTransaction => 'Vezi tranzacția';

  @override
  String get walletAddresses => 'Adresele portofelelor';

  @override
  String get walletAddress => 'Adresa Portofelului';

  @override
  String get walletName => 'Numele portofelului';

  @override
  String get walletNameDescription =>
      'Introduceți un nume pentru portofelul Dvs.';

  @override
  String get walletNameHint => 'Numele Portofelului';

  @override
  String get walletSetupAddressDiscovery => 'Descoperă adresa de rulare';

  @override
  String get walletSetupMessage => 'Setează portofelul';

  @override
  String get walletsTitle => 'Portofele';

  @override
  String get warning => 'Avertisment';

  @override
  String welcomeMessage(String version) {
    return 'Bine ați venit!\n\nAceasta este versunea $version a Hoosat Mobile - portofelului mobil pentru Hoosat';
  }

  @override
  String get welcomeText =>
      'Bine ai venit! Pentru a continua, creează un portofel nou sau importă unul deja existent.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minute',
      one: '1 minut',
    );
    return 'După $_temp0';
  }

  @override
  String get yes => 'Da';

  @override
  String get yesButton => 'Da';

  @override
  String get yesUppercase => 'DA';

  @override
  String get nodeNotSyncedException => 'Nodul nu este sincronizat';

  @override
  String get nodeNoUTXOIndexException => 'Nodul nu are un index UTXO.';

  @override
  String get nodeSecureConnection => 'Conexiune securizată';

  @override
  String get hoosatUriInvalid => 'Adresa URL Hoosat este invalidă';

  @override
  String get compoundUtxos => 'Agrega tranzacțiile';

  @override
  String get compoundRequired => 'Compus este necesar';

  @override
  String get compoundRequiredDescription =>
      'Ai multe ieșiri necheltuite mici. Consolidarea le va contopi în mai puține UTXO-uri mai mari, astfel încât trimitările viitoare să fie mai rapide și să poată necesita comisioane mai mici. Aceasta creează una sau mai multe tranzacții și implică plata comisioanelor rețelei.';

  @override
  String get compoundUtxosDescription =>
      'Combină mai multe tranzacții in una singură';

  @override
  String get compoundUtxosConfirmation => 'Agregare tranzacții?';

  @override
  String get compoundingUtxos => 'Tranzacțiile se agregă';

  @override
  String get compoundingMessage => 'Te rog să astepți...';

  @override
  String get compoundSuccess => 'Agregare cu succes';

  @override
  String get compoundFailure => 'Eroare la agregarea tranzacțiilor.';

  @override
  String get fundsStillConfirmingTitle => 'Fondurile încă se confirmă';

  @override
  String get fundsStillConfirmingBody =>
      'O parte din fondurile din acest cont au fost primite prea recent pentru a fi trimise – rețeaua cere mai întâi o scurtă perioadă de maturizare, de obicei câteva minute. Poți aștepta și încerca din nou sau poți trimite din alt cont care are fonduri mature.';

  @override
  String get fundsStillConfirmingSwitchAccount => 'Schimbă contul';

  @override
  String get compoundTooFewUtxos => 'Cel putin două UTXOs sunt necesare';

  @override
  String get moveToMain => 'Adună în Principal';

  @override
  String get moveToMainDescription =>
      'Mută soldul tuturor celorlalte adrese în adresa ta principală';

  @override
  String get moveToMainConfirmation => 'Muți totul în Principal?';

  @override
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count) {
    return 'Aceasta va muta $amount $symbol din $count alte adrese în adresa ta principală. Se creează una sau mai multe tranzacții și se aplică taxe de rețea.';
  }

  @override
  String get moveToMainNothingToMove =>
      'Soldul tuturor adreselor este deja în Principal';

  @override
  String get movingToMain => 'Se adună în Principal';

  @override
  String get moveToMainSuccess => 'Mutarea în Principal a reușit';

  @override
  String get moveToMainFailure => 'Mutarea în Principal a eșuat';

  @override
  String get moveToMainUppercased => 'MUTĂ';

  @override
  String get manageAccounts => 'Conturi';

  @override
  String get manageAccountsDescription =>
      'Adaugă și gestionează adrese cu nume';

  @override
  String get mainAccountLabel => 'Principal';

  @override
  String get archiveAction => 'Arhivează';

  @override
  String get restoreAction => 'Restaurează';

  @override
  String get archivedAccountsHeader => 'Arhivate';

  @override
  String get noAdditionalAccountsYet => 'Încă nu există conturi suplimentare';

  @override
  String get renameAccount => 'Redenumește contul';

  @override
  String get accountLabelHint => 'Numele contului';

  @override
  String get saveUppercased => 'SALVEAZĂ';

  @override
  String get addUppercased => 'ADAUGĂ';

  @override
  String get sendFromLabel => 'Din';

  @override
  String get sendFromAny => 'Oricare';

  @override
  String get home => 'Acasă';

  @override
  String get activity => 'Activitate';

  @override
  String get totalBalance => 'Sold total';

  @override
  String homeSpendableNow(String spendable, String arriving, String symbol) {
    return 'Disponibil acum $spendable · Încă în drum $arriving $symbol';
  }

  @override
  String get homeArrivingSoon =>
      'Monedele care încă sosesc sunt ale tale și vor putea fi cheltuite în curând.';

  @override
  String homeArrivingReadyIn(String time) {
    return 'Monedele care încă sosesc vor putea fi cheltuite în $time.';
  }

  @override
  String sendSpendableRestIn(String amount, String time) {
    return 'Disponibil acum $amount. Restul poate fi cheltuit în $time.';
  }

  @override
  String sendSpendableRestArriving(String amount) {
    return 'Disponibil acum $amount. Restul încă sosește.';
  }

  @override
  String get txTagWaiting => 'așteaptă acceptarea';

  @override
  String get txTagStatusUnknown => 'stare necunoscută';

  @override
  String get txTagNotAccepted => 'neacceptată';

  @override
  String txTagConfirmingOf(String n, String total) {
    return 'confirmare $n / $total';
  }

  @override
  String get submittedTo => 'Trimis către';

  @override
  String get testConnection => 'Testează conexiunea';

  @override
  String get accountsOtherWalletHeader =>
      'Salvate din alt portofel (doar vizualizare)';

  @override
  String get accountsOtherWalletNote =>
      'Acest portofel nu le poate cheltui, deci nu sunt incluse în totalul lui. Deschide portofelul căruia îi aparțin ca să le folosești.';

  @override
  String get noActivityTitle => 'Încă nicio activitate';

  @override
  String get txTypeSent => 'Trimis';

  @override
  String get txTypeReceived => 'Primit';

  @override
  String get txTypeThisWallet => 'În interiorul portofelului';

  @override
  String get txTypeMerged => 'Monede combinate';

  @override
  String get noActivityMessage => 'Când trimiți sau primești HTN, apare aici.';

  @override
  String get seeAll => 'Vezi tot';

  @override
  String get show => 'Arată';

  @override
  String get myAccounts => 'Conturile mele';

  @override
  String homeGreeting(String walletName) {
    return 'Salut, $walletName';
  }

  @override
  String get balance => 'Balanță';

  @override
  String get maxSend => 'Trimite Max';

  @override
  String get compoundUppercased => 'AGREGĂ';

  @override
  String get closeUppercased => 'ÎNCHIDE';

  @override
  String get scanMoreAddresses => 'Scanează pentru mai multe adrese';

  @override
  String get addressDiscovery => 'Explorează adresa';

  @override
  String get scanningTitle => 'Scanare';

  @override
  String get scanningDescription => 'Se scanează pentru noi adrese...';

  @override
  String get scanMore => 'SCANEAZĂ MAI MULT';

  @override
  String get scanFailedMessage => 'Scanarea a eșuat, încearca mai târziu';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Curent';

  @override
  String get scannedIndex => 'Scanat';

  @override
  String get newIndex => 'Nou';

  @override
  String get addressFilterDialogTitle => 'Filtru Adresă';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Vezi toate Adresele';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Vezi Adresele cu sold';

  @override
  String get importOption24WordsTitle => 'Importă cele 24 cuvinte secrete';

  @override
  String get importOption24WordsDescription =>
      'Compatibil cu Portofel Cli si Ledger';

  @override
  String get importOption12WordsTitle => 'Importă cele 12 cuvinte secrete';

  @override
  String get importOption12WordsDescription =>
      'Compatibil cu Web Wallet și KDX';

  @override
  String get importOptionStandardWalletTitle => 'Importă portofel standard';

  @override
  String get importOptionStandardWalletDescription =>
      'Portofele de 12 sau 24 de cuvinte cu derivare standard și frază de acces BIP39 opțională';

  @override
  String get importOptionLegacyWalletTitle => 'Importă portofel vechi';

  @override
  String get importOptionLegacyWalletDescription =>
      'Portofele de 12 cuvinte cu derivare veche, compatibile cu vechiul Web Wallet și KDX';

  @override
  String get importOptionKpubTitle => 'Importă Portofelul Watch Only';

  @override
  String get importOptionKpubDescription =>
      'Monitorizați soldul și tranzacțiile unui portofel folosind o cheie publică extinsă';

  @override
  String get importKpub => 'Importă Portofelul Watch Only';

  @override
  String get importKpubHint => 'Te rog să introduci cheia ta publica extinsă.';

  @override
  String get importKpubClipboardError =>
      'Conținutul clipboard-ului nu este o cheie publică extinsă validă';

  @override
  String get importKpubQrCodeError =>
      'Codul QR nu conține o cheie publică extinsă validă';

  @override
  String get importKpubInvalidMessage =>
      'Te rog să verifici dacă cheia ta publica extinsă este introdusă corect!';

  @override
  String get receiveAddressListEmpty =>
      'Lista de adrese pentru primire este goală';

  @override
  String get changeAddressListEmpty =>
      'Modificarea listei de adresa este goală';

  @override
  String get hintAddressListEmpty =>
      'Verificati filtrul de adrese din colțul din dreapta sus';

  @override
  String get invalidSecretPhrase => 'Fraza secreta este invalidă';

  @override
  String get invalidSecretPhraseDetails =>
      'Fraza secretă introdusă are o sumă de verificare invalidă.';

  @override
  String get invalidSecretPhraseConfirmation => 'Înțeleg ce fac';

  @override
  String get contactSupport => 'Contactează Suport-ul';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Notă:';

  @override
  String get optionalLabel => '(Opțional)';

  @override
  String get buyHoosatSubtitle => 'Prin Topper de la Uphold';

  @override
  String get buyHoosatTitle => 'Cumpără Hoosat';

  @override
  String get buyHoosatMessage => 'Cumpără \$HTN rapid și ușor.';

  @override
  String get buyHoosatMessageSecondary =>
      'Serviciu furnizat de Topper, rampă fiat-crypto a Uphold.';

  @override
  String get getStarted => 'Începeți';

  @override
  String get aboutTopperTitle => 'Despre Topper';

  @override
  String get aboutTopperDescription =>
      'Topper de la Uphold este o rampă fiat-crypto ușor de folosit care permite utilizatorilor să cumpere criptomonede folosind o carte de credit/debit sau un cont bancar.';

  @override
  String get moreInfo => 'Mai multe informații';

  @override
  String get selectAddress => 'Selectează Adresa';

  @override
  String get kpubTitle => 'Cheia Publică Extinsă';

  @override
  String get kpubAuth => 'Vezi Cheia Publică Extinsă';

  @override
  String get kpubDescription =>
      'Cheia publică extinsă poate fi folosită pentru a importa portofelul dvs. ca un portofel \'doar pentru vizualizare\'.';

  @override
  String get copyKpub => 'Copiază Kpub';

  @override
  String get kpubCopied => 'Cheia Publică Extinsă a fost copiată';

  @override
  String get kpubCopyFailed => 'Nu s-a putut copia Cheia Publică Extinsă';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Adresele portofelului $addressType au fost copiate în clipboard';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Nu s-au putut copia adresele portofelului $addressType';
  }

  @override
  String get txReport => 'Raport Tranzacție';

  @override
  String get txReportSubtitle =>
      'Obțineți fișierul CSV cu istoricul tranzacțiilor';

  @override
  String get txReportDetails =>
      'Generați un raport de tranzacții, în format CSV, care conține întregul istoric al tranzacțiilor portofelului.';

  @override
  String get txReportOptionIgnoreCompound => 'Ignorați tranzacțiile compuse';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Ignorați tranzacțiile trimise către sine';

  @override
  String get txReportOptionRefreshTxs => 'Reîmprospătați tranzacțiile';

  @override
  String get txReportGenerate => 'Generează';

  @override
  String get txReportStatusRefreshing => 'Se reîmprospătează tranzacțiile';

  @override
  String get txReportStatusLoading => 'Se încarcă tranzacțiile';

  @override
  String get txReportStatusReady => 'Raportul de tranzacții este pregătit!';

  @override
  String get txReportGetReport => 'Obțineți Raportul';

  @override
  String get txReportDate => 'Data';

  @override
  String get txReportSentAmount => 'Sumă Trimisă';

  @override
  String get txReportSentCurrency => 'Monedă Trimisă';

  @override
  String get txReportReceivedAmount => 'Suma primită';

  @override
  String get txReportReceivedCurrency => 'Valuta primită';

  @override
  String get txReportFeeAmount => 'Suma taxei';

  @override
  String get txReportFeeCurrency => 'Suma Valutei';

  @override
  String get txReportLabel => 'Etichetă';

  @override
  String get txReportDescription => 'Descriere';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Notă';

  @override
  String get txReportLabelCost => 'cost';

  @override
  String get txReportFeeForCompound => 'Taxa pentru tranzacția compusă';

  @override
  String get txReportFeeForSelfSend =>
      'Taxa pentru a trimite către propriile adrese';

  @override
  String get txReportError => 'Eroare la generarea raportului';

  @override
  String txReportNoTxs(int numberOf) {
    return 'Au fost găsite $numberOf tranzacții.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs din $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Filtru de tranzacție';

  @override
  String get txFilterDialogOptionAllTxs => 'Arată toate Tranzacțiile';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Ascundeți tranzacțiile Coinbase care nu sunt acceptate';

  @override
  String get changeAddressModeTitle => 'Comportamentul adresei de rest';

  @override
  String get changeAddressModeDescriptionKeepPerAddress =>
      'Fiecare adresă își păstrează soldul propriu, iar restul rămâne pe loc';

  @override
  String get changeAddressModeDescriptionPrivate =>
      'Se folosește o adresă nouă de fiecare dată (privat, soldul se împrăștie)';

  @override
  String get changeAddressModeDialogTitle => 'Comportamentul adresei de rest';

  @override
  String get changeAddressModeDialogOptionKeepPerAddress =>
      'Păstrează soldurile pe fiecare adresă';

  @override
  String get changeAddressModeDialogOptionPrivate => 'Privat';

  @override
  String get requestPasswordHeader => 'Cere parola';

  @override
  String get requestPasswordAtLaunch => 'La pornire';

  @override
  String get requestPasswordWhenLocked => 'Când este blocat';

  @override
  String get requestPasswordWhenSigning => 'La semnare';

  @override
  String get importWalletAdvancedOptions => 'Opțiuni avansate';

  @override
  String get bip39Passphrase => 'Frază de acces BIP39';

  @override
  String get bip39PassphraseWarning =>
      'NOTĂ: Aceasta nu este o parolă a portofelului; fraze de acces BIP39 diferite deschid portofele diferite.';

  @override
  String get bip39PassphraseEnter => 'Introdu fraza de acces';

  @override
  String get bip39PassphraseConfirm => 'Confirmă fraza de acces';

  @override
  String get bip39PassphraseMismatch => 'Frazele de acces nu se potrivesc!';

  @override
  String get bip39PassphraseNote => 'Portofel cu frază de acces BIP39.';

  @override
  String get feePriorityHint => 'Introdu taxa de prioritate';

  @override
  String get feeBaseUppercase => 'TAXĂ DE BAZĂ';

  @override
  String get feePriorityUppsercase => 'TAXĂ DE PRIORITATE';

  @override
  String get feeUpdateAddressError =>
      'Adresa de destinație nu a putut fi recunoscută';

  @override
  String get feeUpdateRebuildError => 'Tranzacția nu a putut fi reconstruită';

  @override
  String get feeUpdateRebuildError2 =>
      'Tranzacția nu a putut fi reconstruită cu noua taxă';

  @override
  String get feeUpdateError => 'Taxa nu a putut fi actualizată';

  @override
  String get feeUpdate => 'Actualizează taxa';

  @override
  String get feeUpdateTitle => 'Se actualizează taxa';

  @override
  String get feeSheetRecommendedPriority => 'Taxe de prioritate recomandate';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'Noua taxă de prioritate trebuie să fie de cel puțin $amount $symbol';
  }

  @override
  String get txPending => 'ÎN AȘTEPTARE';

  @override
  String get txPendingMessage => 'Această tranzacție este în așteptare';

  @override
  String get txPendingTitle => 'Tranzacție în așteptare';

  @override
  String get txPendingContent => 'Există tranzacții în așteptare în mempool.';

  @override
  String get txPendingActionUpdateFee => 'Actualizează taxa tranzacției';

  @override
  String get txPendingActionRbf => 'Înlocuiește cu taxă (RBF)';

  @override
  String get txInMempool => 'în mempool';

  @override
  String get utxoSelectionTitle => 'Selectează UTXO';

  @override
  String get utxoSelectionHint => 'Selectează mai multe UTXO';

  @override
  String get quantumSafeBadge => 'Rezistent cuantic';

  @override
  String get receiveQuantumNote =>
      'Această adresă are stratul suplimentar de securitate. Câteva portofele și burse nu pot trimite încă la ea. Dacă o plată nu trece, folosește în schimb o adresă standard.';

  @override
  String get receiveUseStandard => 'Folosește în schimb o adresă standard';

  @override
  String get receiveUseQuantum => 'Folosește adresa rezistentă cuantic';

  @override
  String get receiveStandardWarning =>
      'O adresă standard funcționează peste tot, dar nu are stratul suplimentar de securitate. Monedele primite aici rămân pe o adresă standard până când le actualizezi.';

  @override
  String get upgradeQuantumTitle =>
      'Adaugă securitate suplimentară portofelului tău';

  @override
  String get upgradeQuantumCardText =>
      'Oferă monedelor tale un strat suplimentar de securitate. O atingere, iar aplicația face restul.';

  @override
  String get upgradeQuantumButton => 'Actualizează';

  @override
  String get upgradeQuantumContinue => 'Continuă';

  @override
  String get upgradeQuantumStop => 'Oprește';

  @override
  String get upgradeQuantumExplain =>
      'Adresele rezistente cuantic adaugă un strat suplimentar de securitate monedelor tale. Actualizarea îți mută monedele de pe adresele standard pe propria ta adresă rezistentă cuantic. Este opțională, iar tu ai controlul asupra monedelor tale tot timpul.';

  @override
  String upgradeQuantumFee(String symbol) {
    return 'Fiecare monedă mutată costă o mică taxă de rețea (aproximativ 0,0001 $symbol).';
  }

  @override
  String get upgradeQuantumKeepOpen =>
      'Poate dura câteva minute. Ține aplicația deschisă.';

  @override
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol) {
    return '$count monede ($amount $symbol) pe adrese standard';
  }

  @override
  String upgradeQuantumSafeCoins(String count) {
    return '$count monede pe adresa ta rezistentă cuantic';
  }

  @override
  String get upgradeQuantumAllSafe =>
      'Toate monedele tale au stratul suplimentar de securitate.';

  @override
  String get upgradeQuantumDone =>
      'Gata. Monedele tale au acum stratul suplimentar de securitate.';

  @override
  String get upgradeQuantumMoreOptions => 'Mai multe opțiuni';

  @override
  String get upgradeQuantumAmountLabel =>
      'Actualizează doar aproximativ această sumă (opțional)';

  @override
  String get upgradeQuantumBlockedPassphrase =>
      'Acest portofel folosește un cuvânt secret suplimentar (o frază de acces), așa că actualizarea rezistentă cuantic nu este disponibilă pentru el: alte portofele Hoosat nu ar putea deschide aceste monede. Monedele tale sunt în siguranță, iar portofelul funcționează ca înainte. Pentru a adăuga securitatea suplimentară, creează un portofel nou și trimite-i monedele tale.';

  @override
  String get upgradeQuantumBlockedViewOnly =>
      'Acesta este un portofel doar pentru vizualizare, deci nu poate fi actualizat.';

  @override
  String get upgradeQuantumBlockedLegacy =>
      'Acest tip mai vechi de portofel nu poate fi actualizat. Pentru a adăuga securitatea suplimentară, creează un portofel nou și trimite-i monedele tale.';

  @override
  String get upgradeQuantumSetupFailed =>
      'Nu s-au putut pregăti adresele tale pentru securitatea suplimentară. Nicio monedă nu a fost mutată. Te rugăm să verifici conexiunea și să încerci din nou peste un minut.';

  @override
  String get standardFirstTitle => 'Afișează mai întâi adresele standard';

  @override
  String get standardFirstOn =>
      'Activat. Ecranele de primire se deschid cu o adresă standard. Adresele rezistente cuantic rămân disponibile și poți comuta oricând.';

  @override
  String get standardFirstOff =>
      'Dezactivat. Ecranele de primire se deschid cu adresa rezistentă cuantic, cu un comutator către o adresă standard.';

  @override
  String get upgradeQuantumNoDestination =>
      'Nu s-a putut găsi unde să fie mutate monedele tale. Nicio monedă nu a fost mutată. Te rugăm să închizi această fereastră și să încerci din nou peste un minut.';

  @override
  String upgradeQuantumProgress(String left, String total) {
    return 'Mai sunt de mutat $left din $total monede';
  }

  @override
  String get walletSetupQuantum =>
      'Se configurează adresele rezistente cuantic…';

  @override
  String get newStandardWalletAdvanced =>
      'Avansat: creează un portofel standard';

  @override
  String get newStandardWalletNote =>
      'Un portofel standard nu are stratul suplimentar de securitate. Îl poți actualiza oricând.';

  @override
  String get upgradeQuantumAccountsNote =>
      'Fiecare dintre conturile tale se mută într-un cont rezistent cuantic cu același nume.';

  @override
  String get upgradeQuantumChooseCoins => 'Alege ce monede să actualizezi';

  @override
  String upgradeQuantumCoinsChosen(String count) {
    return '$count monede alese';
  }

  @override
  String get scopeMainStandard => 'Principal (Standard)';

  @override
  String get scopeMainQuantum => 'Principal (rezistent cuantic)';

  @override
  String scopeAccountStandard(String name) {
    return '$name (Standard)';
  }

  @override
  String scopeAccountQuantum(String name) {
    return '$name (rezistent cuantic)';
  }

  @override
  String get accountsTabQuantum => 'Rezistent cuantic';

  @override
  String get accountsTabStandard => 'Standard';

  @override
  String get accountsQuantumIntro =>
      'Aceste conturi au stratul suplimentar de securitate (adrese rezistente cuantic).';

  @override
  String get accountsStandardIntro =>
      'Aceste conturi folosesc adrese standard. Le poți actualiza pentru un strat suplimentar de securitate.';

  @override
  String get accountsUpgradeStandard => 'Treci la rezistent cuantic';

  @override
  String get accountsQuantumNotReady =>
      'Acest portofel nu are încă adresele sale rezistente cuantic.';

  @override
  String get upgradeQuantumReadyNothing =>
      'Adresele tale rezistente cuantic sunt gata. Nu era nimic de mutat.';
}
