import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

import '../domain/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuth? _auth;

  @override
  Future<void> initialize() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }
      _auth = FirebaseAuth.instance;
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.unavailable);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.unavailable);
    } on MissingPluginException {
      throw const AuthServiceException(AuthFailure.unavailable);
    }
  }

  FirebaseAuth get _initializedAuth {
    final auth = _auth;
    if (auth == null) {
      throw const AuthServiceException(AuthFailure.unavailable);
    }
    return auth;
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    try {
      return _initializedAuth.authStateChanges().map(_mapUser);
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.unavailable);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.unavailable);
    } on MissingPluginException {
      throw const AuthServiceException(AuthFailure.unavailable);
    }
  }

  @override
  Future<void> createAccount(String email, String password) async {
    try {
      await _initializedAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (error) {
      throw AuthServiceException(_mapFailure(error.code));
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.generic);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.generic);
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _initializedAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (error) {
      throw AuthServiceException(_mapFailure(error.code));
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.generic);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.generic);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _initializedAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      if (error.code == 'user-not-found') return;
      throw AuthServiceException(_mapFailure(error.code));
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.generic);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.generic);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _initializedAuth.signOut();
    } on FirebaseAuthException catch (error) {
      throw AuthServiceException(_mapFailure(error.code));
    } on FirebaseException {
      throw const AuthServiceException(AuthFailure.generic);
    } on PlatformException {
      throw const AuthServiceException(AuthFailure.generic);
    }
  }

  AuthUser? _mapUser(User? user) {
    final email = user?.email;
    return email == null ? null : AuthUser(email: email);
  }

  AuthFailure _mapFailure(String code) {
    return switch (code) {
      'invalid-email' => AuthFailure.invalidEmail,
      'weak-password' => AuthFailure.weakPassword,
      'invalid-credential' ||
      'user-not-found' ||
      'wrong-password' => AuthFailure.invalidCredentials,
      'too-many-requests' => AuthFailure.tooManyRequests,
      'network-request-failed' => AuthFailure.network,
      _ => AuthFailure.generic,
    };
  }
}
