import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

enum AppLanguage {
  english('en'),
  tamil('ta');

  const AppLanguage(this.languageCode);

  final String languageCode;

  Locale get locale => Locale(languageCode);

  static AppLanguage? fromCode(String code) {
    for (final language in values) {
      if (language.languageCode == code) return language;
    }
    return null;
  }
}

class OnboardingCopy {
  const OnboardingCopy({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class AppLocalizations {
  const AppLocalizations(this.language);

  final AppLanguage language;

  static const supportedLocales = [
    Locale('en'),
    Locale('ta'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    assert(localizations != null, 'AppLocalizations are not available.');
    return localizations!;
  }

  _LocalizedCopy get _copy =>
      language == AppLanguage.tamil ? _tamilCopy : _englishCopy;

  String get appName => 'WomenScope';
  String get splashTagline => _copy.splashTagline;
  String get chooseLanguage => _copy.chooseLanguage;
  String get englishLanguage => 'English';
  String get tamilLanguage => 'தமிழ்';
  String get next => _copy.next;
  String get back => _copy.back;
  String get skip => _copy.skip;
  String get getStarted => _copy.getStarted;
  String get settings => _copy.settings;
  String get language => _copy.language;
  String get languageDescription => _copy.languageDescription;
  String get languagePersistenceWarning => _copy.languagePersistenceWarning;
  String get languageSaveError => _copy.languageSaveError;
  String get saveLanguage => _copy.saveLanguage;
  String get onboardingSaveError => _copy.onboardingSaveError;
  String get homeEyebrow => _copy.homeEyebrow;
  String get homeTitle => _copy.homeTitle;
  String get homeDescription => _copy.homeDescription;
  String get homeCardTitle => _copy.homeCardTitle;
  String get homeCardDescription => _copy.homeCardDescription;
  List<OnboardingCopy> get onboardingPages => _copy.onboardingPages;

  String onboardingStep(int current, int total) {
    return language == AppLanguage.tamil
        ? 'படி $current / $total'
        : 'Step $current of $total';
  }
}

class _LocalizedCopy {
  const _LocalizedCopy({
    required this.splashTagline,
    required this.chooseLanguage,
    required this.next,
    required this.back,
    required this.skip,
    required this.getStarted,
    required this.settings,
    required this.language,
    required this.languageDescription,
    required this.languagePersistenceWarning,
    required this.languageSaveError,
    required this.saveLanguage,
    required this.onboardingSaveError,
    required this.homeEyebrow,
    required this.homeTitle,
    required this.homeDescription,
    required this.homeCardTitle,
    required this.homeCardDescription,
    required this.onboardingPages,
  });

  final String splashTagline;
  final String chooseLanguage;
  final String next;
  final String back;
  final String skip;
  final String getStarted;
  final String settings;
  final String language;
  final String languageDescription;
  final String languagePersistenceWarning;
  final String languageSaveError;
  final String saveLanguage;
  final String onboardingSaveError;
  final String homeEyebrow;
  final String homeTitle;
  final String homeDescription;
  final String homeCardTitle;
  final String homeCardDescription;
  final List<OnboardingCopy> onboardingPages;
}

const _englishCopy = _LocalizedCopy(
  splashTagline: 'Know Your Rights.\nUnderstand Your Power',
  chooseLanguage: 'Choose your language',
  next: 'Next',
  back: 'Back',
  skip: 'Skip',
  getStarted: 'Get started',
  settings: 'Settings',
  language: 'Language',
  languageDescription: 'Choose the language used throughout WomenScope.',
  languagePersistenceWarning:
      'Your language preference could not be saved or restored. Please retry.',
  languageSaveError:
      'Your language changed, but it could not be saved for next time.',
  saveLanguage: 'Save this language',
  onboardingSaveError:
      'We could not save that onboarding is complete. '
      'It may appear again next time.',
  homeEyebrow: 'RIGHTS, RESOURCES, AND SUPPORT',
  homeTitle: 'A clearer view of your rights.',
  homeDescription:
      'A thoughtful place to understand your rights and '
      'explore your next steps.',
  homeCardTitle: 'Your next step, at your pace',
  homeCardDescription:
      'Clear, helpful information and resources will live here.',
  onboardingPages: [
    OnboardingCopy(
      icon: Icons.gavel_rounded,
      title: 'Know your rights',
      description:
          'Start with clear, easy-to-follow introductions to your legal rights '
          'and the options available to you.',
    ),
    OnboardingCopy(
      icon: Icons.auto_stories_rounded,
      title: 'Learn at your pace',
      description:
          'Explore short guides and learning materials, one step at a time.',
    ),
    OnboardingCopy(
      icon: Icons.support_agent_rounded,
      title: 'Find support',
      description:
          'Discover support resources and practical next steps '
          'when you need them.',
    ),
    OnboardingCopy(
      icon: Icons.lock_outline_rounded,
      title: 'Your privacy matters',
      description:
          'You choose what to share. We will explain how information is used '
          'before you provide it.',
    ),
  ],
);

const _tamilCopy = _LocalizedCopy(
  splashTagline: 'உங்கள் உரிமைகளை அறியுங்கள்.\nஉங்கள் வலிமையை உணருங்கள்',
  chooseLanguage: 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்',
  next: 'அடுத்து',
  back: 'பின்செல்',
  skip: 'தவிர்',
  getStarted: 'தொடங்குங்கள்',
  settings: 'அமைப்புகள்',
  language: 'மொழி',
  languageDescription:
      'WomenScope முழுவதும் பயன்படுத்தப்படும் மொழியைத் தேர்ந்தெடுக்கவும்.',
  languagePersistenceWarning:
      'உங்கள் மொழி விருப்பத்தைச் சேமிக்கவோ மீட்டெடுக்கவோ முடியவில்லை. '
      'மீண்டும் முயற்சிக்கவும்.',
  languageSaveError:
      'மொழி மாற்றப்பட்டது; ஆனால் அடுத்த முறை பயன்படுத்த சேமிக்க முடியவில்லை.',
  saveLanguage: 'இந்த மொழியைச் சேமிக்கவும்',
  onboardingSaveError:
      'அறிமுகம் முடிந்ததைச் சேமிக்க முடியவில்லை. '
      'அடுத்த முறை இது மீண்டும் தோன்றலாம்.',
  homeEyebrow: 'உரிமைகள், வளங்கள் மற்றும் ஆதரவு',
  homeTitle: 'உங்கள் உரிமைகளைத் தெளிவாக அறியுங்கள்.',
  homeDescription:
      'உங்கள் உரிமைகளைப் புரிந்துகொண்டு அடுத்த படிகளை ஆராய்வதற்கான ஓர் இடம்.',
  homeCardTitle: 'உங்கள் வேகத்தில் அடுத்த படி',
  homeCardDescription:
      'தெளிவான தகவல்களும் பயனுள்ள வளங்களும் இங்கே கிடைக்கும்.',
  onboardingPages: [
    OnboardingCopy(
      icon: Icons.gavel_rounded,
      title: 'உங்கள் உரிமைகளை அறியுங்கள்',
      description:
          'உங்கள் சட்ட உரிமைகள் மற்றும் உங்களுக்குள்ள விருப்பங்களை '
          'எளிய மொழியில் அறிந்து தொடங்குங்கள்.',
    ),
    OnboardingCopy(
      icon: Icons.auto_stories_rounded,
      title: 'உங்கள் விருப்பமான வேகத்தில் கற்றுக்கொள்ளுங்கள்',
      description:
          'சுருக்கமான வழிகாட்டிகளையும் கற்றல் வளங்களையும் '
          'ஒவ்வொன்றாகப் பாருங்கள்.',
    ),
    OnboardingCopy(
      icon: Icons.support_agent_rounded,
      title: 'ஆதரவைத் தேடுங்கள்',
      description:
          'உங்களுக்குத் தேவைப்படும் போது ஆதரவு வளங்களையும் '
          'அடுத்த நடைமுறைப் படிகளையும் கண்டறியுங்கள்.',
    ),
    OnboardingCopy(
      icon: Icons.lock_outline_rounded,
      title: 'உங்கள் தனியுரிமை முக்கியம்',
      description:
          'எதைப் பகிர்வது என்பதை நீங்களே தேர்ந்தெடுக்கலாம். தகவலை வழங்குவதற்கு '
          'முன் அது எவ்வாறு பயன்படுத்தப்படும் என்பதை நாங்கள் விளக்குவோம்.',
    ),
  ],
);

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLanguage.values
          .any((language) => language.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    final language = AppLanguage.fromCode(locale.languageCode);
    if (language == null) {
      throw FormatException('Unsupported language: ${locale.languageCode}');
    }
    return SynchronousFuture(AppLocalizations(language));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
