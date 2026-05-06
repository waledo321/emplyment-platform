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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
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

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Employment Platform'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Employment Platform'**
  String get welcomeMessage;

  /// No description provided for @openJobsLabel.
  ///
  /// In en, this message translates to:
  /// **'Open Jobs'**
  String get openJobsLabel;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Professional maintenance services for your home'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fast booking and trusted technicians in one place.'**
  String get heroSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a service'**
  String get searchHint;

  /// No description provided for @searchButton.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchButton;

  /// No description provided for @statClients.
  ///
  /// In en, this message translates to:
  /// **'Happy Clients'**
  String get statClients;

  /// No description provided for @statProjects.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get statProjects;

  /// No description provided for @statPartners.
  ///
  /// In en, this message translates to:
  /// **'Service Partners'**
  String get statPartners;

  /// No description provided for @statExperts.
  ///
  /// In en, this message translates to:
  /// **'Certified Experts'**
  String get statExperts;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse by Category'**
  String get categoriesTitle;

  /// No description provided for @categoryMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get categoryMaintenance;

  /// No description provided for @categoryElectrical.
  ///
  /// In en, this message translates to:
  /// **'Electrical'**
  String get categoryElectrical;

  /// No description provided for @categoryPlumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get categoryPlumbing;

  /// No description provided for @categoryPainting.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get categoryPainting;

  /// No description provided for @categoryCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get categoryCleaning;

  /// No description provided for @bestServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Best Services'**
  String get bestServicesTitle;

  /// No description provided for @badgeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get badgeFeatured;

  /// No description provided for @badgeMostRequested.
  ///
  /// In en, this message translates to:
  /// **'Most Requested'**
  String get badgeMostRequested;

  /// No description provided for @badgeNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get badgeNew;

  /// No description provided for @serviceAcRepair.
  ///
  /// In en, this message translates to:
  /// **'Air conditioner repair'**
  String get serviceAcRepair;

  /// No description provided for @serviceElectricMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Electrical maintenance'**
  String get serviceElectricMaintenance;

  /// No description provided for @servicePlumbingFixes.
  ///
  /// In en, this message translates to:
  /// **'Plumbing fixes'**
  String get servicePlumbingFixes;

  /// No description provided for @serviceGeneralCleaning.
  ///
  /// In en, this message translates to:
  /// **'General cleaning'**
  String get serviceGeneralCleaning;

  /// No description provided for @priceOne.
  ///
  /// In en, this message translates to:
  /// **'150 SAR'**
  String get priceOne;

  /// No description provided for @priceTwo.
  ///
  /// In en, this message translates to:
  /// **'180 SAR'**
  String get priceTwo;

  /// No description provided for @priceThree.
  ///
  /// In en, this message translates to:
  /// **'120 SAR'**
  String get priceThree;

  /// No description provided for @priceFour.
  ///
  /// In en, this message translates to:
  /// **'99 SAR'**
  String get priceFour;

  /// No description provided for @whyChooseUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Why choose our platform?'**
  String get whyChooseUsTitle;

  /// No description provided for @whyChooseUsLine1.
  ///
  /// In en, this message translates to:
  /// **'Verified providers with clear ratings.'**
  String get whyChooseUsLine1;

  /// No description provided for @whyChooseUsLine2.
  ///
  /// In en, this message translates to:
  /// **'Easy booking, secure payment, and live support.'**
  String get whyChooseUsLine2;

  /// No description provided for @whyChooseUsLine3.
  ///
  /// In en, this message translates to:
  /// **'Consistent service quality with transparent pricing.'**
  String get whyChooseUsLine3;

  /// No description provided for @howItWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorksTitle;

  /// No description provided for @stepSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Service'**
  String get stepSearchTitle;

  /// No description provided for @stepSearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the service and provider'**
  String get stepSearchSubtitle;

  /// No description provided for @stepBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Time'**
  String get stepBookTitle;

  /// No description provided for @stepBookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a suitable date and time'**
  String get stepBookSubtitle;

  /// No description provided for @stepDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get stepDoneTitle;

  /// No description provided for @stepDoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track and complete your request'**
  String get stepDoneSubtitle;

  /// No description provided for @ctaTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to book your first service?'**
  String get ctaTitle;

  /// No description provided for @ctaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join now and get premium offers.'**
  String get ctaSubtitle;

  /// No description provided for @ctaButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get ctaButton;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
