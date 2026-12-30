import 'dart:async';

import 'package:flutter/material.dart';

import '../core/localization/app_localizations.dart';
import '../core/localization/language_controller.dart';
import '../core/preferences/app_preferences_store.dart';
import '../core/theme/app_theme.dart';
import '../features/authentication/application/auth_controller.dart';
import '../features/authentication/data/firebase_auth_repository.dart';
import '../features/authentication/domain/auth_repository.dart';
import '../features/splash/presentation/splash_screen.dart';

class WomenScopeApp extends StatefulWidget {
  const WomenScopeApp({
    super.key,
    this.preferencesStore,
    this.authRepository,
  });

  final AppPreferencesStore? preferencesStore;
  final AuthRepository? authRepository;

  @override
  State<WomenScopeApp> createState() => _WomenScopeAppState();
}

class _WomenScopeAppState extends State<WomenScopeApp> {
  late final AppPreferencesStore _preferencesStore;
  late final LanguageController _languageController;
  late final AuthController _authController;

  @override
  void initState() {
    super.initState();
    _preferencesStore = widget.preferencesStore ??
        SharedPreferencesAppPreferencesStore();
    _languageController = LanguageController(
      store: _preferencesStore,
    );
    _authController = AuthController(
      repository: widget.authRepository ?? FirebaseAuthRepository(),
    );
    unawaited(_languageController.restore());
    unawaited(_authController.initialize());
  }

  @override
  void dispose() {
    _languageController.dispose();
    _authController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _languageController,
      builder: (_, child) {
        return MaterialApp(
          title: 'WomenScope',
          onGenerateTitle: (context) => AppLocalizations.of(context).appName,
          locale: _languageController.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          builder: (_, child) {
            return AuthControllerScope(
              controller: _authController,
              child: LanguageControllerScope(
                controller: _languageController,
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          home: SplashScreen(
            isOnboardingComplete: _readOnboardingComplete,
            onOnboardingComplete: _preferencesStore.markOnboardingComplete,
          ),
        );
      },
    );
  }

  Future<bool> _readOnboardingComplete() async {
    try {
      return await _preferencesStore.isOnboardingComplete();
    } on Exception catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'WomenScope',
          context: ErrorDescription('while restoring onboarding status'),
        ),
      );
      return false;
    }
  }
}
