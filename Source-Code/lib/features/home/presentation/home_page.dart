import 'package:flutter/material.dart';

import '../../../core/branding/women_scope_logo.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_spacing.dart';
import '../../authentication/application/auth_controller.dart';
import '../../authentication/domain/auth_repository.dart';
import '../../authentication/presentation/auth_page.dart';
import '../../settings/presentation/settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const WomenScopeLogo(markSize: 36),
        actions: [
          IconButton(
            tooltip: localizations.settings,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final isExpanded = constraints.maxWidth >=
                    AppBreakpoints.expanded &&
                textScale <= AppBreakpoints.expandedTextScaleLimit;
            final horizontalPadding = constraints.maxWidth <
                    AppBreakpoints.compact
                ? AppSpacing.md
                : AppSpacing.lg;
            final verticalPadding = constraints.maxHeight <
                    AppBreakpoints.shortHeight
                ? AppSpacing.md
                : AppSpacing.xl;

            final content = isExpanded
                ? Column(
                    key: const ValueKey('home-layout-expanded'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(flex: 7, child: _WelcomePanel()),
                          const SizedBox(width: AppSpacing.lg),
                          const Expanded(flex: 5, child: _CareCard()),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const _AccountPanel(),
                    ],
                  )
                : const Column(
                    key: ValueKey('home-layout-compact'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _WelcomePanel(),
                      SizedBox(height: AppSpacing.md),
                      _CareCard(),
                      SizedBox(height: AppSpacing.md),
                      _AccountPanel(),
                    ],
                  );

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: verticalPadding,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isExpanded
                        ? AppBreakpoints.maxContentWidth
                        : AppBreakpoints.maxCompactContentWidth,
                  ),
                  child: content,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadii.extraLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(AppRadii.medium),
              ),
              child: Icon(
                Icons.center_focus_strong_rounded,
                color: colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Semantics(
            label: localizations.homeEyebrow,
            child: ExcludeSemantics(
              child: Text(
                localizations.homeEyebrow,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Semantics(
            header: true,
            child: Text(
              localizations.homeTitle,
              style: textTheme.headlineMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            localizations.homeDescription,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _CareCard extends StatelessWidget {
  const _CareCard();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: MergeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.medium),
                  ),
                  child: Icon(
                    Icons.favorite_outline_rounded,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        localizations.homeCardTitle,
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      localizations.homeCardDescription,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountPanel extends StatefulWidget {
  const _AccountPanel();

  @override
  State<_AccountPanel> createState() => _AccountPanelState();
}

class _AccountPanelState extends State<_AccountPanel> {
  bool _isSigningOut = false;

  Future<void> _signOut() async {
    if (_isSigningOut) return;
    setState(() => _isSigningOut = true);
    try {
      await AuthControllerScope.of(context).signOut();
    } on AuthServiceException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).authGenericError),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSigningOut = false);
    }
  }

  void _openAuthentication() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const AuthPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthControllerScope.of(context);
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final user = auth.user;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user == null ? localizations.authGuestTitle : user.email,
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              user == null
                  ? localizations.authGuestNotice
                  : localizations.authAccountNotice,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (user == null)
              OutlinedButton.icon(
                onPressed: _openAuthentication,
                icon: const Icon(Icons.person_outline_rounded),
                label: Text(localizations.authCreateProfile),
              )
            else
              OutlinedButton.icon(
                onPressed: _isSigningOut ? null : _signOut,
                icon: const Icon(Icons.logout_rounded),
                label: Text(
                  _isSigningOut
                      ? localizations.authWorking
                      : localizations.authSignOut,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
