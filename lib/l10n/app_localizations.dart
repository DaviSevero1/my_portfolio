import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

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
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Davi Severo Santana - Portfolio'**
  String get appTitle;

  /// No description provided for @navigationHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navigationHome;

  /// No description provided for @navigationAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get navigationAbout;

  /// No description provided for @navigationSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get navigationSkills;

  /// No description provided for @navigationProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get navigationProjects;

  /// No description provided for @navigationContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get navigationContact;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Mobile Software Engineer'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Flutter • React Native • Backend Integration'**
  String get heroSubtitle;

  /// No description provided for @heroDescription.
  ///
  /// In en, this message translates to:
  /// **'Experienced mobile developer specializing in large-scale applications, state management (BLoC/Provider/GetX), API integrations, and automated testing with Patrol/Jenkins.'**
  String get heroDescription;

  /// No description provided for @heroCurrentRole.
  ///
  /// In en, this message translates to:
  /// **'Currently at Serasa Experian'**
  String get heroCurrentRole;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'Who I Am'**
  String get aboutTitle;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'I\'m Davi Severo Santana, a passionate Mobile Software Engineer with expertise in Flutter development. I specialize in creating high-performance mobile applications that serve millions of users, implementing robust state management solutions, and ensuring quality through comprehensive testing strategies.'**
  String get aboutDescription;

  /// No description provided for @skillsTitle.
  ///
  /// In en, this message translates to:
  /// **'What I Do'**
  String get skillsTitle;

  /// No description provided for @skillsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Technologies and expertise'**
  String get skillsSubtitle;

  /// No description provided for @skillFlutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter Development'**
  String get skillFlutter;

  /// No description provided for @skillFlutterDesc.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform mobile apps with advanced state management'**
  String get skillFlutterDesc;

  /// No description provided for @skillReactNative.
  ///
  /// In en, this message translates to:
  /// **'React Native'**
  String get skillReactNative;

  /// No description provided for @skillReactNativeDesc.
  ///
  /// In en, this message translates to:
  /// **'Native mobile development for iOS and Android'**
  String get skillReactNativeDesc;

  /// No description provided for @skillBackend.
  ///
  /// In en, this message translates to:
  /// **'Backend Integration'**
  String get skillBackend;

  /// No description provided for @skillBackendDesc.
  ///
  /// In en, this message translates to:
  /// **'API integration, real-time data, and cloud services'**
  String get skillBackendDesc;

  /// No description provided for @skillTesting.
  ///
  /// In en, this message translates to:
  /// **'Automated Testing'**
  String get skillTesting;

  /// No description provided for @skillTestingDesc.
  ///
  /// In en, this message translates to:
  /// **'Unit, widget, and integration tests with Patrol'**
  String get skillTestingDesc;

  /// No description provided for @skillStateManagement.
  ///
  /// In en, this message translates to:
  /// **'State Management'**
  String get skillStateManagement;

  /// No description provided for @skillStateManagementDesc.
  ///
  /// In en, this message translates to:
  /// **'BLoC, Provider, GetX, and Redux patterns'**
  String get skillStateManagementDesc;

  /// No description provided for @skillCI.
  ///
  /// In en, this message translates to:
  /// **'CI/CD'**
  String get skillCI;

  /// No description provided for @skillCIDesc.
  ///
  /// In en, this message translates to:
  /// **'Jenkins, GitHub Actions, and automated deployment'**
  String get skillCIDesc;

  /// No description provided for @projectsTitle.
  ///
  /// In en, this message translates to:
  /// **'What I\'ve Built'**
  String get projectsTitle;

  /// No description provided for @projectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Featured projects and applications'**
  String get projectsSubtitle;

  /// No description provided for @projectFintech.
  ///
  /// In en, this message translates to:
  /// **'Fintech Application'**
  String get projectFintech;

  /// No description provided for @projectFintechDesc.
  ///
  /// In en, this message translates to:
  /// **'Large-scale financial application serving millions of users with complex state management and real-time data synchronization.'**
  String get projectFintechDesc;

  /// No description provided for @projectEcommerce.
  ///
  /// In en, this message translates to:
  /// **'E-commerce Platform'**
  String get projectEcommerce;

  /// No description provided for @projectEcommerceDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete shopping experience with payment integration, inventory management, and advanced search functionality.'**
  String get projectEcommerceDesc;

  /// No description provided for @projectHealthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare Solution'**
  String get projectHealthcare;

  /// No description provided for @projectHealthcareDesc.
  ///
  /// In en, this message translates to:
  /// **'Medical appointment system with telemedicine features, patient records, and prescription management.'**
  String get projectHealthcareDesc;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Connect'**
  String get contactTitle;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Available for new opportunities'**
  String get contactSubtitle;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactEmail;

  /// No description provided for @contactLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get contactLinkedIn;

  /// No description provided for @contactGitHub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get contactGitHub;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get toggleTheme;

  /// No description provided for @toggleLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get toggleLanguage;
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
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
