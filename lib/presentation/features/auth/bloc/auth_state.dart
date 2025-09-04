part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  const factory AuthState.authenticating() = AuthAuthenticating;

  const factory AuthState.authenticated({required User user}) =
      AuthAuthenticated;

  const factory AuthState.authFailure({required String message}) = AuthFailure;

  const factory AuthState.passwordResetInProgress() = AuthPasswordResetInProgress;

  const factory AuthState.passwordResetEmailSent() = AuthPasswordResetEmailSent;
}
