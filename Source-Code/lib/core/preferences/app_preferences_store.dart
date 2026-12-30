import 'package:shared_preferences/shared_preferences.dart';

abstract interface class AppPreferencesStore {
  Future<String?> readLanguageCode();
  Future<void> writeLanguageCode(String languageCode);
  Future<bool> isOnboardingComplete();
  Future<void> markOnboardingComplete();
}

class SharedPreferencesAppPreferencesStore implements AppPreferencesStore {
  SharedPreferencesAppPreferencesStore({SharedPreferencesAsync? preferences})
      : _preferences = preferences ?? SharedPreferencesAsync();

  static const _languageKey = 'womenscope_language_code';
  static const _onboardingCompleteKey = 'womenscope_onboarding_complete';

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> readLanguageCode() => _preferences.getString(_languageKey);

  @override
  Future<void> writeLanguageCode(String languageCode) {
    return _preferences.setString(_languageKey, languageCode);
  }

  @override
  Future<bool> isOnboardingComplete() async {
    final isComplete = await _preferences.getBool(_onboardingCompleteKey);
    return isComplete ?? false;
  }

  @override
  Future<void> markOnboardingComplete() {
    return _preferences.setBool(_onboardingCompleteKey, true);
  }
}
