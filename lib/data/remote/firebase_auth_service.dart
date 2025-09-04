import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';

class FirebaseAuthService {
  final FirebaseAuth _firebaseAuth;

  FirebaseAuthService(this._firebaseAuth);

  Stream<User?> get currentUserStream => _firebaseAuth.authStateChanges();

  User? get currentUser => _firebaseAuth.currentUser;

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return credential;
    } on FirebaseAuthException catch (e, stackTrace) {
      // Log Firebase Auth sign in error
      AppLogger.instance.logWithContext(
        Level.error,
        'Firebase Auth error during sign in',
        requestId: null,
        context: {
          'action': 'firebase_auth_sign_in_error',
          'email': email,
          'error_code': e.code,
          'firebase_error_message': e.message,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      throw _mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      // Log unexpected sign in error
      AppLogger.instance.logWithContext(
        Level.error,
        'Unexpected error during sign in',
        requestId: null,
        context: {
          'action': 'unexpected_sign_in_error',
          'email': email,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return credential;
    } on FirebaseAuthException catch (e, stackTrace) {
      // Log Firebase Auth sign up error
      AppLogger.instance.logWithContext(
        Level.error,
        'Firebase Auth error during sign up',
        requestId: null,
        context: {
          'action': 'firebase_auth_sign_up_error',
          'email': email,
          'error_code': e.code,
          'firebase_error_message': e.message,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      throw _mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      // Log unexpected sign up error
      AppLogger.instance.logWithContext(
        Level.error,
        'Unexpected error during sign up',
        requestId: null,
        context: {
          'action': 'unexpected_sign_up_error',
          'email': email,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e, stackTrace) {
      // Log sign out error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error during sign out',
        requestId: null,
        context: {
          'action': 'sign_out_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<String?> getIdToken({bool forceRefresh = false}) async {
    try {
      final user = currentUser;
      if (user == null) {
        // Log no current user warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'No current user found when requesting ID token',
          requestId: null,
          context: {
            'action': 'no_current_user_warning',
            'force_refresh': forceRefresh,
          },
        );
        return null;
      }

      final token = await user.getIdToken(forceRefresh);

      return token;
    } catch (e, stackTrace) {
      // Log get ID token error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting ID token',
        requestId: null,
        context: {
          'action': 'get_id_token_error',
          'force_refresh': forceRefresh,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      // Pre-check if the email exists to provide a clear error to the user
      final methods = await _firebaseAuth.fetchSignInMethodsForEmail(email);
      if (methods.isEmpty) {
        throw Exception('No user found with this email address.');
      }
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e, stackTrace) {
      // Log Firebase Auth password reset error
      AppLogger.instance.logWithContext(
        Level.error,
        'Firebase Auth error sending password reset',
        requestId: null,
        context: {
          'action': 'firebase_auth_password_reset_error',
          'email': email,
          'error_code': e.code,
          'firebase_error_message': e.message,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      throw _mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      // Log unexpected password reset error
      AppLogger.instance.logWithContext(
        Level.error,
        'Unexpected error sending password reset',
        requestId: null,
        context: {
          'action': 'unexpected_password_reset_error',
          'email': email,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      final user = currentUser;
      if (user == null) {
        throw Exception('No current user found');
      }

      await user.sendEmailVerification();
    } catch (e, stackTrace) {
      // Log email verification error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error sending email verification',
        requestId: null,
        context: {
          'action': 'email_verification_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> reloadUser() async {
    try {
      final user = currentUser;
      if (user != null) {
        await user.reload();
      }
    } catch (e, stackTrace) {
      // Log reload user data error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error reloading user data',
        requestId: null,
        context: {
          'action': 'reload_user_data_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Exception _mapFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return Exception('No user found with this email address.');
      case 'wrong-password':
        return Exception('Wrong password provided.');
      case 'email-already-in-use':
        return Exception('An account already exists with this email address.');
      case 'weak-password':
        return Exception('The password provided is too weak.');
      case 'invalid-email':
        return Exception('The email address is not valid.');
      case 'user-disabled':
        return Exception('This user account has been disabled.');
      case 'too-many-requests':
        return Exception('Too many requests. Please try again later.');
      case 'operation-not-allowed':
        return Exception('This operation is not allowed.');
      default:
        return Exception('Authentication error: ${e.message}');
    }
  }
}
