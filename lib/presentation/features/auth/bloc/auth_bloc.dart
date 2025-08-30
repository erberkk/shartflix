import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import '../../../../app/logger.dart';
import '../../../../data/remote/firebase_auth_service.dart';
import '../../../../data/remote/firestore_user_service.dart';
import '../../../../data/remote/analytics_service.dart';
import '../../../../data/local/token_storage_helper.dart';
import '../../../../data/remote/limited_offer_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuthService _authService;
  final FirestoreUserService _firestoreService;
  final TokenStorageHelper _tokenStorage;
  final AnalyticsService _analyticsService;
  final LimitedOfferService _limitedOfferService;

  StreamSubscription<User?>? _authStateSubscription;

  AuthBloc(
    this._authService,
    this._firestoreService,
    this._tokenStorage,
    this._analyticsService,
    this._limitedOfferService,
  ) : super(const AuthState.unauthenticated()) {
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthStatusChanged>(_onAuthStatusChanged);
    on<AuthCheckStatus>(_onCheckAuthStatus);

    _authStateSubscription = _authService.currentUserStream.listen(
      (user) => add(AuthEvent.authStatusChanged(user: user)),
    );

    add(const AuthEvent.checkAuthStatus());
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    // Log login attempt
    AppLogger.instance.logWithContext(
      Level.info,
      'User login attempt',
      requestId: requestId,
      context: {
        'action': 'user_login_attempt',
        'email': event.email,
        'method': 'email_password',
      },
    );
    
    emit(const AuthState.authenticating());

    try {
      final credential = await _authService.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      final user = credential.user;
      if (user == null) {
        emit(
          const AuthState.authFailure(
            message: 'Sign in failed. Please try again.',
          ),
        );
        return;
      }

      await _storeUserToken(user);

      await _analyticsService.logLoginSuccess(
        method: 'email',
        userId: user.uid,
      );

      // Log successful login
      AppLogger.instance.logWithContext(
        Level.info,
        'User login successful',
        requestId: requestId,
        context: {
          'action': 'user_login_success',
          'user_id': user.uid,
          'email': user.email,
          'method': 'email_password',
          'email_verified': user.emailVerified,
        },
      );

      emit(AuthState.authenticated(user: user));
    } on FirebaseAuthException catch (e) {
      // Log Firebase auth error
      AppLogger.instance.logWithContext(
        Level.error,
        'User login failed - Firebase error',
        requestId: requestId,
        context: {
          'action': 'user_login_error',
          'error_type': 'firebase_auth',
          'error_code': e.code,
          'error_message': e.message,
          'email': event.email,
        },
        error: e,
      );
      
      // Old logger call removed - using AppLogger above
      emit(AuthState.authFailure(message: _getFirebaseErrorMessage(e)));
    } catch (e) {
      // Log unexpected error
      AppLogger.instance.logWithContext(
        Level.error,
        'User login failed - unexpected error',
        requestId: requestId,
        context: {
          'action': 'user_login_error',
          'error_type': 'unexpected',
          'error_message': e.toString(),
          'email': event.email,
        },
        error: e,
      );
      
      // Old logger call removed - using AppLogger above
      emit(
        const AuthState.authFailure(
          message: 'An unexpected error occurred. Please try again.',
        ),
      );
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    // Log registration attempt
    AppLogger.instance.logWithContext(
      Level.info,
      'User registration attempt',
      requestId: requestId,
      context: {
        'action': 'user_registration_attempt',
        'email': event.email,
        'display_name': event.displayName,
        'method': 'email_password',
      },
    );
    
    emit(const AuthState.authenticating());

    try {
      final credential = await _authService.signUpWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      final user = credential.user;
      if (user == null) {
        emit(
          const AuthState.authFailure(
            message: 'Sign up failed. Please try again.',
          ),
        );
        return;
      }

      if (event.displayName != null && event.displayName!.isNotEmpty) {
        await user.updateDisplayName(event.displayName);
        await user.reload();
      }

      try {
        await _firestoreService.createUserProfile(
          userId: user.uid,
          email: event.email,
          displayName: event.displayName,
        );
      } catch (e) {
        // Log Firestore profile creation warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'Failed to create user profile in Firestore',
          requestId: requestId,
          context: {
            'action': 'firestore_profile_creation_warning',
            'user_id': user.uid,
            'email': event.email,
            'error_message': e.toString(),
          },
        );
      }

      await _storeUserToken(user);

      if (!user.emailVerified) {
        try {
          await _authService.sendEmailVerification();
        } catch (e) {
          // Log email verification warning
          AppLogger.instance.logWithContext(
            Level.warning,
            'Failed to send email verification',
            requestId: requestId,
            context: {
              'action': 'email_verification_warning',
              'user_id': user.uid,
              'email': user.email,
              'error_message': e.toString(),
            },
          );
        }
      }

      await _analyticsService.logLoginSuccess(
        method: 'email_signup',
        userId: user.uid,
      );

      // Log successful registration
      AppLogger.instance.logWithContext(
        Level.info,
        'User registration successful',
        requestId: requestId,
        context: {
          'action': 'user_registration_success',
          'user_id': user.uid,
          'email': user.email,
          'display_name': user.displayName,
          'method': 'email_password',
          'email_verified': user.emailVerified,
        },
      );

      emit(AuthState.authenticated(user: user));
    } on FirebaseAuthException catch (e) {
      // Log Firebase auth error
      AppLogger.instance.logWithContext(
        Level.error,
        'User registration failed - Firebase error',
        requestId: requestId,
        context: {
          'action': 'user_registration_error',
          'error_type': 'firebase_auth',
          'error_code': e.code,
          'error_message': e.message,
          'email': event.email,
          'display_name': event.displayName,
        },
        error: e,
      );
      
      // Old logger call removed - using AppLogger above
      emit(AuthState.authFailure(message: _getFirebaseErrorMessage(e)));
    } catch (e) {
      // Log unexpected error
      AppLogger.instance.logWithContext(
        Level.error,
        'User registration failed - unexpected error',
        requestId: requestId,
        context: {
          'action': 'user_registration_error',
          'error_type': 'unexpected',
          'error_message': e.toString(),
          'email': event.email,
          'display_name': event.displayName,
        },
        error: e,
      );
      
      // Old logger call removed - using AppLogger above
      emit(
        const AuthState.authFailure(
          message: 'An unexpected error occurred. Please try again.',
        ),
      );
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      try {
        await _limitedOfferService.clearLastSeenDate();
      } catch (e) {
        // Log limited offer clearing warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'Failed to clear limited offer data',
          requestId: requestId,
          context: {
            'action': 'limited_offer_clear_warning',
            'error_message': e.toString(),
          },
        );
      }

      await _authService.signOut();
      await _tokenStorage.clearToken();

      // Log successful sign out
      AppLogger.instance.logWithContext(
        Level.info,
        'User sign out successful',
        requestId: requestId,
        context: {
          'action': 'user_sign_out_success',
        },
      );

      emit(const AuthState.unauthenticated());
    } catch (e) {
      // Log sign out error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error during sign out',
        requestId: requestId,
        context: {
          'action': 'user_sign_out_error',
          'error_message': e.toString(),
        },
        error: e,
      );
      
      emit(
        const AuthState.authFailure(
          message: 'Failed to sign out. Please try again.',
        ),
      );
    }
  }

  Future<void> _onAuthStatusChanged(
    AuthStatusChanged event,
    Emitter<AuthState> emit,
  ) async {
    final user = event.user;

    if (user == null) {
      emit(const AuthState.unauthenticated());
    } else {
      await _storeUserToken(user);

      emit(AuthState.authenticated(user: user));
    }
  }

  Future<void> _onCheckAuthStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      final user = _authService.currentUser;

      if (user == null) {
        final hasValidToken = await _tokenStorage.hasValidToken();
        if (hasValidToken) {
          await _tokenStorage.clearToken();
        }

        emit(const AuthState.unauthenticated());
        return;
      }

      await _storeUserToken(user);

      emit(AuthState.authenticated(user: user));
    } catch (e) {
      // Log auth status check error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking auth status',
        requestId: requestId,
        context: {
          'action': 'auth_status_check_error',
          'error_message': e.toString(),
        },
        error: e,
      );
      
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> _storeUserToken(User user) async {
    try {
      final token = await user.getIdToken();
      if (token != null) {
        await _tokenStorage.storeToken(token);
      }
    } catch (e) {
      // Log token storage warning
      AppLogger.instance.logWithContext(
        Level.warning,
        'Failed to store user token',
        requestId: null,
        context: {
          'action': 'token_storage_warning',
          'user_id': user.uid,
          'error_message': e.toString(),
        },
      );
    }
  }

  String _getFirebaseErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled. Please contact support.';
      case 'invalid-credential':
        return 'Invalid credentials. Please check your email and password.';
      case 'network-request-failed':
        return 'Network error. Please check your connection and try again.';
      default:
        return e.message ??
            'An authentication error occurred. Please try again.';
    }
  }

  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
