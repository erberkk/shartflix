// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FavoritesEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(Movie movie) addRequested,
    required TResult Function(Movie movie) removeRequested,
    required TResult Function() refreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(Movie movie)? addRequested,
    TResult? Function(Movie movie)? removeRequested,
    TResult? Function()? refreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(Movie movie)? addRequested,
    TResult Function(Movie movie)? removeRequested,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FavoritesLoadRequested value) loadRequested,
    required TResult Function(FavoritesAddRequested value) addRequested,
    required TResult Function(FavoritesRemoveRequested value) removeRequested,
    required TResult Function(FavoritesRefreshRequested value) refreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FavoritesLoadRequested value)? loadRequested,
    TResult? Function(FavoritesAddRequested value)? addRequested,
    TResult? Function(FavoritesRemoveRequested value)? removeRequested,
    TResult? Function(FavoritesRefreshRequested value)? refreshRequested,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FavoritesLoadRequested value)? loadRequested,
    TResult Function(FavoritesAddRequested value)? addRequested,
    TResult Function(FavoritesRemoveRequested value)? removeRequested,
    TResult Function(FavoritesRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavoritesEventCopyWith<$Res> {
  factory $FavoritesEventCopyWith(
    FavoritesEvent value,
    $Res Function(FavoritesEvent) then,
  ) = _$FavoritesEventCopyWithImpl<$Res, FavoritesEvent>;
}

/// @nodoc
class _$FavoritesEventCopyWithImpl<$Res, $Val extends FavoritesEvent>
    implements $FavoritesEventCopyWith<$Res> {
  _$FavoritesEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$FavoritesLoadRequestedImplCopyWith<$Res> {
  factory _$$FavoritesLoadRequestedImplCopyWith(
    _$FavoritesLoadRequestedImpl value,
    $Res Function(_$FavoritesLoadRequestedImpl) then,
  ) = __$$FavoritesLoadRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FavoritesLoadRequestedImplCopyWithImpl<$Res>
    extends _$FavoritesEventCopyWithImpl<$Res, _$FavoritesLoadRequestedImpl>
    implements _$$FavoritesLoadRequestedImplCopyWith<$Res> {
  __$$FavoritesLoadRequestedImplCopyWithImpl(
    _$FavoritesLoadRequestedImpl _value,
    $Res Function(_$FavoritesLoadRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FavoritesLoadRequestedImpl implements FavoritesLoadRequested {
  const _$FavoritesLoadRequestedImpl();

  @override
  String toString() {
    return 'FavoritesEvent.loadRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritesLoadRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(Movie movie) addRequested,
    required TResult Function(Movie movie) removeRequested,
    required TResult Function() refreshRequested,
  }) {
    return loadRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(Movie movie)? addRequested,
    TResult? Function(Movie movie)? removeRequested,
    TResult? Function()? refreshRequested,
  }) {
    return loadRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(Movie movie)? addRequested,
    TResult Function(Movie movie)? removeRequested,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) {
    if (loadRequested != null) {
      return loadRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FavoritesLoadRequested value) loadRequested,
    required TResult Function(FavoritesAddRequested value) addRequested,
    required TResult Function(FavoritesRemoveRequested value) removeRequested,
    required TResult Function(FavoritesRefreshRequested value) refreshRequested,
  }) {
    return loadRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FavoritesLoadRequested value)? loadRequested,
    TResult? Function(FavoritesAddRequested value)? addRequested,
    TResult? Function(FavoritesRemoveRequested value)? removeRequested,
    TResult? Function(FavoritesRefreshRequested value)? refreshRequested,
  }) {
    return loadRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FavoritesLoadRequested value)? loadRequested,
    TResult Function(FavoritesAddRequested value)? addRequested,
    TResult Function(FavoritesRemoveRequested value)? removeRequested,
    TResult Function(FavoritesRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (loadRequested != null) {
      return loadRequested(this);
    }
    return orElse();
  }
}

abstract class FavoritesLoadRequested implements FavoritesEvent {
  const factory FavoritesLoadRequested() = _$FavoritesLoadRequestedImpl;
}

/// @nodoc
abstract class _$$FavoritesAddRequestedImplCopyWith<$Res> {
  factory _$$FavoritesAddRequestedImplCopyWith(
    _$FavoritesAddRequestedImpl value,
    $Res Function(_$FavoritesAddRequestedImpl) then,
  ) = __$$FavoritesAddRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Movie movie});
}

