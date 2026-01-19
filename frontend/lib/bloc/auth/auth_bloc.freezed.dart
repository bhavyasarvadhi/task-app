// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SignUp value)?  signup,TResult Function( _Login value)?  login,TResult Function( _GetUserData value)?  getUserData,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUp() when signup != null:
return signup(_that);case _Login() when login != null:
return login(_that);case _GetUserData() when getUserData != null:
return getUserData(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SignUp value)  signup,required TResult Function( _Login value)  login,required TResult Function( _GetUserData value)  getUserData,}){
final _that = this;
switch (_that) {
case _SignUp():
return signup(_that);case _Login():
return login(_that);case _GetUserData():
return getUserData(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SignUp value)?  signup,TResult? Function( _Login value)?  login,TResult? Function( _GetUserData value)?  getUserData,}){
final _that = this;
switch (_that) {
case _SignUp() when signup != null:
return signup(_that);case _Login() when login != null:
return login(_that);case _GetUserData() when getUserData != null:
return getUserData(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, dynamic> signupBody)?  signup,TResult Function( Map<String, dynamic> loginBody)?  login,TResult Function()?  getUserData,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUp() when signup != null:
return signup(_that.signupBody);case _Login() when login != null:
return login(_that.loginBody);case _GetUserData() when getUserData != null:
return getUserData();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, dynamic> signupBody)  signup,required TResult Function( Map<String, dynamic> loginBody)  login,required TResult Function()  getUserData,}) {final _that = this;
switch (_that) {
case _SignUp():
return signup(_that.signupBody);case _Login():
return login(_that.loginBody);case _GetUserData():
return getUserData();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, dynamic> signupBody)?  signup,TResult? Function( Map<String, dynamic> loginBody)?  login,TResult? Function()?  getUserData,}) {final _that = this;
switch (_that) {
case _SignUp() when signup != null:
return signup(_that.signupBody);case _Login() when login != null:
return login(_that.loginBody);case _GetUserData() when getUserData != null:
return getUserData();case _:
  return null;

}
}

}

/// @nodoc


class _SignUp implements AuthEvent {
  const _SignUp({required final  Map<String, dynamic> signupBody}): _signupBody = signupBody;
  

 final  Map<String, dynamic> _signupBody;
 Map<String, dynamic> get signupBody {
  if (_signupBody is EqualUnmodifiableMapView) return _signupBody;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_signupBody);
}


/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpCopyWith<_SignUp> get copyWith => __$SignUpCopyWithImpl<_SignUp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUp&&const DeepCollectionEquality().equals(other._signupBody, _signupBody));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_signupBody));

@override
String toString() {
  return 'AuthEvent.signup(signupBody: $signupBody)';
}


}

/// @nodoc
abstract mixin class _$SignUpCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SignUpCopyWith(_SignUp value, $Res Function(_SignUp) _then) = __$SignUpCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> signupBody
});




}
/// @nodoc
class __$SignUpCopyWithImpl<$Res>
    implements _$SignUpCopyWith<$Res> {
  __$SignUpCopyWithImpl(this._self, this._then);

  final _SignUp _self;
  final $Res Function(_SignUp) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? signupBody = null,}) {
  return _then(_SignUp(
signupBody: null == signupBody ? _self._signupBody : signupBody // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _Login implements AuthEvent {
  const _Login({required final  Map<String, dynamic> loginBody}): _loginBody = loginBody;
  

 final  Map<String, dynamic> _loginBody;
 Map<String, dynamic> get loginBody {
  if (_loginBody is EqualUnmodifiableMapView) return _loginBody;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_loginBody);
}


/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginCopyWith<_Login> get copyWith => __$LoginCopyWithImpl<_Login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Login&&const DeepCollectionEquality().equals(other._loginBody, _loginBody));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loginBody));

@override
String toString() {
  return 'AuthEvent.login(loginBody: $loginBody)';
}


}

