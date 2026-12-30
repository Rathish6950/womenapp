import 'package:flutter/foundation.dart';

@immutable
class AuthUser {
  const AuthUser({required this.email});

  final String email;
}

enum AuthFailure {
  unavailable,
  invalidEmail,
  weakPassword,
  invalidCredentials,
  tooManyRequests,
  network,
  generic,
}

class AuthServiceException implements Exception {
  const AuthServiceException(this.failure);

  final AuthFailure failure;
}

abstract interface class AuthRepository {
  Future<void> initialize();
  Stream<AuthUser?> get authStateChanges;
  Future<void> createAccount(String email, String password);
  Future<void> signIn(String email, String password);
  Future<void> sendPasswordResetEmail(String email);
  Future<void> signOut();
}
