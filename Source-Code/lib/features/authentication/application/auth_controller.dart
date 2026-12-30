import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/auth_repository.dart';

enum AuthStatus {
  initializing,
  ready,
  unavailable,
}

class AuthController extends ChangeNotifier {
  AuthController({required AuthRepository repository})
      : _repository = repository;

  final AuthRepository _repository;
  StreamSubscription<AuthUser?>? _subscription;
  AuthStatus _status = AuthStatus.initializing;
  AuthUser? _user;
  bool _disposed = false;

  AuthStatus get status => _status;
  AuthUser? get user => _user;

  Future<void> initialize() async {
    try {
      await _repository.initialize();
      if (_disposed) return;
      _subscription = _repository.authStateChanges.listen(
        (user) {
          _user = user;
          _status = AuthStatus.ready;
          _notify();
        },
        onError: (Object error, StackTrace stackTrace) {
          _reportError(
            error,
            stackTrace,
            'while observing authentication state',
          );
          _status = AuthStatus.unavailable;
          _notify();
        },
      );
      _status = AuthStatus.ready;
      _notify();
    } on AuthServiceException catch (error, stackTrace) {
      _status = AuthStatus.unavailable;
      _reportError(error, stackTrace, 'while initializing authentication');
      _notify();
    }
  }

  Future<void> createAccount(String email, String password) {
    return _repository.createAccount(email, password);
  }

  Future<void> signIn(String email, String password) {
    return _repository.signIn(email, password);
  }

  Future<void> sendPasswordResetEmail(String email) {
    return _repository.sendPasswordResetEmail(email);
  }

  Future<void> signOut() {
    return _repository.signOut();
  }

  void _reportError(Object error, StackTrace stackTrace, String context) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'WomenScope authentication',
        context: ErrorDescription(context),
      ),
    );
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}

class AuthControllerScope extends InheritedNotifier<AuthController> {
  const AuthControllerScope({
    required AuthController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AuthController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AuthControllerScope>();
    assert(
      scope != null,
      'AuthControllerScope is missing above this widget.',
    );
    return scope!.notifier!;
  }
}
