part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = AuthSignInRequested;

  const factory AuthEvent.signUpRequested({
    required String email,
    required String password,
    String? displayName,
  }) = AuthSignUpRequested;

  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;

  const factory AuthEvent.authStatusChanged({required User? user}) =
      AuthStatusChanged;

  const factory AuthEvent.checkAuthStatus() = AuthCheckStatus;

  const factory AuthEvent.passwordResetRequested({
    required String email,
  }) = PasswordResetRequested;

}
