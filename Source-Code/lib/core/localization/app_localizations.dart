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
  String get authSignInTitle => _copy.authSignInTitle;
  String get authSignUpTitle => _copy.authSignUpTitle;
  String get authRecoveryTitle => _copy.authRecoveryTitle;
  String get authEmail => _copy.authEmail;
  String get authPassword => _copy.authPassword;
  String get authConfirmPassword => _copy.authConfirmPassword;
  String get authSignIn => _copy.authSignIn;
  String get authCreateAccount => _copy.authCreateAccount;
  String get authSendReset => _copy.authSendReset;
  String get authForgotPassword => _copy.authForgotPassword;
  String get authNeedAccount => _copy.authNeedAccount;
  String get authHaveAccount => _copy.authHaveAccount;
  String get authBackToSignIn => _copy.authBackToSignIn;
  String get authGuestNotice => _copy.authGuestNotice;
  String get authUnavailableTitle => _copy.authUnavailableTitle;
  String get authUnavailableDescription => _copy.authUnavailableDescription;
  String get authResetSent => _copy.authResetSent;
  String get authInvalidEmail => _copy.authInvalidEmail;
  String get authPasswordRequired => _copy.authPasswordRequired;
  String get authPasswordRules => _copy.authPasswordRules;
  String get authPasswordMismatch => _copy.authPasswordMismatch;
  String get authInvalidCredentials => _copy.authInvalidCredentials;
  String get authTooManyRequests => _copy.authTooManyRequests;
  String get authNetworkError => _copy.authNetworkError;
  String get authWeakPassword => _copy.authWeakPassword;
  String get authGenericError => _copy.authGenericError;
  String get authGuestTitle => _copy.authGuestTitle;
  String get authContinueGuest => _copy.authContinueGuest;
  String get authAccountNotice => _copy.authAccountNotice;
  String get authCreateProfile => _copy.authCreateProfile;
  String get authSignOut => _copy.authSignOut;
  String get authWorking => _copy.authWorking;
  String get authPasswordVisible => _copy.authPasswordVisible;
  String get authPasswordHidden => _copy.authPasswordHidden;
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
    required this.authSignInTitle,
    required this.authSignUpTitle,
    required this.authRecoveryTitle,
    required this.authEmail,
    required this.authPassword,
    required this.authConfirmPassword,
    required this.authSignIn,
    required this.authCreateAccount,
    required this.authSendReset,
    required this.authForgotPassword,
    required this.authNeedAccount,
    required this.authHaveAccount,
    required this.authBackToSignIn,
    required this.authGuestNotice,
    required this.authUnavailableTitle,
    required this.authUnavailableDescription,
    required this.authResetSent,
    required this.authInvalidEmail,
    required this.authPasswordRequired,
    required this.authPasswordRules,
    required this.authPasswordMismatch,
    required this.authInvalidCredentials,
    required this.authTooManyRequests,
    required this.authNetworkError,
    required this.authWeakPassword,
    required this.authGenericError,
    required this.authGuestTitle,
    required this.authContinueGuest,
    required this.authAccountNotice,
    required this.authCreateProfile,
    required this.authSignOut,
    required this.authWorking,
    required this.authPasswordVisible,
    required this.authPasswordHidden,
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
  final String authSignInTitle;
  final String authSignUpTitle;
  final String authRecoveryTitle;
  final String authEmail;
  final String authPassword;
  final String authConfirmPassword;
  final String authSignIn;
  final String authCreateAccount;
  final String authSendReset;
  final String authForgotPassword;
  final String authNeedAccount;
  final String authHaveAccount;
  final String authBackToSignIn;
  final String authGuestNotice;
  final String authUnavailableTitle;
  final String authUnavailableDescription;
  final String authResetSent;
  final String authInvalidEmail;
  final String authPasswordRequired;
  final String authPasswordRules;
  final String authPasswordMismatch;
  final String authInvalidCredentials;
  final String authTooManyRequests;
  final String authNetworkError;
  final String authWeakPassword;
  final String authGenericError;
  final String authGuestTitle;
  final String authContinueGuest;
  final String authAccountNotice;
  final String authCreateProfile;
  final String authSignOut;
  final String authWorking;
  final String authPasswordVisible;
  final String authPasswordHidden;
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
  authSignInTitle: 'Welcome back',
  authSignUpTitle: 'Create your account',
  authRecoveryTitle: 'Reset your password',
  authEmail: 'Email address',
  authPassword: 'Password',
  authConfirmPassword: 'Confirm password',
  authSignIn: 'Sign in',
  authCreateAccount: 'Create account',
  authSendReset: 'Send reset link',
  authForgotPassword: 'Forgot password?',
  authNeedAccount: 'New to WomenScope? Create an account',
  authHaveAccount: 'Already have an account? Sign in',
  authBackToSignIn: 'Back to sign in',
  authGuestNotice:
      'You can continue as a guest. Public legal information does not '
      'require an account or personal details.',
  authUnavailableTitle: 'Accounts are not set up yet',
  authUnavailableDescription:
      'Account services are temporarily unavailable. You can still browse '
      'public legal information as a guest without sharing personal details.',
  authResetSent:
      'If an account matches this email, a password reset link will be sent.',
  authInvalidEmail: 'Enter a valid email address.',
  authPasswordRequired: 'Enter your password.',
  authPasswordRules:
      'Use at least 8 characters with an uppercase letter, a lowercase '
      'letter, and a number.',
  authPasswordMismatch: 'The passwords do not match.',
  authInvalidCredentials: 'Email or password is incorrect.',
  authTooManyRequests: 'Too many attempts. Please wait and try again.',
  authNetworkError: 'Check your connection and try again.',
  authWeakPassword: 'Choose a stronger password.',
  authGenericError: 'We could not complete that request. Please try again.',
  authGuestTitle: 'Browsing as a guest',
  authContinueGuest: 'Continue as a guest',
  authAccountNotice:
      'Your account is signed in. Public information remains available.',
  authCreateProfile: 'Sign in or create an account',
  authSignOut: 'Sign out',
  authWorking: 'Please wait…',
  authPasswordVisible: 'Hide password',
  authPasswordHidden: 'Show password',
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
  authSignInTitle: 'மீண்டும் வரவேற்கிறோம்',
  authSignUpTitle: 'கணக்கை உருவாக்குங்கள்',
  authRecoveryTitle: 'கடவுச்சொல்லை மீட்டமைக்கவும்',
  authEmail: 'மின்னஞ்சல் முகவரி',
  authPassword: 'கடவுச்சொல்',
  authConfirmPassword: 'கடவுச்சொல்லை உறுதிப்படுத்தவும்',
  authSignIn: 'உள்நுழையுங்கள்',
  authCreateAccount: 'கணக்கை உருவாக்குங்கள்',
  authSendReset: 'மீட்டமைப்பு இணைப்பை அனுப்பவும்',
  authForgotPassword: 'கடவுச்சொல்லை மறந்துவிட்டீர்களா?',
  authNeedAccount: 'WomenScope-க்கு புதியவரா? கணக்கை உருவாக்குங்கள்',
  authHaveAccount: 'ஏற்கனவே கணக்கு உள்ளதா? உள்நுழையுங்கள்',
  authBackToSignIn: 'உள்நுழைவுக்குத் திரும்பவும்',
  authGuestNotice:
      'விருந்தினராகத் தொடரலாம். பொது சட்டத் தகவல்களைப் பார்க்க கணக்கோ '
      'தனிப்பட்ட விவரங்களோ தேவையில்லை.',
  authUnavailableTitle: 'கணக்கு சேவை இன்னும் அமைக்கப்படவில்லை',
  authUnavailableDescription:
      'கணக்கு சேவை தற்காலிகமாக கிடைக்கவில்லை. தனிப்பட்ட விவரங்களைப் '
      'பகிராமல் விருந்தினராகப் பொது சட்டத் தகவல்களைப் பார்க்கலாம்.',
  authResetSent:
      'இந்த மின்னஞ்சலுடன் கணக்கு இருந்தால், கடவுச்சொல் மீட்டமைப்பு '
      'இணைப்பு அனுப்பப்படும்.',
  authInvalidEmail: 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.',
  authPasswordRequired: 'கடவுச்சொல்லை உள்ளிடவும்.',
  authPasswordRules:
      'குறைந்தது 8 எழுத்துகள், ஒரு பெரிய எழுத்து, ஒரு சிறிய எழுத்து, '
      'ஒரு எண் ஆகியவற்றைப் பயன்படுத்தவும்.',
  authPasswordMismatch: 'கடவுச்சொற்கள் பொருந்தவில்லை.',
  authInvalidCredentials: 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறானது.',
  authTooManyRequests:
      'பல முயற்சிகள். சிறிது நேரம் கழித்து மீண்டும் முயற்சிக்கவும்.',
  authNetworkError: 'இணைய இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.',
  authWeakPassword: 'வலுவான கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்.',
  authGenericError: 'கோரிக்கையை முடிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.',
  authGuestTitle: 'விருந்தினராகப் பார்க்கிறீர்கள்',
  authContinueGuest: 'விருந்தினராகத் தொடரவும்',
  authAccountNotice:
      'உங்கள் கணக்கில் உள்நுழைந்துள்ளீர்கள். '
      'பொது தகவல்களைத் தொடர்ந்து பார்க்கலாம்.',
  authCreateProfile: 'உள்நுழையுங்கள் அல்லது கணக்கை உருவாக்குங்கள்',
  authSignOut: 'வெளியேறுங்கள்',
  authWorking: 'தயவுசெய்து காத்திருக்கவும்…',
  authPasswordVisible: 'கடவுச்சொல்லை மறைக்கவும்',
  authPasswordHidden: 'கடவுச்சொல்லைக் காட்டவும்',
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