/// @nodoc
class __$$FavoritesAddRequestedImplCopyWithImpl<$Res>
    extends _$FavoritesEventCopyWithImpl<$Res, _$FavoritesAddRequestedImpl>
    implements _$$FavoritesAddRequestedImplCopyWith<$Res> {
  __$$FavoritesAddRequestedImplCopyWithImpl(
    _$FavoritesAddRequestedImpl _value,
    $Res Function(_$FavoritesAddRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? movie = null}) {
    return _then(
      _$FavoritesAddRequestedImpl(
        movie: null == movie
            ? _value.movie
            : movie // ignore: cast_nullable_to_non_nullable
                  as Movie,
      ),
    );
  }
}

/// @nodoc

class _$FavoritesAddRequestedImpl implements FavoritesAddRequested {
  const _$FavoritesAddRequestedImpl({required this.movie});

  @override
  final Movie movie;

  @override
  String toString() {
    return 'FavoritesEvent.addRequested(movie: $movie)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritesAddRequestedImpl &&
            (identical(other.movie, movie) || other.movie == movie));
  }

  @override
  int get hashCode => Object.hash(runtimeType, movie);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FavoritesAddRequestedImplCopyWith<_$FavoritesAddRequestedImpl>
  get copyWith =>
      __$$FavoritesAddRequestedImplCopyWithImpl<_$FavoritesAddRequestedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(Movie movie) addRequested,
    required TResult Function(Movie movie) removeRequested,
    required TResult Function() refreshRequested,
  }) {
    return addRequested(movie);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(Movie movie)? addRequested,
    TResult? Function(Movie movie)? removeRequested,
    TResult? Function()? refreshRequested,
  }) {
    return addRequested?.call(movie);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(Movie movie)? addRequested,
    TResult Function(Movie movie)? removeRequested,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) {
    if (addRequested != null) {
      return addRequested(movie);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FavoritesLoadRequested value) loadRequested,
    required TResult Function(FavoritesAddRequested value) addRequested,
    required TResult Function(FavoritesRemoveRequested value) removeRequested,
    required TResult Function(FavoritesRefreshRequested value) refreshRequested,
  }) {
    return addRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FavoritesLoadRequested value)? loadRequested,
    TResult? Function(FavoritesAddRequested value)? addRequested,
    TResult? Function(FavoritesRemoveRequested value)? removeRequested,
    TResult? Function(FavoritesRefreshRequested value)? refreshRequested,
  }) {
    return addRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FavoritesLoadRequested value)? loadRequested,
    TResult Function(FavoritesAddRequested value)? addRequested,
    TResult Function(FavoritesRemoveRequested value)? removeRequested,
    TResult Function(FavoritesRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (addRequested != null) {
      return addRequested(this);
    }
    return orElse();
  }
}

abstract class FavoritesAddRequested implements FavoritesEvent {
  const factory FavoritesAddRequested({required final Movie movie}) =
      _$FavoritesAddRequestedImpl;

  Movie get movie;

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FavoritesAddRequestedImplCopyWith<_$FavoritesAddRequestedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FavoritesRemoveRequestedImplCopyWith<$Res> {
  factory _$$FavoritesRemoveRequestedImplCopyWith(
    _$FavoritesRemoveRequestedImpl value,
    $Res Function(_$FavoritesRemoveRequestedImpl) then,
  ) = __$$FavoritesRemoveRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Movie movie});
}

/// @nodoc
class __$$FavoritesRemoveRequestedImplCopyWithImpl<$Res>
    extends _$FavoritesEventCopyWithImpl<$Res, _$FavoritesRemoveRequestedImpl>
    implements _$$FavoritesRemoveRequestedImplCopyWith<$Res> {
  __$$FavoritesRemoveRequestedImplCopyWithImpl(
    _$FavoritesRemoveRequestedImpl _value,
    $Res Function(_$FavoritesRemoveRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? movie = null}) {
    return _then(
      _$FavoritesRemoveRequestedImpl(
        movie: null == movie
            ? _value.movie
            : movie // ignore: cast_nullable_to_non_nullable
                  as Movie,
      ),
    );
  }
}

