part of 'auth_bloc.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    
    bool? isLoading,
    bool? isSignedUp, 
    String? message,
    UserModel? loginResponse,
    bool? isLoggedIn,
    Map<String,dynamic>? userData,
  })= _AuthState;
}
