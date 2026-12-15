import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('ar'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ka'),
    Locale('ko'),
    Locale('lv'),
    Locale('ms'),
    Locale('nl'),
    Locale('no'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('te'),
    Locale('tl'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh')
  ];

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accounts;

  /// No description provided for @ackBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Are you sure that you\'ve backed up your secret phrase?'**
  String get ackBackedUp;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get addAccount;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get addContact;

  /// No description provided for @addNode.
  ///
  /// In en, this message translates to:
  /// **'Add node'**
  String get addNode;

  /// No description provided for @addNodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add Hoosat node'**
  String get addNodeFailed;

  /// No description provided for @addNodeFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed: {error}'**
  String addNodeFailedMessage(String error);

  /// No description provided for @addNodeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Node added successfully'**
  String get addNodeSuccess;

  /// No description provided for @addingNodeMessage.
  ///
  /// In en, this message translates to:
  /// **'Please wait while contacting node'**
  String get addingNodeMessage;

  /// No description provided for @addingNodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Adding node'**
  String get addingNodeTitle;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get addressCopied;

  /// No description provided for @addressCopiedFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy address'**
  String get addressCopiedFailed;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get addressHint;

  /// No description provided for @addressMising.
  ///
  /// In en, this message translates to:
  /// **'Please enter an address'**
  String get addressMising;

  /// No description provided for @addressShare.
  ///
  /// In en, this message translates to:
  /// **'Share address'**
  String get addressShare;

  /// No description provided for @hoosatUriCopied.
  ///
  /// In en, this message translates to:
  /// **'Hoosat URI copied'**
  String get hoosatUriCopied;

  /// No description provided for @hoosatUriCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy Hoosat URI'**
  String get hoosatUriCopyFailed;

  /// No description provided for @advancedHeader.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advancedHeader;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @amountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Amount {amount} {coin}'**
  String amountConfirm(String amount, String coin);

  /// No description provided for @amountMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get amountMissing;

  /// No description provided for @amountZero.
  ///
  /// In en, this message translates to:
  /// **'Amount can\'t be zero'**
  String get amountZero;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @authBiometricMessage.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to add wallet'**
  String get authBiometricMessage;

  /// No description provided for @authMethod.
  ///
  /// In en, this message translates to:
  /// **'Authentication method'**
  String get authMethod;

  /// No description provided for @authPinMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to add wallet'**
  String get authPinMessage;

  /// No description provided for @autoLockHeader.
  ///
  /// In en, this message translates to:
  /// **'Automatically lock'**
  String get autoLockHeader;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @backupConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'I\'ve backed it up'**
  String get backupConfirmButton;

  /// No description provided for @backupSecretPhrase.
  ///
  /// In en, this message translates to:
  /// **'Backup secret phrase'**
  String get backupSecretPhrase;

  /// No description provided for @missingSecretPhrase.
  ///
  /// In en, this message translates to:
  /// **'Missing secret phrase'**
  String get missingSecretPhrase;

  /// No description provided for @biometricsMethod.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get biometricsMethod;

  /// No description provided for @blockExplorer.
  ///
  /// In en, this message translates to:
  /// **'Block explorer'**
  String get blockExplorer;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @changeAddress.
  ///
  /// In en, this message translates to:
  /// **'Change address'**
  String get changeAddress;

  /// No description provided for @changeAddressCopied.
  ///
  /// In en, this message translates to:
  /// **'Change address copied'**
  String get changeAddressCopied;

  /// No description provided for @changeIndex.
  ///
  /// In en, this message translates to:
  /// **'Change index'**
  String get changeIndex;

  /// No description provided for @changeIndexParam.
  ///
  /// In en, this message translates to:
  /// **'Change {addressIndex}'**
  String changeIndexParam(String addressIndex);

  /// No description provided for @checkCameraPermission.
  ///
  /// In en, this message translates to:
  /// **'Please check camera permissions'**
  String get checkCameraPermission;

  /// No description provided for @clipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty'**
  String get clipboardEmpty;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm the password'**
  String get confirmPasswordHint;

  /// No description provided for @confirmations.
  ///
  /// In en, this message translates to:
  /// **'{confirmations} confirmations'**
  String confirmations(String confirmations);

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'confirmed'**
  String get confirmed;

  /// No description provided for @confirmedMaturing.
  ///
  /// In en, this message translates to:
  /// **'confirmed · maturing'**
  String get confirmedMaturing;

  /// No description provided for @confirming.
  ///
  /// In en, this message translates to:
  /// **'confirming'**
  String get confirming;

  /// No description provided for @contactAdded.
  ///
  /// In en, this message translates to:
  /// **'{contactName} added to contacts'**
  String contactAdded(String contactName);

  /// No description provided for @contactAddressCopied.
  ///
  /// In en, this message translates to:
  /// **'{address} address copied'**
  String contactAddressCopied(String address);

  /// No description provided for @contactExists.
  ///
  /// In en, this message translates to:
  /// **'Contact already exists'**
  String get contactExists;

  /// No description provided for @contactHeader.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactHeader;

  /// No description provided for @contactInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid contact name'**
  String get contactInvalid;

  /// No description provided for @contactNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a name @'**
  String get contactNameHint;

  /// No description provided for @contactNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Choose a Name for this Contact'**
  String get contactNameMissing;

  /// No description provided for @contactRemoved.
  ///
  /// In en, this message translates to:
  /// **'{contactName} has been removed from contacts!'**
  String contactRemoved(String contactName);

  /// No description provided for @contactsHeader.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsHeader;

  /// No description provided for @contactsImportErr.
  ///
  /// In en, this message translates to:
  /// **'Failed to import contacts'**
  String get contactsImportErr;

  /// No description provided for @contactsImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sucessfully imported {noContacts} contacts'**
  String contactsImportSuccess(String noContacts);

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copyAddress.
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get copyAddress;

  /// No description provided for @copyErrorButton.
  ///
  /// In en, this message translates to:
  /// **'Copy error'**
  String get copyErrorButton;

  /// No description provided for @createAPasswordHeader.
  ///
  /// In en, this message translates to:
  /// **'Create a password.'**
  String get createAPasswordHeader;

  /// No description provided for @createPasswordFirstParagraph.
  ///
  /// In en, this message translates to:
  /// **'You can create a password to add additional security to your wallet.'**
  String get createPasswordFirstParagraph;

  /// No description provided for @createPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPasswordHint;

  /// No description provided for @createPasswordSecondParagraph.
  ///
  /// In en, this message translates to:
  /// **'Password is optional, and your wallet will be protected with your PIN or biometrics regardless.'**
  String get createPasswordSecondParagraph;

  /// No description provided for @createPasswordSheetHeader.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createPasswordSheetHeader;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @currencyPoweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by CoinGecko'**
  String get currencyPoweredBy;

  /// No description provided for @defaultAccountName.
  ///
  /// In en, this message translates to:
  /// **'Address 1'**
  String get defaultAccountName;

  /// No description provided for @defaultNewAccountName.
  ///
  /// In en, this message translates to:
  /// **'Receive {addressIndex}'**
  String defaultNewAccountName(int addressIndex);

  /// No description provided for @defaultWalletName.
  ///
  /// In en, this message translates to:
  /// **'My Wallet'**
  String get defaultWalletName;

  /// No description provided for @disablePasswordSheetHeader.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disablePasswordSheetHeader;

  /// No description provided for @disablePasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password has been disabled'**
  String get disablePasswordSuccess;

  /// No description provided for @disableWalletPassword.
  ///
  /// In en, this message translates to:
  /// **'Disable wallet password'**
  String get disableWalletPassword;

  /// No description provided for @doContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get doContinue;

  /// No description provided for @donate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donate;

  /// No description provided for @donateTo.
  ///
  /// In en, this message translates to:
  /// **'Donate To'**
  String get donateTo;

  /// No description provided for @dontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again'**
  String get dontShowAgain;

  /// No description provided for @emptyCardIntroUtxos.
  ///
  /// In en, this message translates to:
  /// **'This is the UTXOs tab. All UTXOs in your wallet will appear here'**
  String get emptyCardIntroUtxos;

  /// No description provided for @emptyResult.
  ///
  /// In en, this message translates to:
  /// **'Empty result'**
  String get emptyResult;

  /// No description provided for @emptyWalletName.
  ///
  /// In en, this message translates to:
  /// **'Wallet Name cannot be empty'**
  String get emptyWalletName;

  /// No description provided for @encryptionFailedError.
  ///
  /// In en, this message translates to:
  /// **'Failed to set a wallet password'**
  String get encryptionFailedError;

  /// No description provided for @enterAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get enterAddress;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @enterFiatValue.
  ///
  /// In en, this message translates to:
  /// **'Enter fiat value'**
  String get enterFiatValue;

  /// No description provided for @enterNote.
  ///
  /// In en, this message translates to:
  /// **'Enter note'**
  String get enterNote;

  /// No description provided for @enterPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPasswordHint;

  /// No description provided for @errorMessageCopied.
  ///
  /// In en, this message translates to:
  /// **'Error message copied to clipboard'**
  String get errorMessageCopied;

  /// No description provided for @exampleCardIntro.
  ///
  /// In en, this message translates to:
  /// **'This is the transactions tab. Once you send or receive a transaction, it will show up here.'**
  String get exampleCardIntro;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get fee;

  /// No description provided for @feeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Fee {amount} {coin}'**
  String feeConfirm(String amount, String coin);

  /// No description provided for @feeTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage fee'**
  String get feeTitle;

  /// No description provided for @fetchingTransactions.
  ///
  /// In en, this message translates to:
  /// **'Fetching transactions'**
  String get fetchingTransactions;

  /// No description provided for @fingerprintSeedBackup.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to Backup Secret Phrase.'**
  String get fingerprintSeedBackup;

  /// No description provided for @goBackButton.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBackButton;

  /// No description provided for @gotItButton.
  ///
  /// In en, this message translates to:
  /// **'Got It!'**
  String get gotItButton;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @importSecretPhrase.
  ///
  /// In en, this message translates to:
  /// **'Import secret phrase'**
  String get importSecretPhrase;

  /// No description provided for @importSecretPhraseHint.
  ///
  /// In en, this message translates to:
  /// **'Please enter your 24 word secret phrase below.'**
  String get importSecretPhraseHint;

  /// No description provided for @importSecretPhraseHintCombo.
  ///
  /// In en, this message translates to:
  /// **'Please enter your 12 or 24 word secret phrase below.'**
  String get importSecretPhraseHintCombo;

  /// No description provided for @importSecretPhraseHintLegacy.
  ///
  /// In en, this message translates to:
  /// **'Please enter your 12 word secret phrase below.'**
  String get importSecretPhraseHintLegacy;

  /// No description provided for @importWallet.
  ///
  /// In en, this message translates to:
  /// **'Import wallet'**
  String get importWallet;

  /// No description provided for @importWalletDescription.
  ///
  /// In en, this message translates to:
  /// **'Please select an option below.'**
  String get importWalletDescription;

  /// No description provided for @instantly.
  ///
  /// In en, this message translates to:
  /// **'Instantly'**
  String get instantly;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalance;

  /// No description provided for @insufficientBalanceDetails.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have enough HTN for this transaction'**
  String get insufficientBalanceDetails;

  /// No description provided for @invalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Address entered was invalid'**
  String get invalidAddress;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount'**
  String get invalidAmount;

  /// No description provided for @invalidChecksumMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check that your Secret Phrase\n is entered correctly!'**
  String get invalidChecksumMessage;

  /// No description provided for @invalidKpubMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check that your extended public key is entered correctly!'**
  String get invalidKpubMessage;

  /// No description provided for @invalidDestinationAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid destination address'**
  String get invalidDestinationAddress;

  /// No description provided for @invalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid password'**
  String get invalidPassword;

  /// No description provided for @hoosatDevFund.
  ///
  /// In en, this message translates to:
  /// **'Hoosat Dev Fund'**
  String get hoosatDevFund;

  /// No description provided for @hoosatMobile.
  ///
  /// In en, this message translates to:
  /// **'Hoosat Mobile Wallet'**
  String get hoosatMobile;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @loadingTransactions.
  ///
  /// In en, this message translates to:
  /// **'Loading Transactions...'**
  String get loadingTransactions;

  /// No description provided for @lockAppSetting.
  ///
  /// In en, this message translates to:
  /// **'Authenticate on launch'**
  String get lockAppSetting;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @loggingOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get loggingOutMessage;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout from this wallet?'**
  String get logoutDialogContent;

  /// No description provided for @logoutOrSwitchWallet.
  ///
  /// In en, this message translates to:
  /// **'Logout / Switch Wallet'**
  String get logoutOrSwitchWallet;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @manualEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual entry'**
  String get manualEntry;

  /// No description provided for @networkHeader.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkHeader;

  /// No description provided for @newAddress.
  ///
  /// In en, this message translates to:
  /// **'New address'**
  String get newAddress;

  /// No description provided for @newWallet.
  ///
  /// In en, this message translates to:
  /// **'New wallet'**
  String get newWallet;

  /// No description provided for @nextButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @noContactsExport.
  ///
  /// In en, this message translates to:
  /// **'There\'s no contacts to export'**
  String get noContactsExport;

  /// No description provided for @noContactsImport.
  ///
  /// In en, this message translates to:
  /// **'No new contacts to import'**
  String get noContactsImport;

  /// No description provided for @noQrCodeFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code found'**
  String get noQrCodeFound;

  /// No description provided for @noSkipButton.
  ///
  /// In en, this message translates to:
  /// **'No, Skip'**
  String get noSkipButton;

  /// No description provided for @noUppercase.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get noUppercase;

  /// No description provided for @nodeAddress.
  ///
  /// In en, this message translates to:
  /// **'Hoosat node'**
  String get nodeAddress;

  /// No description provided for @nodeDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get nodeDeleteMessage;

  /// No description provided for @nodeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Hoosat Node Config?'**
  String get nodeDeleteTitle;

  /// No description provided for @nodeNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Node name cannot be empty'**
  String get nodeNameEmpty;

  /// No description provided for @nodeNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter node name'**
  String get nodeNameHint;

  /// No description provided for @nodeUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Enter node URL'**
  String get nodeUrlHint;

  /// No description provided for @nodeUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid node URL'**
  String get nodeUrlInvalid;

  /// No description provided for @nodesSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Hoosat nodes'**
  String get nodesSheetTitle;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @paperWallet.
  ///
  /// In en, this message translates to:
  /// **'Paper Wallet'**
  String get paperWallet;

  /// No description provided for @passwordBlank.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be empty'**
  String get passwordBlank;

  /// No description provided for @passwordNoLongerRequiredToOpenParagraph.
  ///
  /// In en, this message translates to:
  /// **'You will not need a password to open this wallet.'**
  String get passwordNoLongerRequiredToOpenParagraph;

  /// No description provided for @passwordWillBeRequiredToOpenParagraph.
  ///
  /// In en, this message translates to:
  /// **'This password will be required to open this wallet.'**
  String get passwordWillBeRequiredToOpenParagraph;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDontMatch;

  /// No description provided for @pasteMnemonicError.
  ///
  /// In en, this message translates to:
  /// **'Clipboard content is not a valid secret phrase'**
  String get pasteMnemonicError;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'pending'**
  String get pending;

  /// No description provided for @pinConfirmError.
  ///
  /// In en, this message translates to:
  /// **'Pins do not match'**
  String get pinConfirmError;

  /// No description provided for @pinConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your PIN'**
  String get pinConfirmTitle;

  /// No description provided for @pinCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a 6-digit PIN'**
  String get pinCreateTitle;

  /// No description provided for @pinEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get pinEnterTitle;

  /// No description provided for @pinInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid PIN entered'**
  String get pinInvalid;

  /// No description provided for @pinMethod.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get pinMethod;

  /// No description provided for @pinSeedBackup.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to backup secret phrase'**
  String get pinSeedBackup;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @qrInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'QR code does not contain a valid address'**
  String get qrInvalidAddress;

  /// No description provided for @qrInvalidSeed.
  ///
  /// In en, this message translates to:
  /// **'QR code does not contain a valid seed or private key'**
  String get qrInvalidSeed;

  /// No description provided for @qrMnemonicError.
  ///
  /// In en, this message translates to:
  /// **'QR code does not contain a valid secret phrase'**
  String get qrMnemonicError;

  /// No description provided for @receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get receive;

  /// No description provided for @receiveAddress.
  ///
  /// In en, this message translates to:
  /// **'Receive address'**
  String get receiveAddress;

  /// No description provided for @receiveAddressCopied.
  ///
  /// In en, this message translates to:
  /// **'Receive address copied'**
  String get receiveAddressCopied;

  /// No description provided for @receiveIndex.
  ///
  /// In en, this message translates to:
  /// **'Receive index'**
  String get receiveIndex;

  /// No description provided for @receiveIndexParam.
  ///
  /// In en, this message translates to:
  /// **'Receive {addressIndex}'**
  String receiveIndexParam(String addressIndex);

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @removeContact.
  ///
  /// In en, this message translates to:
  /// **'Remove contact'**
  String get removeContact;

  /// No description provided for @removeContactConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {contactName}?'**
  String removeContactConfirmation(String contactName);

  /// No description provided for @removeWalletAction.
  ///
  /// In en, this message translates to:
  /// **'Remove wallet'**
  String get removeWalletAction;

  /// No description provided for @removeWalletBiometricsMessage.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to remove wallet'**
  String get removeWalletBiometricsMessage;

  /// No description provided for @removeWalletDetail.
  ///
  /// In en, this message translates to:
  /// **'Removing this wallet will remove the Secret Phrase and all wallet-related data from this device. If the Secret Phrase is not backed up, you will never be able to access your funds again.'**
  String get removeWalletDetail;

  /// No description provided for @removeWalletPinMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to remove wallet'**
  String get removeWalletPinMessage;

  /// No description provided for @removeWalletReassurance.
  ///
  /// In en, this message translates to:
  /// **'As long as you\'ve backed up the Secret Phrase you have nothing to worry about.'**
  String get removeWalletReassurance;

  /// No description provided for @requireAPasswordToOpenHeader.
  ///
  /// In en, this message translates to:
  /// **'Require a password to open this wallet?'**
  String get requireAPasswordToOpenHeader;

  /// No description provided for @restartSetupButton.
  ///
  /// In en, this message translates to:
  /// **'Restart setup'**
  String get restartSetupButton;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQrCode;

  /// No description provided for @scanQrCodeError.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse qr code'**
  String get scanQrCodeError;

  /// No description provided for @scanFromImage.
  ///
  /// In en, this message translates to:
  /// **'Scan from image'**
  String get scanFromImage;

  /// No description provided for @toggleFlash.
  ///
  /// In en, this message translates to:
  /// **'Toggle flashlight'**
  String get toggleFlash;

  /// No description provided for @riskDisclosureHeader.
  ///
  /// In en, this message translates to:
  /// **'Before you begin'**
  String get riskDisclosureHeader;

  /// No description provided for @riskDisclosureBody.
  ///
  /// In en, this message translates to:
  /// **'Hoosat Mobile Wallet is non-custodial. Your recovery phrase and private keys are generated and stored only on this device -- we never see them, never store them on any server, and cannot recover them for you.'**
  String get riskDisclosureBody;

  /// No description provided for @riskDisclosureWarning.
  ///
  /// In en, this message translates to:
  /// **'If you lose your recovery phrase, there is no password reset and no support team that can get your funds back. You are solely responsible for keeping it safe.'**
  String get riskDisclosureWarning;

  /// No description provided for @riskDisclosureAccept.
  ///
  /// In en, this message translates to:
  /// **'I Understand, Continue'**
  String get riskDisclosureAccept;

  /// No description provided for @secretInfo.
  ///
  /// In en, this message translates to:
  /// **'In the next screen, you will see your secret phrase. It is a password to access your funds. It is crucial that you back it up and never share it with anyone.'**
  String get secretInfo;

  /// No description provided for @secretInfoHeader.
  ///
  /// In en, this message translates to:
  /// **'Safety First!'**
  String get secretInfoHeader;

  /// No description provided for @secretPhrase.
  ///
  /// In en, this message translates to:
  /// **'Secret phrase'**
  String get secretPhrase;

  /// No description provided for @verifyBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your backup'**
  String get verifyBackupTitle;

  /// No description provided for @verifyBackupInstruction.
  ///
  /// In en, this message translates to:
  /// **'Select the correct word for each position to confirm you\'ve saved your secret phrase.'**
  String get verifyBackupInstruction;

  /// No description provided for @verifyBackupWordPrompt.
  ///
  /// In en, this message translates to:
  /// **'What is word #{index}?'**
  String verifyBackupWordPrompt(int index);

  /// No description provided for @verifyBackupWrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'That\'s not quite right. Check your backup and try again.'**
  String get verifyBackupWrongAnswer;

  /// No description provided for @secretPhrase12Words.
  ///
  /// In en, this message translates to:
  /// **'12 words'**
  String get secretPhrase12Words;

  /// No description provided for @secretPhrase24Words.
  ///
  /// In en, this message translates to:
  /// **'24 words'**
  String get secretPhrase24Words;

  /// No description provided for @secretWarning.
  ///
  /// In en, this message translates to:
  /// **'If you lose your device or uninstall the application, you\'ll need your secret phrase to recover your funds!'**
  String get secretWarning;

  /// No description provided for @securityHeader.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityHeader;

  /// No description provided for @securitySettingsBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to access security settings'**
  String get securitySettingsBiometrics;

  /// No description provided for @securitySettingsPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to access security settings'**
  String get securitySettingsPin;

  /// No description provided for @seed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get seed;

  /// No description provided for @signMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign message'**
  String get signMessage;

  /// No description provided for @signMessageCopySignature.
  ///
  /// In en, this message translates to:
  /// **'Copy signature'**
  String get signMessageCopySignature;

  /// No description provided for @signMessageDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign a message with one of your wallet addresses'**
  String get signMessageDescription;

  /// No description provided for @signMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a message to sign'**
  String get signMessageHint;

  /// No description provided for @signMessageSignatureCopied.
  ///
  /// In en, this message translates to:
  /// **'Signature copied'**
  String get signMessageSignatureCopied;

  /// No description provided for @signMessageSigned.
  ///
  /// In en, this message translates to:
  /// **'Message signed'**
  String get signMessageSigned;

  /// No description provided for @signMessageTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message is too long'**
  String get signMessageTooLong;

  /// No description provided for @seedInvalid.
  ///
  /// In en, this message translates to:
  /// **'Seed is invalid'**
  String get seedInvalid;

  /// No description provided for @nodeUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach your node. Balances may be out of date.'**
  String get nodeUnreachable;

  /// No description provided for @nodeUnreachableRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get nodeUnreachableRetry;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @sendConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendConfirm;

  /// No description provided for @sendError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again'**
  String get sendError;

  /// No description provided for @sendNote.
  ///
  /// In en, this message translates to:
  /// **'NOTE'**
  String get sendNote;

  /// No description provided for @sendToAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get sendToAddressTitle;

  /// No description provided for @sendTxProgressDescription.
  ///
  /// In en, this message translates to:
  /// **'Please wait while the transaction is sent'**
  String get sendTxProgressDescription;

  /// No description provided for @sendTxProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Sending transaction'**
  String get sendTxProgressTitle;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sending;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @sentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to'**
  String get sentTo;

  /// No description provided for @setPassword.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get setPassword;

  /// No description provided for @setPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Wallet password has been set'**
  String get setPasswordSuccess;

  /// No description provided for @setWalletPassword.
  ///
  /// In en, this message translates to:
  /// **'Set wallet password'**
  String get setWalletPassword;

  /// No description provided for @settingsHeader.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsHeader;

  /// No description provided for @settingsTransfer.
  ///
  /// In en, this message translates to:
  /// **'Load from Paper Wallet'**
  String get settingsTransfer;

  /// No description provided for @setupFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get setupFailedMessage;

  /// No description provided for @shareHoosatMobile.
  ///
  /// In en, this message translates to:
  /// **'Share Hoosat Mobile'**
  String get shareHoosatMobile;

  /// No description provided for @shareHoosatMobileSubject.
  ///
  /// In en, this message translates to:
  /// **'Check out Hoosat Mobile Wallet'**
  String get shareHoosatMobileSubject;

  /// No description provided for @shareHoosatMobileText.
  ///
  /// In en, this message translates to:
  /// **'Check out Hoosat Mobile - Hoosat Mobile Wallet.\nWebsite - hoosatworld.net'**
  String get shareHoosatMobileText;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @tapToHide.
  ///
  /// In en, this message translates to:
  /// **'Tap to hide'**
  String get tapToHide;

  /// No description provided for @tapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to reveal'**
  String get tapToReveal;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get themeDark;

  /// No description provided for @themeHeader.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeHeader;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get themeLight;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Switch theme'**
  String get toggleTheme;

  /// No description provided for @thisWallet.
  ///
  /// In en, this message translates to:
  /// **'#This wallet'**
  String get thisWallet;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @toAddress.
  ///
  /// In en, this message translates to:
  /// **'To Address'**
  String get toAddress;

  /// No description provided for @tooManyFailedAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many failed unlock attempts.'**
  String get tooManyFailedAttempts;

  /// No description provided for @totalValue.
  ///
  /// In en, this message translates to:
  /// **'Total value'**
  String get totalValue;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @transactionsUppercase.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTIONS'**
  String get transactionsUppercase;

  /// No description provided for @transfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transfer;

  /// No description provided for @transferClose.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to close the window.'**
  String get transferClose;

  /// No description provided for @transferComplete.
  ///
  /// In en, this message translates to:
  /// **'{amount} HTN successfully transferred to your Hoosat Mobile Wallet.\n'**
  String transferComplete(String amount);

  /// No description provided for @transferConfirmInfo.
  ///
  /// In en, this message translates to:
  /// **'A wallet with a balance of {amount} HTN has been detected.'**
  String transferConfirmInfo(String amount);

  /// No description provided for @transferConfirmInfoSecond.
  ///
  /// In en, this message translates to:
  /// **'Tap confirm to transfer the funds.\n'**
  String get transferConfirmInfoSecond;

  /// No description provided for @transferConfirmInfoThird.
  ///
  /// In en, this message translates to:
  /// **'Transfer may take several seconds to complete.'**
  String get transferConfirmInfoThird;

  /// No description provided for @transferError.
  ///
  /// In en, this message translates to:
  /// **'An error has occurred during the transfer. Please try again later.'**
  String get transferError;

  /// No description provided for @transferHeader.
  ///
  /// In en, this message translates to:
  /// **'Transfer funds'**
  String get transferHeader;

  /// No description provided for @transferIntro.
  ///
  /// In en, this message translates to:
  /// **'This process will transfer the funds from a paper wallet to your Hoosat Mobile wallet.\n\nTap the \"{button}\" button to start.'**
  String transferIntro(String button);

  /// No description provided for @transferLoading.
  ///
  /// In en, this message translates to:
  /// **'Transferring'**
  String get transferLoading;

  /// No description provided for @transferManualHint.
  ///
  /// In en, this message translates to:
  /// **'Please enter the seed below.'**
  String get transferManualHint;

  /// No description provided for @transferNoFunds.
  ///
  /// In en, this message translates to:
  /// **'This seed does not have any HTN on it'**
  String get transferNoFunds;

  /// No description provided for @transferQrScanError.
  ///
  /// In en, this message translates to:
  /// **'This QR code does not contain a valid seed.'**
  String get transferQrScanError;

  /// No description provided for @transferQrScanHint.
  ///
  /// In en, this message translates to:
  /// **'Scan a Hoosat \nseed or private key'**
  String get transferQrScanHint;

  /// No description provided for @unconfirmed.
  ///
  /// In en, this message translates to:
  /// **'unconfirmed'**
  String get unconfirmed;

  /// No description provided for @notAccepted.
  ///
  /// In en, this message translates to:
  /// **'not accepted'**
  String get notAccepted;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'accepted'**
  String get accepted;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get unknown;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to unlock wallet'**
  String get unlockBiometrics;

  /// No description provided for @unlockPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to unlock wallet'**
  String get unlockPin;

  /// No description provided for @utxosUppercase.
  ///
  /// In en, this message translates to:
  /// **'UTXOs'**
  String get utxosUppercase;

  /// No description provided for @viewAddress.
  ///
  /// In en, this message translates to:
  /// **'View address'**
  String get viewAddress;

  /// No description provided for @viewTransaction.
  ///
  /// In en, this message translates to:
  /// **'View transaction'**
  String get viewTransaction;

  /// No description provided for @walletAddresses.
  ///
  /// In en, this message translates to:
  /// **'Wallet addresses'**
  String get walletAddresses;

  /// No description provided for @walletAddress.
  ///
  /// In en, this message translates to:
  /// **'Wallet address'**
  String get walletAddress;

  /// No description provided for @walletName.
  ///
  /// In en, this message translates to:
  /// **'Wallet name'**
  String get walletName;

  /// No description provided for @walletNameDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for your wallet'**
  String get walletNameDescription;

  /// No description provided for @walletNameHint.
  ///
  /// In en, this message translates to:
  /// **'Wallet name'**
  String get walletNameHint;

  /// No description provided for @walletSetupAddressDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Running address discovery'**
  String get walletSetupAddressDiscovery;

  /// No description provided for @walletSetupMessage.
  ///
  /// In en, this message translates to:
  /// **'Setting up wallet'**
  String get walletSetupMessage;

  /// No description provided for @walletsTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get walletsTitle;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome!\n\nThis is version {version} of Hoosat Mobile - the mobile wallet for Hoosat'**
  String welcomeMessage(String version);

  /// No description provided for @welcomeText.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Hoosat Mobile. To begin, you may create a new wallet or import an existing one.'**
  String get welcomeText;

  /// No description provided for @xMinutes.
  ///
  /// In en, this message translates to:
  /// **'After {minutes, plural, =1{1 minute} other{{minutes} minutes}}'**
  String xMinutes(int minutes);

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @yesButton.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesButton;

  /// No description provided for @yesUppercase.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get yesUppercase;

  /// No description provided for @nodeNotSyncedException.
  ///
  /// In en, this message translates to:
  /// **'Node is not synced'**
  String get nodeNotSyncedException;

  /// No description provided for @nodeNoUTXOIndexException.
  ///
  /// In en, this message translates to:
  /// **'Node does not have UTXO index'**
  String get nodeNoUTXOIndexException;

  /// No description provided for @nodeSecureConnection.
  ///
  /// In en, this message translates to:
  /// **'Secure connection'**
  String get nodeSecureConnection;

  /// No description provided for @hoosatUriInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid Hoosat URI'**
  String get hoosatUriInvalid;

  /// No description provided for @compoundUtxos.
  ///
  /// In en, this message translates to:
  /// **'Merge coins'**
  String get compoundUtxos;

  /// No description provided for @compoundRequired.
  ///
  /// In en, this message translates to:
  /// **'Consolidate small UTXOs'**
  String get compoundRequired;

  /// No description provided for @compoundRequiredDescription.
  ///
  /// In en, this message translates to:
  /// **'You have many small unspent outputs. Consolidating will merge them into fewer, larger UTXOs so future sends are faster and may require lower fees. This creates one or more transactions and will incur network fees.'**
  String get compoundRequiredDescription;

  /// No description provided for @compoundUtxosDescription.
  ///
  /// In en, this message translates to:
  /// **'Combine many small coins into fewer, larger ones'**
  String get compoundUtxosDescription;

  /// No description provided for @compoundUtxosConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Merge small coins?'**
  String get compoundUtxosConfirmation;

  /// No description provided for @compoundingUtxos.
  ///
  /// In en, this message translates to:
  /// **'Compounding transactions'**
  String get compoundingUtxos;

  /// No description provided for @compoundingMessage.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get compoundingMessage;

  /// No description provided for @compoundSuccess.
  ///
  /// In en, this message translates to:
  /// **'Compound successful'**
  String get compoundSuccess;

  /// No description provided for @compoundFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to compound transactions'**
  String get compoundFailure;

  /// No description provided for @fundsStillConfirmingTitle.
  ///
  /// In en, this message translates to:
  /// **'Funds still confirming'**
  String get fundsStillConfirmingTitle;

  /// No description provided for @fundsStillConfirmingBody.
  ///
  /// In en, this message translates to:
  /// **'Some funds on this account were received too recently to send yet -- the network requires a short maturity wait first, usually a few minutes. You can wait and try again, or send from a different account that has mature funds.'**
  String get fundsStillConfirmingBody;

  /// No description provided for @fundsStillConfirmingSwitchAccount.
  ///
  /// In en, this message translates to:
  /// **'Switch account'**
  String get fundsStillConfirmingSwitchAccount;

  /// No description provided for @compoundTooFewUtxos.
  ///
  /// In en, this message translates to:
  /// **'Nothing to compound: no single address has 2 or more UTXOs to merge (compounding only combines UTXOs within the same address, not across your whole wallet)'**
  String get compoundTooFewUtxos;

  /// No description provided for @moveToMain.
  ///
  /// In en, this message translates to:
  /// **'Gather onto Main'**
  String get moveToMain;

  /// No description provided for @moveToMainDescription.
  ///
  /// In en, this message translates to:
  /// **'Sweep every other address\'s balance into your main address'**
  String get moveToMainDescription;

  /// No description provided for @moveToMainConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Move everything to Main?'**
  String get moveToMainConfirmation;

  /// No description provided for @moveToMainConfirmationDescription.
  ///
  /// In en, this message translates to:
  /// **'This will move {amount} {symbol} from {count} other address(es) into your main address. This creates one or more transactions and will incur network fees.'**
  String moveToMainConfirmationDescription(
      String amount, String symbol, int count);

  /// No description provided for @moveToMainNothingToMove.
  ///
  /// In en, this message translates to:
  /// **'Every address\'s balance is already on Main'**
  String get moveToMainNothingToMove;

  /// No description provided for @movingToMain.
  ///
  /// In en, this message translates to:
  /// **'Gathering onto Main'**
  String get movingToMain;

  /// No description provided for @moveToMainSuccess.
  ///
  /// In en, this message translates to:
  /// **'Move to Main successful'**
  String get moveToMainSuccess;

  /// No description provided for @moveToMainFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to move to Main'**
  String get moveToMainFailure;

  /// No description provided for @moveToMainUppercased.
  ///
  /// In en, this message translates to:
  /// **'MOVE'**
  String get moveToMainUppercased;

  /// No description provided for @manageAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get manageAccounts;

  /// No description provided for @manageAccountsDescription.
  ///
  /// In en, this message translates to:
  /// **'Add and manage named addresses'**
  String get manageAccountsDescription;

  /// No description provided for @mainAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get mainAccountLabel;

  /// No description provided for @archiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveAction;

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @archivedAccountsHeader.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedAccountsHeader;

  /// No description provided for @noAdditionalAccountsYet.
  ///
  /// In en, this message translates to:
  /// **'No additional accounts yet'**
  String get noAdditionalAccountsYet;

  /// No description provided for @renameAccount.
  ///
  /// In en, this message translates to:
  /// **'Rename account'**
  String get renameAccount;

  /// No description provided for @accountLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountLabelHint;

  /// No description provided for @saveUppercased.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get saveUppercased;

  /// No description provided for @addUppercased.
  ///
  /// In en, this message translates to:
  /// **'ADD'**
  String get addUppercased;

  /// No description provided for @sendFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get sendFromLabel;

  /// No description provided for @sendFromAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get sendFromAny;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total balance'**
  String get totalBalance;

  /// No description provided for @homeSpendableNow.
  ///
  /// In en, this message translates to:
  /// **'Spendable now {spendable} · Still arriving {arriving} {symbol}'**
  String homeSpendableNow(String spendable, String arriving, String symbol);

  /// No description provided for @homeArrivingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coins still arriving are yours and can be spent soon.'**
  String get homeArrivingSoon;

  /// No description provided for @homeArrivingReadyIn.
  ///
  /// In en, this message translates to:
  /// **'The coins still arriving can be spent in {time}.'**
  String homeArrivingReadyIn(String time);

  /// No description provided for @sendSpendableRestIn.
  ///
  /// In en, this message translates to:
  /// **'Spendable now {amount}. The rest can be spent in {time}.'**
  String sendSpendableRestIn(String amount, String time);

  /// No description provided for @sendSpendableRestArriving.
  ///
  /// In en, this message translates to:
  /// **'Spendable now {amount}. The rest is still arriving.'**
  String sendSpendableRestArriving(String amount);

  /// No description provided for @txTagWaiting.
  ///
  /// In en, this message translates to:
  /// **'waiting to be accepted'**
  String get txTagWaiting;

  /// No description provided for @txTagStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'status unknown'**
  String get txTagStatusUnknown;

  /// No description provided for @txTagNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'not accepted'**
  String get txTagNotAccepted;

  /// No description provided for @txTagConfirmingOf.
  ///
  /// In en, this message translates to:
  /// **'confirming {n} / {total}'**
  String txTagConfirmingOf(String n, String total);

  /// No description provided for @submittedTo.
  ///
  /// In en, this message translates to:
  /// **'Submitted to'**
  String get submittedTo;

  /// No description provided for @testConnection.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get testConnection;

  /// No description provided for @accountsOtherWalletHeader.
  ///
  /// In en, this message translates to:
  /// **'Saved from another wallet (view only)'**
  String get accountsOtherWalletHeader;

  /// No description provided for @accountsOtherWalletNote.
  ///
  /// In en, this message translates to:
  /// **'This wallet cannot spend these, so they are not counted in its total. Open the wallet they belong to, to use them.'**
  String get accountsOtherWalletNote;

  /// No description provided for @noActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get noActivityTitle;

  /// No description provided for @txTypeSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get txTypeSent;

  /// No description provided for @txTypeReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get txTypeReceived;

  /// No description provided for @txTypeThisWallet.
  ///
  /// In en, this message translates to:
  /// **'Within wallet'**
  String get txTypeThisWallet;

  /// No description provided for @txTypeMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged coins'**
  String get txTypeMerged;

  /// No description provided for @noActivityMessage.
  ///
  /// In en, this message translates to:
  /// **'When you send or receive HTN, it shows up here.'**
  String get noActivityMessage;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @myAccounts.
  ///
  /// In en, this message translates to:
  /// **'My Accounts'**
  String get myAccounts;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hey, {walletName}'**
  String homeGreeting(String walletName);

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @maxSend.
  ///
  /// In en, this message translates to:
  /// **'Max send'**
  String get maxSend;

  /// No description provided for @compoundUppercased.
  ///
  /// In en, this message translates to:
  /// **'COMPOUND'**
  String get compoundUppercased;

  /// No description provided for @closeUppercased.
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get closeUppercased;

  /// No description provided for @scanMoreAddresses.
  ///
  /// In en, this message translates to:
  /// **'Scan for more addresses'**
  String get scanMoreAddresses;

  /// No description provided for @addressDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Address discovery'**
  String get addressDiscovery;

  /// No description provided for @scanningTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get scanningTitle;

  /// No description provided for @scanningDescription.
  ///
  /// In en, this message translates to:
  /// **'Scanning for new addresses...'**
  String get scanningDescription;

  /// No description provided for @scanMore.
  ///
  /// In en, this message translates to:
  /// **'SCAN MORE'**
  String get scanMore;

  /// No description provided for @scanFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Scan failed, please try again later'**
  String get scanFailedMessage;

  /// No description provided for @indexHeader.
  ///
  /// In en, this message translates to:
  /// **'Index'**
  String get indexHeader;

  /// No description provided for @currentIndex.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get currentIndex;

  /// No description provided for @scannedIndex.
  ///
  /// In en, this message translates to:
  /// **'Scanned'**
  String get scannedIndex;

  /// No description provided for @newIndex.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newIndex;

  /// No description provided for @addressFilterDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Address filter'**
  String get addressFilterDialogTitle;

  /// No description provided for @addressFilterDialogOptionAllAddresses.
  ///
  /// In en, this message translates to:
  /// **'View all addresses'**
  String get addressFilterDialogOptionAllAddresses;

  /// No description provided for @addressFilterDialogOptionNonZeroBalances.
  ///
  /// In en, this message translates to:
  /// **'View addresses with balance'**
  String get addressFilterDialogOptionNonZeroBalances;

  /// No description provided for @importOption24WordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import 24 word secret phrase'**
  String get importOption24WordsTitle;

  /// No description provided for @importOption24WordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Compatible with Cli Wallet and Ledger'**
  String get importOption24WordsDescription;

  /// No description provided for @importOption12WordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import 12 word secret phrase'**
  String get importOption12WordsTitle;

  /// No description provided for @importOption12WordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Compatible with Web Wallet and KDX'**
  String get importOption12WordsDescription;

  /// No description provided for @importOptionStandardWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Import standard wallet'**
  String get importOptionStandardWalletTitle;

  /// No description provided for @importOptionStandardWalletDescription.
  ///
  /// In en, this message translates to:
  /// **'Standard derivation 12 or 24 word wallets with optional BIP39 passphrase'**
  String get importOptionStandardWalletDescription;

  /// No description provided for @importOptionLegacyWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Import legacy wallet'**
  String get importOptionLegacyWalletTitle;

  /// No description provided for @importOptionLegacyWalletDescription.
  ///
  /// In en, this message translates to:
  /// **'Legacy derivation 12 word wallets compatible with legacy Web Wallet and KDX'**
  String get importOptionLegacyWalletDescription;

  /// No description provided for @importOptionKpubTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Watch Only Wallet'**
  String get importOptionKpubTitle;

  /// No description provided for @importOptionKpubDescription.
  ///
  /// In en, this message translates to:
  /// **'Monitor the balance and transactions of a wallet using an extended public key'**
  String get importOptionKpubDescription;

  /// No description provided for @importKpub.
  ///
  /// In en, this message translates to:
  /// **'Import Watch Only Wallet'**
  String get importKpub;

  /// No description provided for @importKpubHint.
  ///
  /// In en, this message translates to:
  /// **'Please enter your extended public key.'**
  String get importKpubHint;

  /// No description provided for @importKpubClipboardError.
  ///
  /// In en, this message translates to:
  /// **'Clipboard content is not a valid extended public key'**
  String get importKpubClipboardError;

  /// No description provided for @importKpubQrCodeError.
  ///
  /// In en, this message translates to:
  /// **'QR code does not contain a valid extended public key'**
  String get importKpubQrCodeError;

  /// No description provided for @importKpubInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check that your extended public key is entered correctly!'**
  String get importKpubInvalidMessage;

  /// No description provided for @receiveAddressListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Receive address list is empty'**
  String get receiveAddressListEmpty;

  /// No description provided for @changeAddressListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Change address list is empty'**
  String get changeAddressListEmpty;

  /// No description provided for @hintAddressListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Check address filter from the top right corner'**
  String get hintAddressListEmpty;

  /// No description provided for @invalidSecretPhrase.
  ///
  /// In en, this message translates to:
  /// **'Invalid secret phrase'**
  String get invalidSecretPhrase;

  /// No description provided for @invalidSecretPhraseDetails.
  ///
  /// In en, this message translates to:
  /// **'The Secret Phrase you entered has an invalid checksum.'**
  String get invalidSecretPhraseDetails;

  /// No description provided for @invalidSecretPhraseConfirmation.
  ///
  /// In en, this message translates to:
  /// **'I know what I\'m doing'**
  String get invalidSecretPhraseConfirmation;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// No description provided for @emailAction.
  ///
  /// In en, this message translates to:
  /// **'Email {email}'**
  String emailAction(String email);

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note:'**
  String get noteLabel;

  /// No description provided for @optionalLabel.
  ///
  /// In en, this message translates to:
  /// **'(Optional)'**
  String get optionalLabel;

  /// No description provided for @buyHoosatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Via Topper by Uphold'**
  String get buyHoosatSubtitle;

  /// No description provided for @buyHoosatTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy Hoosat'**
  String get buyHoosatTitle;

  /// No description provided for @buyHoosatMessage.
  ///
  /// In en, this message translates to:
  /// **'Buy \$HTN quickly & easily.'**
  String get buyHoosatMessage;

  /// No description provided for @buyHoosatMessageSecondary.
  ///
  /// In en, this message translates to:
  /// **'Service provided by Topper, Uphold\'s fiat-to-crypto onramp.'**
  String get buyHoosatMessageSecondary;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @aboutTopperTitle.
  ///
  /// In en, this message translates to:
  /// **'About Topper'**
  String get aboutTopperTitle;

  /// No description provided for @aboutTopperDescription.
  ///
  /// In en, this message translates to:
  /// **'Topper by Uphold is an easy to use fiat-to-crypto onramp that allows users to buy cryptocurencies using a credit/debit card or with a bank account.'**
  String get aboutTopperDescription;

  /// No description provided for @moreInfo.
  ///
  /// In en, this message translates to:
  /// **'More info'**
  String get moreInfo;

  /// No description provided for @selectAddress.
  ///
  /// In en, this message translates to:
  /// **'Select address'**
  String get selectAddress;

  /// No description provided for @kpubTitle.
  ///
  /// In en, this message translates to:
  /// **'Extended Public Key'**
  String get kpubTitle;

  /// No description provided for @kpubAuth.
  ///
  /// In en, this message translates to:
  /// **'View Extended Public Key'**
  String get kpubAuth;

  /// No description provided for @kpubDescription.
  ///
  /// In en, this message translates to:
  /// **'The extended public key can be used to import your wallet as a \'watch only\' wallet.'**
  String get kpubDescription;

  /// No description provided for @copyKpub.
  ///
  /// In en, this message translates to:
  /// **'Copy Kpub'**
  String get copyKpub;

  /// No description provided for @kpubCopied.
  ///
  /// In en, this message translates to:
  /// **'Extended Public Key Copied'**
  String get kpubCopied;

  /// No description provided for @kpubCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy Extended Public Key'**
  String get kpubCopyFailed;

  /// No description provided for @walletAddressesCopied.
  ///
  /// In en, this message translates to:
  /// **'Wallet {addressType} Addresses Copied to Clipboard'**
  String walletAddressesCopied(String addressType);

  /// No description provided for @walletAddressesCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to Copy Wallet {addressType} Addresses'**
  String walletAddressesCopyFailed(String addressType);

  /// No description provided for @txReport.
  ///
  /// In en, this message translates to:
  /// **'Transaction report'**
  String get txReport;

  /// No description provided for @txReportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get CSV file with transaction history'**
  String get txReportSubtitle;

  /// No description provided for @txReportDetails.
  ///
  /// In en, this message translates to:
  /// **'Generate a transaction report, in CSV format, that contains all the wallet\'s transaction history.'**
  String get txReportDetails;

  /// No description provided for @txReportOptionIgnoreCompound.
  ///
  /// In en, this message translates to:
  /// **'Ignore compound transactions'**
  String get txReportOptionIgnoreCompound;

  /// No description provided for @txReportOptionIgnoreSelfTxs.
  ///
  /// In en, this message translates to:
  /// **'Ignore transactions sent to self'**
  String get txReportOptionIgnoreSelfTxs;

  /// No description provided for @txReportOptionRefreshTxs.
  ///
  /// In en, this message translates to:
  /// **'Refresh transactions'**
  String get txReportOptionRefreshTxs;

  /// No description provided for @txReportGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get txReportGenerate;

  /// No description provided for @txReportStatusRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing transactions'**
  String get txReportStatusRefreshing;

  /// No description provided for @txReportStatusLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading transactions'**
  String get txReportStatusLoading;

  /// No description provided for @txReportStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Transaction report is ready!'**
  String get txReportStatusReady;

  /// No description provided for @txReportGetReport.
  ///
  /// In en, this message translates to:
  /// **'Get report'**
  String get txReportGetReport;

  /// No description provided for @txReportDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get txReportDate;

  /// No description provided for @txReportSentAmount.
  ///
  /// In en, this message translates to:
  /// **'Sent amount'**
  String get txReportSentAmount;

  /// No description provided for @txReportSentCurrency.
  ///
  /// In en, this message translates to:
  /// **'Sent currency'**
  String get txReportSentCurrency;

  /// No description provided for @txReportReceivedAmount.
  ///
  /// In en, this message translates to:
  /// **'Received amount'**
  String get txReportReceivedAmount;

  /// No description provided for @txReportReceivedCurrency.
  ///
  /// In en, this message translates to:
  /// **'Received currency'**
  String get txReportReceivedCurrency;

  /// No description provided for @txReportFeeAmount.
  ///
  /// In en, this message translates to:
  /// **'Fee amount'**
  String get txReportFeeAmount;

  /// No description provided for @txReportFeeCurrency.
  ///
  /// In en, this message translates to:
  /// **'Fee currency'**
  String get txReportFeeCurrency;

  /// No description provided for @txReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get txReportLabel;

  /// No description provided for @txReportDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get txReportDescription;

  /// No description provided for @txReportTxHash.
  ///
  /// In en, this message translates to:
  /// **'TxHash'**
  String get txReportTxHash;

  /// No description provided for @txReportNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get txReportNote;

  /// No description provided for @txReportLabelCost.
  ///
  /// In en, this message translates to:
  /// **'cost'**
  String get txReportLabelCost;

  /// No description provided for @txReportFeeForCompound.
  ///
  /// In en, this message translates to:
  /// **'Fee for compound transaction'**
  String get txReportFeeForCompound;

  /// No description provided for @txReportFeeForSelfSend.
  ///
  /// In en, this message translates to:
  /// **'Fee to send to own addresses'**
  String get txReportFeeForSelfSend;

  /// No description provided for @txReportError.
  ///
  /// In en, this message translates to:
  /// **'Error generating report'**
  String get txReportError;

  /// No description provided for @txReportNoTxs.
  ///
  /// In en, this message translates to:
  /// **'Found {numberOf} transactions.'**
  String txReportNoTxs(int numberOf);

  /// No description provided for @txReportNoLoadedTxs.
  ///
  /// In en, this message translates to:
  /// **'({loadedTxs} of {totalTxs})'**
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs);

  /// No description provided for @txFilterDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction filter'**
  String get txFilterDialogTitle;

  /// No description provided for @txFilterDialogOptionAllTxs.
  ///
  /// In en, this message translates to:
  /// **'Show all transactions'**
  String get txFilterDialogOptionAllTxs;

  /// No description provided for @txFilterDialogOptionHideNotAcceptedCoinbase.
  ///
  /// In en, this message translates to:
  /// **'Hide not accepted coinbase transactions'**
  String get txFilterDialogOptionHideNotAcceptedCoinbase;

  /// No description provided for @changeAddressModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change address behavior'**
  String get changeAddressModeTitle;

  /// No description provided for @changeAddressModeDescriptionKeepPerAddress.
  ///
  /// In en, this message translates to:
  /// **'Each address keeps its own balance, and the change stays put'**
  String get changeAddressModeDescriptionKeepPerAddress;

  /// No description provided for @changeAddressModeDescriptionPrivate.
  ///
  /// In en, this message translates to:
  /// **'A new address is used each time (private, balance spreads out)'**
  String get changeAddressModeDescriptionPrivate;

  /// No description provided for @changeAddressModeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Change address behavior'**
  String get changeAddressModeDialogTitle;

  /// No description provided for @changeAddressModeDialogOptionKeepPerAddress.
  ///
  /// In en, this message translates to:
  /// **'Keep balances on each address'**
  String get changeAddressModeDialogOptionKeepPerAddress;

  /// No description provided for @changeAddressModeDialogOptionPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get changeAddressModeDialogOptionPrivate;

  /// No description provided for @requestPasswordHeader.
  ///
  /// In en, this message translates to:
  /// **'Request password'**
  String get requestPasswordHeader;

  /// No description provided for @requestPasswordAtLaunch.
  ///
  /// In en, this message translates to:
  /// **'At Launch'**
  String get requestPasswordAtLaunch;

  /// No description provided for @requestPasswordWhenLocked.
  ///
  /// In en, this message translates to:
  /// **'When locked'**
  String get requestPasswordWhenLocked;

  /// No description provided for @requestPasswordWhenSigning.
  ///
  /// In en, this message translates to:
  /// **'When signing'**
  String get requestPasswordWhenSigning;

  /// No description provided for @importWalletAdvancedOptions.
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get importWalletAdvancedOptions;

  /// No description provided for @bip39Passphrase.
  ///
  /// In en, this message translates to:
  /// **'BIP39 passphrase'**
  String get bip39Passphrase;

  /// No description provided for @bip39PassphraseWarning.
  ///
  /// In en, this message translates to:
  /// **'NOTE: This is not a wallet password, different BIP39 passphrases will open different wallets.'**
  String get bip39PassphraseWarning;

  /// No description provided for @bip39PassphraseEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter passphrase'**
  String get bip39PassphraseEnter;

  /// No description provided for @bip39PassphraseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm passphrase'**
  String get bip39PassphraseConfirm;

  /// No description provided for @bip39PassphraseMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passphrases do not match!'**
  String get bip39PassphraseMismatch;

  /// No description provided for @bip39PassphraseNote.
  ///
  /// In en, this message translates to:
  /// **'Wallet with BIP39 passphrase.'**
  String get bip39PassphraseNote;

  /// No description provided for @feePriorityHint.
  ///
  /// In en, this message translates to:
  /// **'Enter priority fee'**
  String get feePriorityHint;

  /// No description provided for @feeBaseUppercase.
  ///
  /// In en, this message translates to:
  /// **'BASE FEE'**
  String get feeBaseUppercase;

  /// No description provided for @feePriorityUppsercase.
  ///
  /// In en, this message translates to:
  /// **'PRIORITY FEE'**
  String get feePriorityUppsercase;

  /// No description provided for @feeUpdateAddressError.
  ///
  /// In en, this message translates to:
  /// **'Failed to recognise destination address'**
  String get feeUpdateAddressError;

  /// No description provided for @feeUpdateRebuildError.
  ///
  /// In en, this message translates to:
  /// **'Failed to rebuild transaction'**
  String get feeUpdateRebuildError;

  /// No description provided for @feeUpdateRebuildError2.
  ///
  /// In en, this message translates to:
  /// **'Failed to rebuild transaction with new fee'**
  String get feeUpdateRebuildError2;

  /// No description provided for @feeUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update fee'**
  String get feeUpdateError;

  /// No description provided for @feeUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update fee'**
  String get feeUpdate;

  /// No description provided for @feeUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Updating fee'**
  String get feeUpdateTitle;

  /// No description provided for @feeSheetRecommendedPriority.
  ///
  /// In en, this message translates to:
  /// **'Recommended priority fees'**
  String get feeSheetRecommendedPriority;

  /// No description provided for @feeSheetPriorityFeeWarning.
  ///
  /// In en, this message translates to:
  /// **'New priority fee must be at least {amount} {symbol}'**
  String feeSheetPriorityFeeWarning(String amount, String symbol);

  /// No description provided for @txPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get txPending;

  /// No description provided for @txPendingMessage.
  ///
  /// In en, this message translates to:
  /// **'This transaction is pending'**
  String get txPendingMessage;

  /// No description provided for @txPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pending transaction'**
  String get txPendingTitle;

  /// No description provided for @txPendingContent.
  ///
  /// In en, this message translates to:
  /// **'There is a pending transactions in the mempool.'**
  String get txPendingContent;

  /// No description provided for @txPendingActionUpdateFee.
  ///
  /// In en, this message translates to:
  /// **'Update tx fee'**
  String get txPendingActionUpdateFee;

  /// No description provided for @txPendingActionRbf.
  ///
  /// In en, this message translates to:
  /// **'Replace by fee'**
  String get txPendingActionRbf;

  /// No description provided for @txInMempool.
  ///
  /// In en, this message translates to:
  /// **'in mempool'**
  String get txInMempool;

  /// No description provided for @utxoSelectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Select utxos'**
  String get utxoSelectionTitle;

  /// No description provided for @utxoSelectionHint.
  ///
  /// In en, this message translates to:
  /// **'Please select more UTXOs'**
  String get utxoSelectionHint;

  /// No description provided for @quantumSafeBadge.
  ///
  /// In en, this message translates to:
  /// **'Quantum-safe'**
  String get quantumSafeBadge;

  /// No description provided for @receiveQuantumNote.
  ///
  /// In en, this message translates to:
  /// **'This address has the extra layer of security. A few wallets and exchanges cannot send to it yet. If a payment will not go through, use a standard address instead.'**
  String get receiveQuantumNote;

  /// No description provided for @receiveUseStandard.
  ///
  /// In en, this message translates to:
  /// **'Use a standard address instead'**
  String get receiveUseStandard;

  /// No description provided for @receiveUseQuantum.
  ///
  /// In en, this message translates to:
  /// **'Use the quantum-safe address'**
  String get receiveUseQuantum;

  /// No description provided for @receiveStandardWarning.
  ///
  /// In en, this message translates to:
  /// **'A standard address works everywhere, but it does not have the extra layer of security. Coins received here stay on a standard address until you upgrade them.'**
  String get receiveStandardWarning;

  /// No description provided for @upgradeQuantumTitle.
  ///
  /// In en, this message translates to:
  /// **'Add extra security to your wallet'**
  String get upgradeQuantumTitle;

  /// No description provided for @upgradeQuantumCardText.
  ///
  /// In en, this message translates to:
  /// **'Give your coins an extra layer of security. One tap, and the app does the rest.'**
  String get upgradeQuantumCardText;

  /// No description provided for @upgradeQuantumButton.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgradeQuantumButton;

  /// No description provided for @upgradeQuantumContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get upgradeQuantumContinue;

  /// No description provided for @upgradeQuantumStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get upgradeQuantumStop;

  /// No description provided for @upgradeQuantumExplain.
  ///
  /// In en, this message translates to:
  /// **'Quantum-safe addresses add an extra layer of security to your coins. Upgrading moves your coins from your standard addresses to your own quantum-safe address. It is optional, and you stay in control of your coins the whole time.'**
  String get upgradeQuantumExplain;

  /// No description provided for @upgradeQuantumFee.
  ///
  /// In en, this message translates to:
  /// **'Each coin moved costs a small network fee (about 0.0001 {symbol}).'**
  String upgradeQuantumFee(String symbol);

  /// No description provided for @upgradeQuantumKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'This can take several minutes. Keep the app open.'**
  String get upgradeQuantumKeepOpen;

  /// No description provided for @upgradeQuantumStandardCoins.
  ///
  /// In en, this message translates to:
  /// **'{count} coins ({amount} {symbol}) on standard addresses'**
  String upgradeQuantumStandardCoins(
      String count, String amount, String symbol);

  /// No description provided for @upgradeQuantumSafeCoins.
  ///
  /// In en, this message translates to:
  /// **'{count} coins on your quantum-safe address'**
  String upgradeQuantumSafeCoins(String count);

  /// No description provided for @upgradeQuantumAllSafe.
  ///
  /// In en, this message translates to:
  /// **'All your coins have the extra layer of security.'**
  String get upgradeQuantumAllSafe;

  /// No description provided for @upgradeQuantumDone.
  ///
  /// In en, this message translates to:
  /// **'Done. Your coins now have the extra layer of security.'**
  String get upgradeQuantumDone;

  /// No description provided for @upgradeQuantumMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get upgradeQuantumMoreOptions;

  /// No description provided for @upgradeQuantumAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Upgrade only about this much (optional)'**
  String get upgradeQuantumAmountLabel;

  /// No description provided for @upgradeQuantumBlockedPassphrase.
  ///
  /// In en, this message translates to:
  /// **'This wallet uses an extra secret word (a passphrase), so the quantum-safe upgrade is not available for it: other Hoosat wallets would not be able to open those coins. Your coins are safe and the wallet works as before. To add the extra security, create a new wallet and send your coins to it.'**
  String get upgradeQuantumBlockedPassphrase;

  /// No description provided for @upgradeQuantumBlockedViewOnly.
  ///
  /// In en, this message translates to:
  /// **'This is a view-only wallet, so it cannot be upgraded.'**
  String get upgradeQuantumBlockedViewOnly;

  /// No description provided for @upgradeQuantumBlockedLegacy.
  ///
  /// In en, this message translates to:
  /// **'This older type of wallet cannot be upgraded. To add the extra security, create a new wallet and send your coins to it.'**
  String get upgradeQuantumBlockedLegacy;

  /// No description provided for @upgradeQuantumSetupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get your quantum-safe addresses ready. No coins have moved. Please check your connection and try again in a minute.'**
  String get upgradeQuantumSetupFailed;

  /// No description provided for @standardFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'Show standard addresses first'**
  String get standardFirstTitle;

  /// No description provided for @standardFirstOn.
  ///
  /// In en, this message translates to:
  /// **'On. Receive screens open on a standard address. Quantum-safe addresses stay available, and you can switch at any time.'**
  String get standardFirstOn;

  /// No description provided for @standardFirstOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Receive screens open on the quantum-safe address, with a switch to a standard one.'**
  String get standardFirstOff;

  /// No description provided for @upgradeQuantumNoDestination.
  ///
  /// In en, this message translates to:
  /// **'Could not find where to move your coins. No coins have moved. Please close this window and try again in a minute.'**
  String get upgradeQuantumNoDestination;

  /// No description provided for @upgradeQuantumProgress.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} coins left to move'**
  String upgradeQuantumProgress(String left, String total);

  /// No description provided for @walletSetupQuantum.
  ///
  /// In en, this message translates to:
  /// **'Setting up quantum-safe addresses…'**
  String get walletSetupQuantum;

  /// No description provided for @newStandardWalletAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced: create a standard wallet'**
  String get newStandardWalletAdvanced;

  /// No description provided for @newStandardWalletNote.
  ///
  /// In en, this message translates to:
  /// **'A standard wallet does not have the extra layer of security. You can upgrade it any time.'**
  String get newStandardWalletNote;

  /// No description provided for @upgradeQuantumAccountsNote.
  ///
  /// In en, this message translates to:
  /// **'Each of your accounts moves into a quantum-safe account with the same name.'**
  String get upgradeQuantumAccountsNote;

  /// No description provided for @upgradeQuantumChooseCoins.
  ///
  /// In en, this message translates to:
  /// **'Choose which coins to upgrade'**
  String get upgradeQuantumChooseCoins;

  /// No description provided for @upgradeQuantumCoinsChosen.
  ///
  /// In en, this message translates to:
  /// **'{count} coins chosen'**
  String upgradeQuantumCoinsChosen(String count);

  /// No description provided for @scopeMainStandard.
  ///
  /// In en, this message translates to:
  /// **'Main (standard)'**
  String get scopeMainStandard;

  /// No description provided for @scopeMainQuantum.
  ///
  /// In en, this message translates to:
  /// **'Main (quantum-safe)'**
  String get scopeMainQuantum;

  /// No description provided for @scopeAccountStandard.
  ///
  /// In en, this message translates to:
  /// **'{name} (standard)'**
  String scopeAccountStandard(String name);

  /// No description provided for @scopeAccountQuantum.
  ///
  /// In en, this message translates to:
  /// **'{name} (quantum-safe)'**
  String scopeAccountQuantum(String name);

  /// No description provided for @accountsTabQuantum.
  ///
  /// In en, this message translates to:
  /// **'Quantum-safe'**
  String get accountsTabQuantum;

  /// No description provided for @accountsTabStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get accountsTabStandard;

  /// No description provided for @accountsQuantumIntro.
  ///
  /// In en, this message translates to:
  /// **'These accounts have the extra layer of security (quantum-safe addresses).'**
  String get accountsQuantumIntro;

  /// No description provided for @accountsStandardIntro.
  ///
  /// In en, this message translates to:
  /// **'These accounts use standard addresses. You can upgrade them for an extra layer of security.'**
  String get accountsStandardIntro;

  /// No description provided for @accountsUpgradeStandard.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to quantum-safe'**
  String get accountsUpgradeStandard;

  /// No description provided for @accountsQuantumNotReady.
  ///
  /// In en, this message translates to:
  /// **'This wallet does not have its quantum-safe addresses yet.'**
  String get accountsQuantumNotReady;

  /// No description provided for @upgradeQuantumReadyNothing.
  ///
  /// In en, this message translates to:
  /// **'Your quantum-safe addresses are ready. There was nothing to move.'**
  String get upgradeQuantumReadyNothing;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'af',
        'ar',
        'bg',
        'bn',
        'ca',
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'eu',
        'fa',
        'fi',
        'fr',
        'he',
        'hi',
        'hu',
        'id',
        'it',
        'ja',
        'ka',
        'ko',
        'lv',
        'ms',
        'nl',
        'no',
        'pl',
        'pt',
        'ro',
        'ru',
        'sk',
        'sl',
        'sq',
        'sr',
        'sv',
        'te',
        'tl',
        'tr',
        'uk',
        'ur',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'ko':
      return AppLocalizationsKo();
    case 'lv':
      return AppLocalizationsLv();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'te':
      return AppLocalizationsTe();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
