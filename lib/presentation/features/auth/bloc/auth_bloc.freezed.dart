// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthSignInRequestedImplCopyWith<$Res> {
  factory _$$AuthSignInRequestedImplCopyWith(
    _$AuthSignInRequestedImpl value,
    $Res Function(_$AuthSignInRequestedImpl) then,
  ) = __$$AuthSignInRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class __$$AuthSignInRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthSignInRequestedImpl>
    implements _$$AuthSignInRequestedImplCopyWith<$Res> {
  __$$AuthSignInRequestedImplCopyWithImpl(
    _$AuthSignInRequestedImpl _value,
    $Res Function(_$AuthSignInRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? email = null, Object? password = null}) {
    return _then(
      _$AuthSignInRequestedImpl(
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AuthSignInRequestedImpl implements AuthSignInRequested {
  const _$AuthSignInRequestedImpl({
    required this.email,
    required this.password,
  });

  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'AuthEvent.signInRequested(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSignInRequestedImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSignInRequestedImplCopyWith<_$AuthSignInRequestedImpl> get copyWith =>
      __$$AuthSignInRequestedImplCopyWithImpl<_$AuthSignInRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return signInRequested(email, password);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return signInRequested?.call(email, password);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signInRequested != null) {
      return signInRequested(email, password);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return signInRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return signInRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signInRequested != null) {
      return signInRequested(this);
    }
    return orElse();
  }
}

abstract class AuthSignInRequested implements AuthEvent {
  const factory AuthSignInRequested({
    required final String email,
    required final String password,
  }) = _$AuthSignInRequestedImpl;

  String get email;
  String get password;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthSignInRequestedImplCopyWith<_$AuthSignInRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthSignUpRequestedImplCopyWith<$Res> {
  factory _$$AuthSignUpRequestedImplCopyWith(
    _$AuthSignUpRequestedImpl value,
    $Res Function(_$AuthSignUpRequestedImpl) then,
  ) = __$$AuthSignUpRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email, String password, String? displayName});
}

/// @nodoc
class __$$AuthSignUpRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthSignUpRequestedImpl>
    implements _$$AuthSignUpRequestedImplCopyWith<$Res> {
  __$$AuthSignUpRequestedImplCopyWithImpl(
    _$AuthSignUpRequestedImpl _value,
    $Res Function(_$AuthSignUpRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? displayName = freezed,
  }) {
    return _then(
      _$AuthSignUpRequestedImpl(
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: freezed == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$AuthSignUpRequestedImpl implements AuthSignUpRequested {
  const _$AuthSignUpRequestedImpl({
    required this.email,
    required this.password,
    this.displayName,
  });

  @override
  final String email;
  @override
  final String password;
  @override
  final String? displayName;

  @override
  String toString() {
    return 'AuthEvent.signUpRequested(email: $email, password: $password, displayName: $displayName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSignUpRequestedImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password, displayName);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSignUpRequestedImplCopyWith<_$AuthSignUpRequestedImpl> get copyWith =>
      __$$AuthSignUpRequestedImplCopyWithImpl<_$AuthSignUpRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return signUpRequested(email, password, displayName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return signUpRequested?.call(email, password, displayName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signUpRequested != null) {
      return signUpRequested(email, password, displayName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return signUpRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return signUpRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signUpRequested != null) {
      return signUpRequested(this);
    }
    return orElse();
  }
}

abstract class AuthSignUpRequested implements AuthEvent {
  const factory AuthSignUpRequested({
    required final String email,
    required final String password,
    final String? displayName,
  }) = _$AuthSignUpRequestedImpl;

  String get email;
  String get password;
  String? get displayName;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthSignUpRequestedImplCopyWith<_$AuthSignUpRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthSignOutRequestedImplCopyWith<$Res> {
  factory _$$AuthSignOutRequestedImplCopyWith(
    _$AuthSignOutRequestedImpl value,
    $Res Function(_$AuthSignOutRequestedImpl) then,
  ) = __$$AuthSignOutRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthSignOutRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthSignOutRequestedImpl>
    implements _$$AuthSignOutRequestedImplCopyWith<$Res> {
  __$$AuthSignOutRequestedImplCopyWithImpl(
    _$AuthSignOutRequestedImpl _value,
    $Res Function(_$AuthSignOutRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthSignOutRequestedImpl implements AuthSignOutRequested {
  const _$AuthSignOutRequestedImpl();

  @override
  String toString() {
    return 'AuthEvent.signOutRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSignOutRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return signOutRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return signOutRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signOutRequested != null) {
      return signOutRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return signOutRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return signOutRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (signOutRequested != null) {
      return signOutRequested(this);
    }
    return orElse();
  }
}

abstract class AuthSignOutRequested implements AuthEvent {
  const factory AuthSignOutRequested() = _$AuthSignOutRequestedImpl;
}

/// @nodoc
abstract class _$$AuthStatusChangedImplCopyWith<$Res> {
  factory _$$AuthStatusChangedImplCopyWith(
    _$AuthStatusChangedImpl value,
    $Res Function(_$AuthStatusChangedImpl) then,
  ) = __$$AuthStatusChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User? user});
}

/// @nodoc
class __$$AuthStatusChangedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthStatusChangedImpl>
    implements _$$AuthStatusChangedImplCopyWith<$Res> {
  __$$AuthStatusChangedImplCopyWithImpl(
    _$AuthStatusChangedImpl _value,
    $Res Function(_$AuthStatusChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = freezed}) {
    return _then(
      _$AuthStatusChangedImpl(
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }
}

/// @nodoc

class _$AuthStatusChangedImpl implements AuthStatusChanged {
  const _$AuthStatusChangedImpl({required this.user});

  @override
  final User? user;

  @override
  String toString() {
    return 'AuthEvent.authStatusChanged(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStatusChangedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStatusChangedImplCopyWith<_$AuthStatusChangedImpl> get copyWith =>
      __$$AuthStatusChangedImplCopyWithImpl<_$AuthStatusChangedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return authStatusChanged(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return authStatusChanged?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (authStatusChanged != null) {
      return authStatusChanged(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return authStatusChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return authStatusChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (authStatusChanged != null) {
      return authStatusChanged(this);
    }
    return orElse();
  }
}

abstract class AuthStatusChanged implements AuthEvent {
  const factory AuthStatusChanged({required final User? user}) =
      _$AuthStatusChangedImpl;

  User? get user;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthStatusChangedImplCopyWith<_$AuthStatusChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthCheckStatusImplCopyWith<$Res> {
  factory _$$AuthCheckStatusImplCopyWith(
    _$AuthCheckStatusImpl value,
    $Res Function(_$AuthCheckStatusImpl) then,
  ) = __$$AuthCheckStatusImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthCheckStatusImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$AuthCheckStatusImpl>
    implements _$$AuthCheckStatusImplCopyWith<$Res> {
  __$$AuthCheckStatusImplCopyWithImpl(
    _$AuthCheckStatusImpl _value,
    $Res Function(_$AuthCheckStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthCheckStatusImpl implements AuthCheckStatus {
  const _$AuthCheckStatusImpl();

  @override
  String toString() {
    return 'AuthEvent.checkAuthStatus()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthCheckStatusImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return checkAuthStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return checkAuthStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (checkAuthStatus != null) {
      return checkAuthStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return checkAuthStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return checkAuthStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (checkAuthStatus != null) {
      return checkAuthStatus(this);
    }
    return orElse();
  }
}

abstract class AuthCheckStatus implements AuthEvent {
  const factory AuthCheckStatus() = _$AuthCheckStatusImpl;
}

/// @nodoc
abstract class _$$PasswordResetRequestedImplCopyWith<$Res> {
  factory _$$PasswordResetRequestedImplCopyWith(
    _$PasswordResetRequestedImpl value,
    $Res Function(_$PasswordResetRequestedImpl) then,
  ) = __$$PasswordResetRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email});
}

/// @nodoc
class __$$PasswordResetRequestedImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$PasswordResetRequestedImpl>
    implements _$$PasswordResetRequestedImplCopyWith<$Res> {
  __$$PasswordResetRequestedImplCopyWithImpl(
    _$PasswordResetRequestedImpl _value,
    $Res Function(_$PasswordResetRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? email = null}) {
    return _then(
      _$PasswordResetRequestedImpl(
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$PasswordResetRequestedImpl implements PasswordResetRequested {
  const _$PasswordResetRequestedImpl({required this.email});

  @override
  final String email;

  @override
  String toString() {
    return 'AuthEvent.passwordResetRequested(email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordResetRequestedImpl &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordResetRequestedImplCopyWith<_$PasswordResetRequestedImpl>
  get copyWith =>
      __$$PasswordResetRequestedImplCopyWithImpl<_$PasswordResetRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String password) signInRequested,
    required TResult Function(
      String email,
      String password,
      String? displayName,
    )
    signUpRequested,
    required TResult Function() signOutRequested,
    required TResult Function(User? user) authStatusChanged,
    required TResult Function() checkAuthStatus,
    required TResult Function(String email) passwordResetRequested,
  }) {
    return passwordResetRequested(email);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String password)? signInRequested,
    TResult? Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult? Function()? signOutRequested,
    TResult? Function(User? user)? authStatusChanged,
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email)? passwordResetRequested,
  }) {
    return passwordResetRequested?.call(email);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String password)? signInRequested,
    TResult Function(String email, String password, String? displayName)?
    signUpRequested,
    TResult Function()? signOutRequested,
    TResult Function(User? user)? authStatusChanged,
    TResult Function()? checkAuthStatus,
    TResult Function(String email)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (passwordResetRequested != null) {
      return passwordResetRequested(email);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSignInRequested value) signInRequested,
    required TResult Function(AuthSignUpRequested value) signUpRequested,
    required TResult Function(AuthSignOutRequested value) signOutRequested,
    required TResult Function(AuthStatusChanged value) authStatusChanged,
    required TResult Function(AuthCheckStatus value) checkAuthStatus,
    required TResult Function(PasswordResetRequested value)
    passwordResetRequested,
  }) {
    return passwordResetRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSignInRequested value)? signInRequested,
    TResult? Function(AuthSignUpRequested value)? signUpRequested,
    TResult? Function(AuthSignOutRequested value)? signOutRequested,
    TResult? Function(AuthStatusChanged value)? authStatusChanged,
    TResult? Function(AuthCheckStatus value)? checkAuthStatus,
    TResult? Function(PasswordResetRequested value)? passwordResetRequested,
  }) {
    return passwordResetRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSignInRequested value)? signInRequested,
    TResult Function(AuthSignUpRequested value)? signUpRequested,
    TResult Function(AuthSignOutRequested value)? signOutRequested,
    TResult Function(AuthStatusChanged value)? authStatusChanged,
    TResult Function(AuthCheckStatus value)? checkAuthStatus,
    TResult Function(PasswordResetRequested value)? passwordResetRequested,
    required TResult orElse(),
  }) {
    if (passwordResetRequested != null) {
      return passwordResetRequested(this);
    }
    return orElse();
  }
}

abstract class PasswordResetRequested implements AuthEvent {
  const factory PasswordResetRequested({required final String email}) =
      _$PasswordResetRequestedImpl;

  String get email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PasswordResetRequestedImplCopyWith<_$PasswordResetRequestedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthUnauthenticatedImplCopyWith<$Res> {
  factory _$$AuthUnauthenticatedImplCopyWith(
    _$AuthUnauthenticatedImpl value,
    $Res Function(_$AuthUnauthenticatedImpl) then,
  ) = __$$AuthUnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthUnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthUnauthenticatedImpl>
    implements _$$AuthUnauthenticatedImplCopyWith<$Res> {
  __$$AuthUnauthenticatedImplCopyWithImpl(
    _$AuthUnauthenticatedImpl _value,
    $Res Function(_$AuthUnauthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthUnauthenticatedImpl implements AuthUnauthenticated {
  const _$AuthUnauthenticatedImpl();

  @override
  String toString() {
    return 'AuthState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthUnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class AuthUnauthenticated implements AuthState {
  const factory AuthUnauthenticated() = _$AuthUnauthenticatedImpl;
}

/// @nodoc
abstract class _$$AuthAuthenticatingImplCopyWith<$Res> {
  factory _$$AuthAuthenticatingImplCopyWith(
    _$AuthAuthenticatingImpl value,
    $Res Function(_$AuthAuthenticatingImpl) then,
  ) = __$$AuthAuthenticatingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthAuthenticatingImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthAuthenticatingImpl>
    implements _$$AuthAuthenticatingImplCopyWith<$Res> {
  __$$AuthAuthenticatingImplCopyWithImpl(
    _$AuthAuthenticatingImpl _value,
    $Res Function(_$AuthAuthenticatingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthAuthenticatingImpl implements AuthAuthenticating {
  const _$AuthAuthenticatingImpl();

  @override
  String toString() {
    return 'AuthState.authenticating()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthAuthenticatingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return authenticating();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return authenticating?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authenticating != null) {
      return authenticating();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return authenticating(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return authenticating?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authenticating != null) {
      return authenticating(this);
    }
    return orElse();
  }
}

abstract class AuthAuthenticating implements AuthState {
  const factory AuthAuthenticating() = _$AuthAuthenticatingImpl;
}

/// @nodoc
abstract class _$$AuthAuthenticatedImplCopyWith<$Res> {
  factory _$$AuthAuthenticatedImplCopyWith(
    _$AuthAuthenticatedImpl value,
    $Res Function(_$AuthAuthenticatedImpl) then,
  ) = __$$AuthAuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User user});
}

/// @nodoc
class __$$AuthAuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthAuthenticatedImpl>
    implements _$$AuthAuthenticatedImplCopyWith<$Res> {
  __$$AuthAuthenticatedImplCopyWithImpl(
    _$AuthAuthenticatedImpl _value,
    $Res Function(_$AuthAuthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = null}) {
    return _then(
      _$AuthAuthenticatedImpl(
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User,
      ),
    );
  }
}

/// @nodoc

class _$AuthAuthenticatedImpl implements AuthAuthenticated {
  const _$AuthAuthenticatedImpl({required this.user});

  @override
  final User user;

  @override
  String toString() {
    return 'AuthState.authenticated(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthAuthenticatedImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthAuthenticatedImplCopyWith<_$AuthAuthenticatedImpl> get copyWith =>
      __$$AuthAuthenticatedImplCopyWithImpl<_$AuthAuthenticatedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return authenticated(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return authenticated?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class AuthAuthenticated implements AuthState {
  const factory AuthAuthenticated({required final User user}) =
      _$AuthAuthenticatedImpl;

  User get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthAuthenticatedImplCopyWith<_$AuthAuthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthFailureImplCopyWith<$Res> {
  factory _$$AuthFailureImplCopyWith(
    _$AuthFailureImpl value,
    $Res Function(_$AuthFailureImpl) then,
  ) = __$$AuthFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$AuthFailureImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthFailureImpl>
    implements _$$AuthFailureImplCopyWith<$Res> {
  __$$AuthFailureImplCopyWithImpl(
    _$AuthFailureImpl _value,
    $Res Function(_$AuthFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$AuthFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AuthFailureImpl implements AuthFailure {
  const _$AuthFailureImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'AuthState.authFailure(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthFailureImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthFailureImplCopyWith<_$AuthFailureImpl> get copyWith =>
      __$$AuthFailureImplCopyWithImpl<_$AuthFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return authFailure(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return authFailure?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authFailure != null) {
      return authFailure(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return authFailure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return authFailure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (authFailure != null) {
      return authFailure(this);
    }
    return orElse();
  }
}

abstract class AuthFailure implements AuthState {
  const factory AuthFailure({required final String message}) =
      _$AuthFailureImpl;

  String get message;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthFailureImplCopyWith<_$AuthFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthPasswordResetInProgressImplCopyWith<$Res> {
  factory _$$AuthPasswordResetInProgressImplCopyWith(
    _$AuthPasswordResetInProgressImpl value,
    $Res Function(_$AuthPasswordResetInProgressImpl) then,
  ) = __$$AuthPasswordResetInProgressImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthPasswordResetInProgressImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthPasswordResetInProgressImpl>
    implements _$$AuthPasswordResetInProgressImplCopyWith<$Res> {
  __$$AuthPasswordResetInProgressImplCopyWithImpl(
    _$AuthPasswordResetInProgressImpl _value,
    $Res Function(_$AuthPasswordResetInProgressImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthPasswordResetInProgressImpl implements AuthPasswordResetInProgress {
  const _$AuthPasswordResetInProgressImpl();

  @override
  String toString() {
    return 'AuthState.passwordResetInProgress()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthPasswordResetInProgressImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return passwordResetInProgress();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return passwordResetInProgress?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (passwordResetInProgress != null) {
      return passwordResetInProgress();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return passwordResetInProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return passwordResetInProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (passwordResetInProgress != null) {
      return passwordResetInProgress(this);
    }
    return orElse();
  }
}

abstract class AuthPasswordResetInProgress implements AuthState {
  const factory AuthPasswordResetInProgress() =
      _$AuthPasswordResetInProgressImpl;
}

/// @nodoc
abstract class _$$AuthPasswordResetEmailSentImplCopyWith<$Res> {
  factory _$$AuthPasswordResetEmailSentImplCopyWith(
    _$AuthPasswordResetEmailSentImpl value,
    $Res Function(_$AuthPasswordResetEmailSentImpl) then,
  ) = __$$AuthPasswordResetEmailSentImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthPasswordResetEmailSentImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthPasswordResetEmailSentImpl>
    implements _$$AuthPasswordResetEmailSentImplCopyWith<$Res> {
  __$$AuthPasswordResetEmailSentImplCopyWithImpl(
    _$AuthPasswordResetEmailSentImpl _value,
    $Res Function(_$AuthPasswordResetEmailSentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthPasswordResetEmailSentImpl implements AuthPasswordResetEmailSent {
  const _$AuthPasswordResetEmailSentImpl();

  @override
  String toString() {
    return 'AuthState.passwordResetEmailSent()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthPasswordResetEmailSentImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() unauthenticated,
    required TResult Function() authenticating,
    required TResult Function(User user) authenticated,
    required TResult Function(String message) authFailure,
    required TResult Function() passwordResetInProgress,
    required TResult Function() passwordResetEmailSent,
  }) {
    return passwordResetEmailSent();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? unauthenticated,
    TResult? Function()? authenticating,
    TResult? Function(User user)? authenticated,
    TResult? Function(String message)? authFailure,
    TResult? Function()? passwordResetInProgress,
    TResult? Function()? passwordResetEmailSent,
  }) {
    return passwordResetEmailSent?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? unauthenticated,
    TResult Function()? authenticating,
    TResult Function(User user)? authenticated,
    TResult Function(String message)? authFailure,
    TResult Function()? passwordResetInProgress,
    TResult Function()? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (passwordResetEmailSent != null) {
      return passwordResetEmailSent();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthUnauthenticated value) unauthenticated,
    required TResult Function(AuthAuthenticating value) authenticating,
    required TResult Function(AuthAuthenticated value) authenticated,
    required TResult Function(AuthFailure value) authFailure,
    required TResult Function(AuthPasswordResetInProgress value)
    passwordResetInProgress,
    required TResult Function(AuthPasswordResetEmailSent value)
    passwordResetEmailSent,
  }) {
    return passwordResetEmailSent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthUnauthenticated value)? unauthenticated,
    TResult? Function(AuthAuthenticating value)? authenticating,
    TResult? Function(AuthAuthenticated value)? authenticated,
    TResult? Function(AuthFailure value)? authFailure,
    TResult? Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult? Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
  }) {
    return passwordResetEmailSent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthUnauthenticated value)? unauthenticated,
    TResult Function(AuthAuthenticating value)? authenticating,
    TResult Function(AuthAuthenticated value)? authenticated,
    TResult Function(AuthFailure value)? authFailure,
    TResult Function(AuthPasswordResetInProgress value)?
    passwordResetInProgress,
    TResult Function(AuthPasswordResetEmailSent value)? passwordResetEmailSent,
    required TResult orElse(),
  }) {
    if (passwordResetEmailSent != null) {
      return passwordResetEmailSent(this);
    }
    return orElse();
  }
}

abstract class AuthPasswordResetEmailSent implements AuthState {
  const factory AuthPasswordResetEmailSent() = _$AuthPasswordResetEmailSentImpl;
}
