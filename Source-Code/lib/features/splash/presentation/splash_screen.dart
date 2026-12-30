import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/branding/women_scope_logo.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../home/presentation/home_page.dart';
import '../../onboarding/presentation/onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    required this.isOnboardingComplete,
    required this.onOnboardingComplete,
    super.key,
  });

  final Future<bool> Function() isOnboardingComplete;
  final Future<void> Function() onOnboardingComplete;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _minimumDisplayDuration = Duration(milliseconds: 500);
  static const _transitionDuration = Duration(milliseconds: 200);

  Timer? _handoffTimer;
  late final Future<bool> _onboardingStatus;

  @override
  void initState() {
    super.initState();
    _onboardingStatus = _readOnboardingStatus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _handoffTimer = Timer(_minimumDisplayDuration, _openNextPage);
    });
  }

  Future<bool> _readOnboardingStatus() async {
    try {
      return await widget.isOnboardingComplete();
    } on Exception catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'WomenScope',
          context: ErrorDescription('while checking onboarding status'),
        ),
      );
      return false;
    }
  }

  void _openNextPage() {
    unawaited(_navigateToNextPage());
  }

  Future<void> _navigateToNextPage() async {
    final onboardingComplete = await _onboardingStatus;
    if (!mounted) return;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final destination = onboardingComplete
        ? const HomePage()
        : OnboardingPage(onCompleted: widget.onOnboardingComplete);

    Navigator.of(context).pushReplacement<void, void>(
      PageRouteBuilder<void>(
        transitionDuration:
            reduceMotion ? Duration.zero : _transitionDuration,
        pageBuilder: (_, _, _) {
          return destination;
        },
        transitionsBuilder: (_, animation, _, child) {
          if (reduceMotion) return child;
          return FadeTransition(
            opacity: animation.drive(
              CurveTween(curve: Curves.easeOutCubic),
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _handoffTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      key: const ValueKey('splash-screen'),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.maxCompactContentWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const WomenScopeLogo(markSize: 64),
                  const SizedBox(height: AppSpacing.xl),
                  Semantics(
                    header: true,
                    child: Text(
                      localizations.splashTagline,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
