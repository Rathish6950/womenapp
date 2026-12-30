import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/app/women_scope_app.dart';
import 'package:womenscope/core/branding/women_scope_logo.dart';
import 'package:womenscope/core/localization/app_localizations.dart';
import 'package:womenscope/core/localization/language_controller.dart';
import 'package:womenscope/core/preferences/app_preferences_store.dart';
import 'package:womenscope/features/home/presentation/home_page.dart';
import 'package:womenscope/features/settings/presentation/settings_page.dart';
import 'package:womenscope/features/splash/presentation/splash_screen.dart';

import '../lib/features/authentication/application/auth_controller.dart';
import '../lib/features/authentication/domain/auth_repository.dart';
import '../lib/features/onboarding/presentation/onboarding_page.dart';

void main() {
  testWidgets('shows the branded English splash screen', (tester) async {
    await tester.pumpWidget(
      WomenScopeApp(
        preferencesStore: _MemoryAppPreferencesStore(),
        authRepository: _MemoryAuthRepository(),
      ),
    );
    await tester.pump();

    expect(find.byType(WomenScopeLogo), findsOneWidget);
    expect(
      find.text('Know Your Rights.\nUnderstand Your Power'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('restores the saved language on startup', (tester) async {
    final store = _MemoryAppPreferencesStore()..languageCode = 'ta';

    await tester.pumpWidget(
      WomenScopeApp(
        preferencesStore: store,
        authRepository: _MemoryAuthRepository(),
      ),
    );
    await tester.pump();

    expect(
      find.text('உங்கள் உரிமைகளை அறியுங்கள்.\nஉங்கள் வலிமையை உணருங்கள்'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('returns to home after onboarding is complete', (tester) async {
    final store = _MemoryAppPreferencesStore()..onboardingCompleted = true;

    await tester.pumpWidget(
      WomenScopeApp(
        preferencesStore: store,
        authRepository: _MemoryAuthRepository(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(OnboardingPage), findsNothing);
  });

  testWidgets('moves from splash into onboarding', (tester) async {
    await tester.pumpWidget(
      WomenScopeApp(
        preferencesStore: _MemoryAppPreferencesStore(),
        authRepository: _MemoryAuthRepository(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 499));
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.text('Know your rights'), findsOneWidget);
  });

  testWidgets('onboarding introduces all four topics before home', (
    tester,
  ) async {
    final store = _MemoryAppPreferencesStore();
    await _pumpLocalizedPage(
      tester,
      OnboardingPage(onCompleted: store.markOnboardingComplete),
      store: store,
    );

    expect(find.text('Know your rights'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Learn at your pace'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Find support'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Your privacy matters'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(store.onboardingCompleted, isTrue);
  });

  testWidgets('skip completes onboarding and continues to home', (
    tester,
  ) async {
    final store = _MemoryAppPreferencesStore();
    await _pumpLocalizedPage(
      tester,
      OnboardingPage(onCompleted: store.markOnboardingComplete),
      store: store,
    );

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(store.onboardingCompleted, isTrue);
  });

  testWidgets('onboarding language selection applies and persists Tamil', (
    tester,
  ) async {
    final store = _MemoryAppPreferencesStore();
    await _pumpLocalizedPage(
      tester,
      OnboardingPage(onCompleted: store.markOnboardingComplete),
      store: store,
    );

    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(find.text('உங்கள் உரிமைகளை அறியுங்கள்'), findsOneWidget);
    expect(store.languageCode, 'ta');
  });

  testWidgets('language can be changed later from settings', (tester) async {
    final store = _MemoryAppPreferencesStore()..languageCode = 'ta';
    await _pumpLocalizedPage(tester, const HomePage(), store: store);

    await tester.tap(find.byTooltip('அமைப்புகள்'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsPage), findsOneWidget);
    expect(find.text('அமைப்புகள்'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(store.languageCode, 'en');
  });

  testWidgets('guest can reach public information without an account', (
    tester,
  ) async {
    await _pumpLocalizedPage(tester, const HomePage());

    expect(find.text('Browsing as a guest'), findsOneWidget);
    expect(
      find.textContaining('Public legal information does not require'),
      findsOneWidget,
    );
    expect(find.text('Sign in or create an account'), findsOneWidget);
  });

  testWidgets('sign-up validates passwords and creates an account', (
    tester,
  ) async {
    final repository = _MemoryAuthRepository();
    await _pumpLocalizedPage(
      tester,
      const HomePage(),
      authRepository: repository,
    );

    final accountEntry = find.text('Sign in or create an account');
    await tester.ensureVisible(accountEntry);
    await tester.tap(accountEntry);
    await tester.pumpAndSettle();
    await tester.tap(find.text('New to WomenScope? Create an account'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'reader@example.com');
    await tester.enterText(fields.at(1), 'short');
    await tester.enterText(fields.at(2), 'short');
    final createAccount = find.text('Create account').last;
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Use at least 8 characters'),
      findsOneWidget,
    );
    expect(repository.currentUser, isNull);

    await tester.enterText(fields.at(1), 'SecurePass9');
    await tester.enterText(fields.at(2), 'SecurePass9');
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(repository.currentUser?.email, 'reader@example.com');
    expect(find.text('reader@example.com'), findsOneWidget);
  });

  testWidgets('password recovery hides whether an account exists', (
    tester,
  ) async {
    final repository = _MemoryAuthRepository();
    await _pumpLocalizedPage(
      tester,
      const HomePage(),
      authRepository: repository,
    );

    final accountEntry = find.text('Sign in or create an account');
    await tester.ensureVisible(accountEntry);
    await tester.tap(accountEntry);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).first,
      'reader@example.com',
    );
    final sendReset = find.text('Send reset link');
    await tester.ensureVisible(sendReset);
    await tester.tap(sendReset);
    await tester.pumpAndSettle();

    expect(
      find.text(
        'If an account matches this email, a password reset link will be sent.',
      ),
      findsOneWidget,
    );
    expect(repository.resetEmail, 'reader@example.com');
  });

  testWidgets('sign-in opens an existing session', (tester) async {
    final repository = _MemoryAuthRepository();
    await _pumpLocalizedPage(
      tester,
      const HomePage(),
      authRepository: repository,
    );

    final accountEntry = find.text('Sign in or create an account');
    await tester.ensureVisible(accountEntry);
    await tester.tap(accountEntry);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'reader@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Password9');
    final signIn = find.text('Sign in').last;
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(repository.currentUser?.email, 'reader@example.com');
    expect(find.text('reader@example.com'), findsOneWidget);
  });

  testWidgets('signing out returns the user to guest access', (tester) async {
    final repository = _MemoryAuthRepository()
      ..currentUser = const AuthUser(email: 'reader@example.com');
    await _pumpLocalizedPage(
      tester,
      const HomePage(),
      authRepository: repository,
    );

    expect(find.text('reader@example.com'), findsOneWidget);
    final signOut = find.text('Sign out');
    await tester.ensureVisible(signOut);
    await tester.tap(signOut);
    await tester.pumpAndSettle();

    expect(find.text('Browsing as a guest'), findsOneWidget);
    expect(repository.currentUser, isNull);
  });

  testWidgets('home uses a compact layout on a phone', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _pumpLocalizedPage(tester, const HomePage());

    expect(find.byKey(const ValueKey('home-layout-compact')), findsOneWidget);
    expect(find.byKey(const ValueKey('home-layout-expanded')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home uses an expanded layout on a tablet', (tester) async {
    tester.view.physicalSize = const Size(1024, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _pumpLocalizedPage(tester, const HomePage());

    expect(find.byKey(const ValueKey('home-layout-expanded')), findsOneWidget);
    expect(find.byKey(const ValueKey('home-layout-compact')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('large text keeps home content available', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _pumpLocalizedPage(
      tester,
      const HomePage(),
      textScale: 2,
    );

    expect(find.byKey(const ValueKey('home-layout-compact')), findsOneWidget);
    expect(find.text('A clearer view of your rights.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _pumpLocalizedPage(
  WidgetTester tester,
  Widget page, {
  AppPreferencesStore? store,
  AuthRepository? authRepository,
  double textScale = 1,
}) async {
  final controller = LanguageController(
    store: store ?? _MemoryAppPreferencesStore(),
  );
  await controller.restore();
  addTearDown(controller.dispose);
  final resolvedAuthRepository = authRepository ?? _MemoryAuthRepository();
  final authController = AuthController(repository: resolvedAuthRepository);
  await authController.initialize();
  if (resolvedAuthRepository is _MemoryAuthRepository) {
    addTearDown(resolvedAuthRepository.close);
  }
  addTearDown(authController.dispose);

  final view = tester.view;
  final route = textScale == 1
      ? page
      : MediaQuery(
          data: MediaQueryData(
            size: Size(
              view.physicalSize.width / view.devicePixelRatio,
              view.physicalSize.height / view.devicePixelRatio,
            ),
            devicePixelRatio: view.devicePixelRatio,
            textScaler: TextScaler.linear(textScale),
          ),
          child: page,
        );

  await tester.pumpWidget(
    AnimatedBuilder(
      animation: controller,
      child: route,
      builder: (_, child) {
        return MaterialApp(
          locale: controller.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (_, navigator) {
            return AuthControllerScope(
              controller: authController,
              child: LanguageControllerScope(
                controller: controller,
                child: navigator ?? const SizedBox.shrink(),
              ),
            );
          },
          home: child,
        );
      },
    ),
  );
}

class _MemoryAppPreferencesStore implements AppPreferencesStore {
  String? languageCode;
  bool onboardingCompleted = false;

  @override
  Future<String?> readLanguageCode() async => languageCode;

  @override
  Future<void> writeLanguageCode(String languageCode) async {
    this.languageCode = languageCode;
  }

  @override
  Future<bool> isOnboardingComplete() async => onboardingCompleted;

  @override
  Future<void> markOnboardingComplete() async {
    onboardingCompleted = true;
  }
}

class _MemoryAuthRepository implements AuthRepository {
  final _authChanges = StreamController<AuthUser?>.broadcast();
  AuthUser? currentUser;
  String? resetEmail;

  Future<void> close() => _authChanges.close();

  @override
  Future<void> initialize() async {}

  @override
  Stream<AuthUser?> get authStateChanges {
    return Stream<AuthUser?>.multi((events) {
      events.add(currentUser);
      final subscription = _authChanges.stream.listen(events.add);
      events.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> createAccount(String email, String password) async {
    currentUser = AuthUser(email: email);
    _authChanges.add(currentUser);
  }

  @override
  Future<void> signIn(String email, String password) async {
    currentUser = AuthUser(email: email);
    _authChanges.add(currentUser);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    resetEmail = email;
  }

  @override
  Future<void> signOut() async {
    currentUser = null;
    _authChanges.add(null);
  }
}