/// @nodoc
abstract mixin class _$LoginCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$LoginCopyWith(_Login value, $Res Function(_Login) _then) = __$LoginCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> loginBody
});




}
/// @nodoc
class __$LoginCopyWithImpl<$Res>
    implements _$LoginCopyWith<$Res> {
  __$LoginCopyWithImpl(this._self, this._then);

  final _Login _self;
  final $Res Function(_Login) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? loginBody = null,}) {
  return _then(_Login(
loginBody: null == loginBody ? _self._loginBody : loginBody // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _GetUserData implements AuthEvent {
  const _GetUserData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetUserData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.getUserData()';
}


}




/// @nodoc
mixin _$AuthState {

 bool? get isLoading; bool? get isSignedUp; String? get message; UserModel? get loginResponse; bool? get isLoggedIn; Map<String, dynamic>? get userData;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSignedUp, isSignedUp) || other.isSignedUp == isSignedUp)&&(identical(other.message, message) || other.message == message)&&(identical(other.loginResponse, loginResponse) || other.loginResponse == loginResponse)&&(identical(other.isLoggedIn, isLoggedIn) || other.isLoggedIn == isLoggedIn)&&const DeepCollectionEquality().equals(other.userData, userData));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSignedUp,message,loginResponse,isLoggedIn,const DeepCollectionEquality().hash(userData));

@override
String toString() {
  return 'AuthState(isLoading: $isLoading, isSignedUp: $isSignedUp, message: $message, loginResponse: $loginResponse, isLoggedIn: $isLoggedIn, userData: $userData)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 bool? isLoading, bool? isSignedUp, String? message, UserModel? loginResponse, bool? isLoggedIn, Map<String, dynamic>? userData
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = freezed,Object? isSignedUp = freezed,Object? message = freezed,Object? loginResponse = freezed,Object? isLoggedIn = freezed,Object? userData = freezed,}) {
  return _then(_self.copyWith(
isLoading: freezed == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool?,isSignedUp: freezed == isSignedUp ? _self.isSignedUp : isSignedUp // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,loginResponse: freezed == loginResponse ? _self.loginResponse : loginResponse // ignore: cast_nullable_to_non_nullable
as UserModel?,isLoggedIn: freezed == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool?,userData: freezed == userData ? _self.userData : userData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? isLoading,  bool? isSignedUp,  String? message,  UserModel? loginResponse,  bool? isLoggedIn,  Map<String, dynamic>? userData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.isSignedUp,_that.message,_that.loginResponse,_that.isLoggedIn,_that.userData);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? isLoading,  bool? isSignedUp,  String? message,  UserModel? loginResponse,  bool? isLoggedIn,  Map<String, dynamic>? userData)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.isLoading,_that.isSignedUp,_that.message,_that.loginResponse,_that.isLoggedIn,_that.userData);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? isLoading,  bool? isSignedUp,  String? message,  UserModel? loginResponse,  bool? isLoggedIn,  Map<String, dynamic>? userData)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.isSignedUp,_that.message,_that.loginResponse,_that.isLoggedIn,_that.userData);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
  const _AuthState({this.isLoading, this.isSignedUp, this.message, this.loginResponse, this.isLoggedIn, final  Map<String, dynamic>? userData}): _userData = userData;
  

@override final  bool? isLoading;
@override final  bool? isSignedUp;
@override final  String? message;
@override final  UserModel? loginResponse;
@override final  bool? isLoggedIn;
 final  Map<String, dynamic>? _userData;
@override Map<String, dynamic>? get userData {
  final value = _userData;
  if (value == null) return null;
  if (_userData is EqualUnmodifiableMapView) return _userData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSignedUp, isSignedUp) || other.isSignedUp == isSignedUp)&&(identical(other.message, message) || other.message == message)&&(identical(other.loginResponse, loginResponse) || other.loginResponse == loginResponse)&&(identical(other.isLoggedIn, isLoggedIn) || other.isLoggedIn == isLoggedIn)&&const DeepCollectionEquality().equals(other._userData, _userData));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSignedUp,message,loginResponse,isLoggedIn,const DeepCollectionEquality().hash(_userData));

@override
String toString() {
  return 'AuthState(isLoading: $isLoading, isSignedUp: $isSignedUp, message: $message, loginResponse: $loginResponse, isLoggedIn: $isLoggedIn, userData: $userData)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 bool? isLoading, bool? isSignedUp, String? message, UserModel? loginResponse, bool? isLoggedIn, Map<String, dynamic>? userData
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = freezed,Object? isSignedUp = freezed,Object? message = freezed,Object? loginResponse = freezed,Object? isLoggedIn = freezed,Object? userData = freezed,}) {
  return _then(_AuthState(
isLoading: freezed == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool?,isSignedUp: freezed == isSignedUp ? _self.isSignedUp : isSignedUp // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,loginResponse: freezed == loginResponse ? _self.loginResponse : loginResponse // ignore: cast_nullable_to_non_nullable
as UserModel?,isLoggedIn: freezed == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool?,userData: freezed == userData ? _self._userData : userData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
