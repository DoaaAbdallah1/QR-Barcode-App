import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Code Studio'**
  String get appName;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'Ahmed Hassan'**
  String get userName;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'ID: 204815'**
  String get userId;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @qrCode.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get qrCode;

  /// No description provided for @barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcode;

  /// No description provided for @createCode.
  ///
  /// In en, this message translates to:
  /// **'Create a code'**
  String get createCode;

  /// No description provided for @event.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get event;

  /// No description provided for @url.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get url;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @wifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifi;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get text;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recent;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get noHistory;

  /// No description provided for @scanned.
  ///
  /// In en, this message translates to:
  /// **'Scanned'**
  String get scanned;

  /// No description provided for @generated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get generated;

  /// No description provided for @generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved to device'**
  String get saved;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a QR code or barcode'**
  String get scanHint;

  /// No description provided for @scanResult.
  ///
  /// In en, this message translates to:
  /// **'Scan result'**
  String get scanResult;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @invalidData.
  ///
  /// In en, this message translates to:
  /// **'This content can\'t be encoded in this format'**
  String get invalidData;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @promo1.
  ///
  /// In en, this message translates to:
  /// **'Create codes in seconds'**
  String get promo1;

  /// No description provided for @promo2.
  ///
  /// In en, this message translates to:
  /// **'Scan anything, anywhere'**
  String get promo2;

  /// No description provided for @promo3.
  ///
  /// In en, this message translates to:
  /// **'Share with one tap'**
  String get promo3;

  /// No description provided for @fEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Event title'**
  String get fEventTitle;

  /// No description provided for @fEventPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get fEventPlace;

  /// No description provided for @fEventStart.
  ///
  /// In en, this message translates to:
  /// **'Start (e.g. 20261224T180000)'**
  String get fEventStart;

  /// No description provided for @fUrl.
  ///
  /// In en, this message translates to:
  /// **'https://example.com'**
  String get fUrl;

  /// No description provided for @fPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get fPhone;

  /// No description provided for @fSsid.
  ///
  /// In en, this message translates to:
  /// **'Network name'**
  String get fSsid;

  /// No description provided for @fPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get fPassword;

  /// No description provided for @fText.
  ///
  /// In en, this message translates to:
  /// **'Your text'**
  String get fText;

  /// No description provided for @fLat.
  ///
  /// In en, this message translates to:
  /// **'Latitude (optional)'**
  String get fLat;

  /// No description provided for @fLng.
  ///
  /// In en, this message translates to:
  /// **'Longitude (optional)'**
  String get fLng;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get theme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @fStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date & time'**
  String get fStartDate;

  /// No description provided for @fEndDate.
  ///
  /// In en, this message translates to:
  /// **'End date & time (optional)'**
  String get fEndDate;

  /// No description provided for @fMapLink.
  ///
  /// In en, this message translates to:
  /// **'Google / Apple Maps link'**
  String get fMapLink;

  /// No description provided for @dContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get dContent;

  /// No description provided for @dCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get dCreated;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Code details'**
  String get details;

  /// No description provided for @palette.
  ///
  /// In en, this message translates to:
  /// **'Switch color style'**
  String get palette;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste link'**
  String get paste;

  /// No description provided for @openMaps.
  ///
  /// In en, this message translates to:
  /// **'Open Maps'**
  String get openMaps;

  /// No description provided for @tapToPick.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tapToPick;

  /// No description provided for @errRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the required fields'**
  String get errRequired;

  /// No description provided for @errUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid link, e.g. example.com'**
  String get errUrl;

  /// No description provided for @errPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get errPhone;

  /// No description provided for @errMap.
  ///
  /// In en, this message translates to:
  /// **'Paste a Google/Apple Maps link or enter valid coordinates'**
  String get errMap;

  /// No description provided for @errEnd.
  ///
  /// In en, this message translates to:
  /// **'End time must be after the start time'**
  String get errEnd;

  /// No description provided for @errStart.
  ///
  /// In en, this message translates to:
  /// **'Please pick a start date and time'**
  String get errStart;

  /// No description provided for @errSave.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image'**
  String get errSave;

  /// No description provided for @camDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is denied. Enable it from the app settings, then try again.'**
  String get camDenied;

  /// No description provided for @camError.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn\'t start. Please try again.'**
  String get camError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @camOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera is off'**
  String get camOffTitle;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