/// @nodoc

class _$FavoritesRemoveRequestedImpl implements FavoritesRemoveRequested {
  const _$FavoritesRemoveRequestedImpl({required this.movie});

  @override
  final Movie movie;

  @override
  String toString() {
    return 'FavoritesEvent.removeRequested(movie: $movie)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritesRemoveRequestedImpl &&
            (identical(other.movie, movie) || other.movie == movie));
  }

  @override
  int get hashCode => Object.hash(runtimeType, movie);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FavoritesRemoveRequestedImplCopyWith<_$FavoritesRemoveRequestedImpl>
  get copyWith =>
      __$$FavoritesRemoveRequestedImplCopyWithImpl<
        _$FavoritesRemoveRequestedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(Movie movie) addRequested,
    required TResult Function(Movie movie) removeRequested,
    required TResult Function() refreshRequested,
  }) {
    return removeRequested(movie);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(Movie movie)? addRequested,
    TResult? Function(Movie movie)? removeRequested,
    TResult? Function()? refreshRequested,
  }) {
    return removeRequested?.call(movie);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(Movie movie)? addRequested,
    TResult Function(Movie movie)? removeRequested,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) {
    if (removeRequested != null) {
      return removeRequested(movie);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FavoritesLoadRequested value) loadRequested,
    required TResult Function(FavoritesAddRequested value) addRequested,
    required TResult Function(FavoritesRemoveRequested value) removeRequested,
    required TResult Function(FavoritesRefreshRequested value) refreshRequested,
  }) {
    return removeRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FavoritesLoadRequested value)? loadRequested,
    TResult? Function(FavoritesAddRequested value)? addRequested,
    TResult? Function(FavoritesRemoveRequested value)? removeRequested,
    TResult? Function(FavoritesRefreshRequested value)? refreshRequested,
  }) {
    return removeRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FavoritesLoadRequested value)? loadRequested,
    TResult Function(FavoritesAddRequested value)? addRequested,
    TResult Function(FavoritesRemoveRequested value)? removeRequested,
    TResult Function(FavoritesRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (removeRequested != null) {
      return removeRequested(this);
    }
    return orElse();
  }
}

abstract class FavoritesRemoveRequested implements FavoritesEvent {
  const factory FavoritesRemoveRequested({required final Movie movie}) =
      _$FavoritesRemoveRequestedImpl;

  Movie get movie;

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FavoritesRemoveRequestedImplCopyWith<_$FavoritesRemoveRequestedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FavoritesRefreshRequestedImplCopyWith<$Res> {
  factory _$$FavoritesRefreshRequestedImplCopyWith(
    _$FavoritesRefreshRequestedImpl value,
    $Res Function(_$FavoritesRefreshRequestedImpl) then,
  ) = __$$FavoritesRefreshRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FavoritesRefreshRequestedImplCopyWithImpl<$Res>
    extends _$FavoritesEventCopyWithImpl<$Res, _$FavoritesRefreshRequestedImpl>
    implements _$$FavoritesRefreshRequestedImplCopyWith<$Res> {
  __$$FavoritesRefreshRequestedImplCopyWithImpl(
    _$FavoritesRefreshRequestedImpl _value,
    $Res Function(_$FavoritesRefreshRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FavoritesRefreshRequestedImpl implements FavoritesRefreshRequested {
  const _$FavoritesRefreshRequestedImpl();

  @override
  String toString() {
    return 'FavoritesEvent.refreshRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritesRefreshRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function(Movie movie) addRequested,
    required TResult Function(Movie movie) removeRequested,
    required TResult Function() refreshRequested,
  }) {
    return refreshRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function(Movie movie)? addRequested,
    TResult? Function(Movie movie)? removeRequested,
    TResult? Function()? refreshRequested,
  }) {
    return refreshRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function(Movie movie)? addRequested,
    TResult Function(Movie movie)? removeRequested,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) {
    if (refreshRequested != null) {
      return refreshRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FavoritesLoadRequested value) loadRequested,
    required TResult Function(FavoritesAddRequested value) addRequested,
    required TResult Function(FavoritesRemoveRequested value) removeRequested,
    required TResult Function(FavoritesRefreshRequested value) refreshRequested,
  }) {
    return refreshRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FavoritesLoadRequested value)? loadRequested,
    TResult? Function(FavoritesAddRequested value)? addRequested,
    TResult? Function(FavoritesRemoveRequested value)? removeRequested,
    TResult? Function(FavoritesRefreshRequested value)? refreshRequested,
  }) {
    return refreshRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FavoritesLoadRequested value)? loadRequested,
    TResult Function(FavoritesAddRequested value)? addRequested,
    TResult Function(FavoritesRemoveRequested value)? removeRequested,
    TResult Function(FavoritesRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (refreshRequested != null) {
      return refreshRequested(this);
    }
    return orElse();
  }
}

