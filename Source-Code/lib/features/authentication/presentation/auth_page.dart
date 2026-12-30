import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_spacing.dart';
import '../application/auth_controller.dart';
import '../domain/auth_repository.dart';

enum _AuthMode {
  signIn,
  signUp,
  passwordRecovery,
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmationController = TextEditingController();
  _AuthMode _mode = _AuthMode.signIn;
  bool _passwordObscured = true;
  bool _isBusy = false;
  String? _message;
  bool _messageIsError = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  void _setMode(_AuthMode mode) {
    setState(() {
      _mode = mode;
      _message = null;
      _passwordController.clear();
      _confirmationController.clear();
    });
  }

  Future<void> _submit() async {
    if (_isBusy || !(_formKey.currentState?.validate() ?? false)) return;

    final auth = AuthControllerScope.of(context);
    final localizations = AppLocalizations.of(context);
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _isBusy = true;
      _message = null;
    });

    try {
      switch (_mode) {
        case _AuthMode.signIn:
          await auth.signIn(email, password);
          break;
        case _AuthMode.signUp:
          await auth.createAccount(email, password);
          break;
        case _AuthMode.passwordRecovery:
          await auth.sendPasswordResetEmail(email);
          if (!mounted) return;
          setState(() {
            _message = localizations.authResetSent;
            _messageIsError = false;
            _mode = _AuthMode.signIn;
          });
          return;
      }

      if (mounted) Navigator.of(context).pop();
    } on AuthServiceException catch (error) {
      if (!mounted) return;
      setState(() {
        _message = _failureMessage(localizations, error.failure);
        _messageIsError = true;
      });
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  String _failureMessage(AppLocalizations localizations, AuthFailure failure) {
    return switch (failure) {
      AuthFailure.unavailable => localizations.authUnavailableDescription,
      AuthFailure.invalidEmail => localizations.authInvalidEmail,
      AuthFailure.weakPassword => localizations.authWeakPassword,
      AuthFailure.invalidCredentials => localizations.authInvalidCredentials,
      AuthFailure.tooManyRequests => localizations.authTooManyRequests,
      AuthFailure.network => localizations.authNetworkError,
      AuthFailure.generic => localizations.authGenericError,
    };
  }

  String? _validateEmail(String? value) {
    final localizations = AppLocalizations.of(context);
    final email = value?.trim() ?? '';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return localizations.authInvalidEmail;
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final localizations = AppLocalizations.of(context);
    final password = value ?? '';
    if (password.isEmpty) return localizations.authPasswordRequired;
    if (_mode == _AuthMode.signUp &&
        (password.length < 8 ||
            !RegExp(r'[a-z]').hasMatch(password) ||
            !RegExp(r'[A-Z]').hasMatch(password) ||
            !RegExp(r'[0-9]').hasMatch(password))) {
      return localizations.authPasswordRules;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthControllerScope.of(context);
    final localizations = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title(localizations)),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                if (auth.status == AuthStatus.initializing)
                  const Center(child: CircularProgressIndicator())
                else if (auth.status == AuthStatus.unavailable)
                  _unavailableView(localizations, textTheme)
                else
                  _formView(localizations, colorScheme, textTheme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _title(AppLocalizations localizations) {
    return switch (_mode) {
      _AuthMode.signIn => localizations.authSignInTitle,
      _AuthMode.signUp => localizations.authSignUpTitle,
      _AuthMode.passwordRecovery => localizations.authRecoveryTitle,
    };
  }

  Widget _unavailableView(
    AppLocalizations localizations,
    TextTheme textTheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.person_off_outlined,
          size: 48,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          localizations.authUnavailableTitle,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          localizations.authUnavailableDescription,
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(localizations.authContinueGuest),
        ),
      ],
    );
  }

  Widget _formView(
    AppLocalizations localizations,
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    final isRecovery = _mode == _AuthMode.passwordRecovery;
    final isSignUp = _mode == _AuthMode.signUp;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            Icons.lock_outline_rounded,
            size: 48,
            color: colorScheme.primary,
          ),
          const SizedBox(height: AppSpacing.md),
          if (!isRecovery) ...[
            Text(
              localizations.authGuestNotice,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          TextFormField(
            controller: _emailController,
            enabled: !_isBusy,
            keyboardType: TextInputType.emailAddress,
            textInputAction:
                isRecovery ? TextInputAction.done : TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            autocorrect: false,
            decoration: InputDecoration(
              labelText: localizations.authEmail,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            validator: _validateEmail,
          ),
          if (!isRecovery) ...[
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _passwordController,
              enabled: !_isBusy,
              obscureText: _passwordObscured,
              textInputAction:
                  isSignUp ? TextInputAction.next : TextInputAction.done,
              autofillHints: [
                isSignUp
                    ? AutofillHints.newPassword
                    : AutofillHints.password,
              ],
              autocorrect: false,
              enableSuggestions: false,
              decoration: InputDecoration(
                labelText: localizations.authPassword,
                prefixIcon: const Icon(Icons.key_outlined),
                suffixIcon: IconButton(
                  tooltip: _passwordObscured
                      ? localizations.authPasswordHidden
                      : localizations.authPasswordVisible,
                  onPressed: _isBusy
                      ? null
                      : () => setState(
                            () => _passwordObscured = !_passwordObscured,
                          ),
                  icon: Icon(
                    _passwordObscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: _validatePassword,
            ),
          ],
          if (isSignUp) ...[
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _confirmationController,
              enabled: !_isBusy,
              obscureText: _passwordObscured,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
              autocorrect: false,
              enableSuggestions: false,
              decoration: InputDecoration(
                labelText: localizations.authConfirmPassword,
                prefixIcon: const Icon(Icons.key_outlined),
              ),
              validator: (value) {
                if (value != _passwordController.text) {
                  return localizations.authPasswordMismatch;
                }
                return null;
              },
            ),
          ],
          if (_message case final message?) ...[
            const SizedBox(height: AppSpacing.md),
            Semantics(
              liveRegion: true,
              child: Text(
                message,
                style: textTheme.bodyMedium?.copyWith(
                  color: _messageIsError
                      ? colorScheme.error
                      : colorScheme.primary,
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: _isBusy ? null : _submit,
            child: _isBusy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    isRecovery
                        ? localizations.authSendReset
                        : isSignUp
                            ? localizations.authCreateAccount
                            : localizations.authSignIn,
                  ),
          ),
          if (!isRecovery && !isSignUp)
            TextButton(
              onPressed: _isBusy
                  ? null
                  : () => _setMode(_AuthMode.passwordRecovery),
              child: Text(localizations.authForgotPassword),
            ),
          TextButton(
            onPressed: _isBusy
                ? null
                : () => _setMode(
                      isRecovery || isSignUp
                          ? _AuthMode.signIn
                          : _AuthMode.signUp,
                    ),
            child: Text(
              isRecovery
                  ? localizations.authBackToSignIn
                  : isSignUp
                      ? localizations.authHaveAccount
                      : localizations.authNeedAccount,
            ),
          ),
        ],
      ),
    );
  }
}
