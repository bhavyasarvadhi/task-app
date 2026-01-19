part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signup({
    required Map<String, dynamic> signupBody,
  }) = _SignUp;
  const factory AuthEvent.login({
    required Map<String, dynamic> loginBody,
  }) = _Login;
  const factory AuthEvent.getUserData() = _GetUserData;
}