abstract class FavoritesRefreshRequested implements FavoritesEvent {
  const factory FavoritesRefreshRequested() = _$FavoritesRefreshRequestedImpl;
}

/// @nodoc
mixin _$FavoritesState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavoritesStateCopyWith<$Res> {
  factory $FavoritesStateCopyWith(
    FavoritesState value,
    $Res Function(FavoritesState) then,
  ) = _$FavoritesStateCopyWithImpl<$Res, FavoritesState>;
}

/// @nodoc
class _$FavoritesStateCopyWithImpl<$Res, $Val extends FavoritesState>
    implements $FavoritesStateCopyWith<$Res> {
  _$FavoritesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'FavoritesState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements FavoritesState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'FavoritesState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements FavoritesState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
    _$LoadedImpl value,
    $Res Function(_$LoadedImpl) then,
  ) = __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Movie> favoriteMovies});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
    _$LoadedImpl _value,
    $Res Function(_$LoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? favoriteMovies = null}) {
    return _then(
      _$LoadedImpl(
        favoriteMovies: null == favoriteMovies
            ? _value._favoriteMovies
            : favoriteMovies // ignore: cast_nullable_to_non_nullable
                  as List<Movie>,
      ),
    );
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl({required final List<Movie> favoriteMovies})
    : _favoriteMovies = favoriteMovies;

  final List<Movie> _favoriteMovies;
  @override
  List<Movie> get favoriteMovies {
    if (_favoriteMovies is EqualUnmodifiableListView) return _favoriteMovies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteMovies);
  }

  @override
  String toString() {
    return 'FavoritesState.loaded(favoriteMovies: $favoriteMovies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality().equals(
              other._favoriteMovies,
              _favoriteMovies,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_favoriteMovies),
  );

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) {
    return loaded(favoriteMovies);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) {
    return loaded?.call(favoriteMovies);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(favoriteMovies);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements FavoritesState {
  const factory _Loaded({required final List<Movie> favoriteMovies}) =
      _$LoadedImpl;

  List<Movie> get favoriteMovies;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshingImplCopyWith<$Res> {
  factory _$$RefreshingImplCopyWith(
    _$RefreshingImpl value,
    $Res Function(_$RefreshingImpl) then,
  ) = __$$RefreshingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshingImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$RefreshingImpl>
    implements _$$RefreshingImplCopyWith<$Res> {
  __$$RefreshingImplCopyWithImpl(
    _$RefreshingImpl _value,
    $Res Function(_$RefreshingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshingImpl implements _Refreshing {
  const _$RefreshingImpl();

  @override
  String toString() {
    return 'FavoritesState.refreshing()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) {
    return refreshing();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) {
    return refreshing?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (refreshing != null) {
      return refreshing();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) {
    return refreshing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) {
    return refreshing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (refreshing != null) {
      return refreshing(this);
    }
    return orElse();
  }
}

abstract class _Refreshing implements FavoritesState {
  const factory _Refreshing() = _$RefreshingImpl;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? error = null}) {
    return _then(
      _$ErrorImpl(
        error: null == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl({required this.error});

  @override
  final String error;

  @override
  String toString() {
    return 'FavoritesState.error(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Movie> favoriteMovies) loaded,
    required TResult Function() refreshing,
    required TResult Function(String error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Movie> favoriteMovies)? loaded,
    TResult? Function()? refreshing,
    TResult? Function(String error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Movie> favoriteMovies)? loaded,
    TResult Function()? refreshing,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Refreshing value) refreshing,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Refreshing value)? refreshing,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Refreshing value)? refreshing,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements FavoritesState {
  const factory _Error({required final String error}) = _$ErrorImpl;

  String get error;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
