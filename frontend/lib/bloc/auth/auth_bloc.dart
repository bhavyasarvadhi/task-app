import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/repository/auth_local_repository.dart';
import 'package:frontend/services/rest_api.dart';
import 'package:frontend/services/shared_preferences.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
   final shpref=SharedPreferencesService();
  AuthBloc() : super(const AuthState(isLoading: false,isSignedUp: false, message: null, loginResponse: null, isLoggedIn: false, userData: null)) {
    on<_SignUp>(_onSignUp);
    on<_Login>(_onLogin);
    on<_GetUserData>(_onGetUserData);
  }
  Future<void> _onGetUserData(_GetUserData event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final response = await Services.getUserData();
      if (response.isSuccess) {
        await AuthLocalRepository().insertUser(UserModel.fromJson(response.data!));
        emit(state.copyWith(isLoading: false, isLoggedIn: true, userData: response.data));
      } else {
        emit(state.copyWith(isLoading: false, isLoggedIn: false, message: response.message));
      }
    } catch(e) {
      emit(state.copyWith(isLoading: false, isLoggedIn: false, message: e.toString()));
    }
  }
  Future<void> _onSignUp(_SignUp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));
    try{
    final response = await Services.signup(body: event.signupBody);
    if(response.statusCode == 201){
    emit(state.copyWith(isLoading: false, isSignedUp: true, message: response.message));
    } else {
      emit(state.copyWith(isLoading: false, isSignedUp: false, message: response.message));
    }
    } catch(e){
      emit(state.copyWith(isLoading: false, isSignedUp: false, message: e.toString()));
    }
  }
  Future<void> _onLogin(_Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));
    try{
    final response = await Services.login(body: event.loginBody);
    if(response.statusCode == 200 && response.data != null){
      final userData = response.data!;
      shpref.setToken(userData['token']?.toString() ?? '');
      await AuthLocalRepository().insertUser(UserModel.fromJson(userData));
      emit(state.copyWith(isLoading: false, loginResponse: UserModel.fromJson(userData), isLoggedIn: true, message: response.message));
    }
    else {
      emit(state.copyWith(isLoading: false, isLoggedIn: false, message: response.message));
    }
  }
   catch(e){
    emit(state.copyWith(isLoading: false, isLoggedIn: false, message: e.toString()));
  }
  }
}

