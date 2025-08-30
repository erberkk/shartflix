import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import '../../../app/di.dart';
import '../../../data/remote/firebase_auth_service.dart';
import '../../../data/local/token_storage_helper.dart';
import '../../../app/logger.dart';

class AuthGuard {
  static final FirebaseAuthService _authService = getIt<FirebaseAuthService>();

  static bool get isAuthenticated {
    final user = _authService.currentUser;
    final isAuth = user != null;

    return isAuth;
  }

  static User? get currentUser {
    return _authService.currentUser;
  }

  static Stream<User?> get authStateChanges {
    return _authService.currentUserStream;
  }

  static bool get isEmailVerified {
    final user = currentUser;
    if (user == null) return false;

    return user.emailVerified;
  }

  static bool get isProfileComplete {
    final user = currentUser;
    if (user == null) return false;

    return user.displayName != null && user.displayName!.isNotEmpty;
  }

  static String getRedirectPath() {
    if (!isAuthenticated) {
      return '/login';
    }

    if (!isEmailVerified) {
      return '/verify-email';
    }

    return '/';
  }

  static bool requiresAuth(String path) {
    const publicRoutes = [
      '/login',
      '/register',
      '/forgot-password',
      '/verify-email',
    ];

    return !publicRoutes.contains(path);
  }

  static bool canAccess(String path) {
    if (!requiresAuth(path)) {
      return true;
    }

    if (!isAuthenticated) {
      return false;
    }

    const emailVerificationRequired = ['/', '/profile', '/favorites'];

    if (emailVerificationRequired.contains(path) && !isEmailVerified) {
      return false;
    }

    return true;
  }

  static Future<void> signOut() async {
    try {
      await _authService.signOut();

      final tokenHelper = getIt<TokenStorageHelper>();
      await tokenHelper.clearToken();
    } catch (e, stackTrace) {
      AppLogger.instance.logWithContext(
        Level.error,
        'Error during sign out',
        requestId: null,
        context: {
          'operation': 'sign_out',
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
