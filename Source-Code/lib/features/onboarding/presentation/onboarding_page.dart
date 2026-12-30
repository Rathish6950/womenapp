import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/branding/women_scope_logo.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/language_selector.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_spacing.dart';
import '../../home/presentation/home_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({
    required this.onCompleted,
    super.key,
  });

  final Future<void> Function() onCompleted;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _pageController;
  int _currentPage = 0;
  bool _isFinishing = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showPage(int page) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _pageController.jumpToPage(page);
      return;
    }

    unawaited(
      _pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOutCubic,
      ),
    );
  }

  Future<void> _finishOnboarding() async {
    if (_isFinishing) return;
    _isFinishing = true;

    try {
      await widget.onCompleted();
    } on Exception catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'WomenScope',
          context: ErrorDescription('while saving onboarding completion'),
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).onboardingSaveError),
        ),
      );
    }

    if (!mounted) return;
    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute<void>(
        builder: (_) => const HomePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final pages = localizations.onboardingPages;

    return Scaffold(
      key: const ValueKey('onboarding-screen'),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final verticalPadding = constraints.maxHeight <
                    AppBreakpoints.shortHeight
                ? AppSpacing.xs
                : AppSpacing.md;
            final pageHeight = math.min(
              360.0,
              math.max(240.0, constraints.maxHeight * 0.46),
            ).toDouble();
            final minHeight = math
                .max(
                  0.0,
                  constraints.maxHeight - verticalPadding * 2,
                )
                .toDouble();
            final stackNavigation =
                constraints.maxWidth < 420 || textScale > 1.3;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                verticalPadding,
                AppSpacing.lg,
                verticalPadding,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.maxCompactContentWidth,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: minHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: WomenScopeLogo(markSize: 36),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            const LanguageSelector(),
                          ],
                        ),
                        SizedBox(
                          height: pageHeight,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: pages.length,
                            onPageChanged: (page) {
                              setState(() => _currentPage = page);
                            },
                            itemBuilder: (context, index) {
                              return _OnboardingStepView(
                                copy: pages[index],
                              );
                            },
                          ),
                        ),
                        _OnboardingFooter(
                          currentPage: _currentPage,
                          pageCount: pages.length,
                          stackNavigation: stackNavigation,
                          onBack: () => _showPage(_currentPage - 1),
                          onSkip: () => unawaited(_finishOnboarding()),
                          onContinue: () {
                            if (_currentPage == pages.length - 1) {
                              unawaited(_finishOnboarding());
                            } else {
                              _showPage(_currentPage + 1);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _OnboardingStepView extends StatelessWidget {
  const _OnboardingStepView({required this.copy});

  final OnboardingCopy copy;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadii.large),
                ),
                alignment: Alignment.center,
                child: Icon(
                  copy.icon,
                  size: 44,
                  color: colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Semantics(
              header: true,
              child: Text(
                copy.title,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              copy.description,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingFooter extends StatelessWidget {
  const _OnboardingFooter({
    required this.currentPage,
    required this.pageCount,
    required this.stackNavigation,
    required this.onBack,
    required this.onSkip,
    required this.onContinue,
  });

  final int currentPage;
  final int pageCount;
  final bool stackNavigation;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isFirstPage = currentPage == 0;
    final isLastPage = currentPage == pageCount - 1;

    final secondaryAction = isFirstPage
        ? TextButton(
            onPressed: onSkip,
            child: Text(localizations.skip),
          )
        : TextButton.icon(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            label: Text(localizations.back),
          );
    final primaryAction = FilledButton.icon(
      onPressed: onContinue,
      icon: Icon(
        isLastPage ? Icons.check_rounded : Icons.arrow_forward_rounded,
      ),
      label: Text(isLastPage ? localizations.getStarted : localizations.next),
    );

    return Column(
      children: [
        Semantics(
          liveRegion: true,
          label: localizations.onboardingStep(currentPage + 1, pageCount),
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(pageCount, (index) {
                final isCurrent = index == currentPage;
                return Container(
                  width: isCurrent ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (stackNavigation) ...[
          SizedBox(width: double.infinity, child: primaryAction),
          secondaryAction,
        ] else
          Row(
            children: [
              secondaryAction,
              const Spacer(),
              primaryAction,
            ],
          ),
      ],
    );
  }
}
