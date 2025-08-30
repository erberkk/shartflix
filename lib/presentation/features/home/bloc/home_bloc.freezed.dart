// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$HomeEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventCopyWith<$Res> {
  factory $HomeEventCopyWith(HomeEvent value, $Res Function(HomeEvent) then) =
      _$HomeEventCopyWithImpl<$Res, HomeEvent>;
}

/// @nodoc
class _$HomeEventCopyWithImpl<$Res, $Val extends HomeEvent>
    implements $HomeEventCopyWith<$Res> {
  _$HomeEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$HomeRefreshedImplCopyWith<$Res> {
  factory _$$HomeRefreshedImplCopyWith(
    _$HomeRefreshedImpl value,
    $Res Function(_$HomeRefreshedImpl) then,
  ) = __$$HomeRefreshedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeRefreshedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeRefreshedImpl>
    implements _$$HomeRefreshedImplCopyWith<$Res> {
  __$$HomeRefreshedImplCopyWithImpl(
    _$HomeRefreshedImpl _value,
    $Res Function(_$HomeRefreshedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeRefreshedImpl implements HomeRefreshed {
  const _$HomeRefreshedImpl();

  @override
  String toString() {
    return 'HomeEvent.refreshed()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HomeRefreshedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return refreshed();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return refreshed?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (refreshed != null) {
      return refreshed();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return refreshed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return refreshed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (refreshed != null) {
      return refreshed(this);
    }
    return orElse();
  }
}

abstract class HomeRefreshed implements HomeEvent {
  const factory HomeRefreshed() = _$HomeRefreshedImpl;
}

/// @nodoc
abstract class _$$HomeFetchedNextChunkImplCopyWith<$Res> {
  factory _$$HomeFetchedNextChunkImplCopyWith(
    _$HomeFetchedNextChunkImpl value,
    $Res Function(_$HomeFetchedNextChunkImpl) then,
  ) = __$$HomeFetchedNextChunkImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeFetchedNextChunkImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeFetchedNextChunkImpl>
    implements _$$HomeFetchedNextChunkImplCopyWith<$Res> {
  __$$HomeFetchedNextChunkImplCopyWithImpl(
    _$HomeFetchedNextChunkImpl _value,
    $Res Function(_$HomeFetchedNextChunkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeFetchedNextChunkImpl implements HomeFetchedNextChunk {
  const _$HomeFetchedNextChunkImpl();

  @override
  String toString() {
    return 'HomeEvent.fetchedNextChunk()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeFetchedNextChunkImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return fetchedNextChunk();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return fetchedNextChunk?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (fetchedNextChunk != null) {
      return fetchedNextChunk();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return fetchedNextChunk(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return fetchedNextChunk?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (fetchedNextChunk != null) {
      return fetchedNextChunk(this);
    }
    return orElse();
  }
}

abstract class HomeFetchedNextChunk implements HomeEvent {
  const factory HomeFetchedNextChunk() = _$HomeFetchedNextChunkImpl;
}

/// @nodoc
abstract class _$$HomeFavoriteToggledImplCopyWith<$Res> {
  factory _$$HomeFavoriteToggledImplCopyWith(
    _$HomeFavoriteToggledImpl value,
    $Res Function(_$HomeFavoriteToggledImpl) then,
  ) = __$$HomeFavoriteToggledImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int movieId});
}

/// @nodoc
class __$$HomeFavoriteToggledImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeFavoriteToggledImpl>
    implements _$$HomeFavoriteToggledImplCopyWith<$Res> {
  __$$HomeFavoriteToggledImplCopyWithImpl(
    _$HomeFavoriteToggledImpl _value,
    $Res Function(_$HomeFavoriteToggledImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? movieId = null}) {
    return _then(
      _$HomeFavoriteToggledImpl(
        null == movieId
            ? _value.movieId
            : movieId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$HomeFavoriteToggledImpl implements HomeFavoriteToggled {
  const _$HomeFavoriteToggledImpl(this.movieId);

  @override
  final int movieId;

  @override
  String toString() {
    return 'HomeEvent.favoriteToggled(movieId: $movieId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeFavoriteToggledImpl &&
            (identical(other.movieId, movieId) || other.movieId == movieId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, movieId);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeFavoriteToggledImplCopyWith<_$HomeFavoriteToggledImpl> get copyWith =>
      __$$HomeFavoriteToggledImplCopyWithImpl<_$HomeFavoriteToggledImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return favoriteToggled(movieId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return favoriteToggled?.call(movieId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (favoriteToggled != null) {
      return favoriteToggled(movieId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return favoriteToggled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return favoriteToggled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (favoriteToggled != null) {
      return favoriteToggled(this);
    }
    return orElse();
  }
}

abstract class HomeFavoriteToggled implements HomeEvent {
  const factory HomeFavoriteToggled(final int movieId) =
      _$HomeFavoriteToggledImpl;

  int get movieId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeFavoriteToggledImplCopyWith<_$HomeFavoriteToggledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeSearchQueryChangedImplCopyWith<$Res> {
  factory _$$HomeSearchQueryChangedImplCopyWith(
    _$HomeSearchQueryChangedImpl value,
    $Res Function(_$HomeSearchQueryChangedImpl) then,
  ) = __$$HomeSearchQueryChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? query});
}

/// @nodoc
class __$$HomeSearchQueryChangedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeSearchQueryChangedImpl>
    implements _$$HomeSearchQueryChangedImplCopyWith<$Res> {
  __$$HomeSearchQueryChangedImplCopyWithImpl(
    _$HomeSearchQueryChangedImpl _value,
    $Res Function(_$HomeSearchQueryChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? query = freezed}) {
    return _then(
      _$HomeSearchQueryChangedImpl(
        freezed == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$HomeSearchQueryChangedImpl implements HomeSearchQueryChanged {
  const _$HomeSearchQueryChangedImpl(this.query);

  @override
  final String? query;

  @override
  String toString() {
    return 'HomeEvent.searchQueryChanged(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeSearchQueryChangedImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeSearchQueryChangedImplCopyWith<_$HomeSearchQueryChangedImpl>
  get copyWith =>
      __$$HomeSearchQueryChangedImplCopyWithImpl<_$HomeSearchQueryChangedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return searchQueryChanged(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return searchQueryChanged?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (searchQueryChanged != null) {
      return searchQueryChanged(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return searchQueryChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return searchQueryChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (searchQueryChanged != null) {
      return searchQueryChanged(this);
    }
    return orElse();
  }
}

abstract class HomeSearchQueryChanged implements HomeEvent {
  const factory HomeSearchQueryChanged(final String? query) =
      _$HomeSearchQueryChangedImpl;

  String? get query;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeSearchQueryChangedImplCopyWith<_$HomeSearchQueryChangedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeGenreChangedImplCopyWith<$Res> {
  factory _$$HomeGenreChangedImplCopyWith(
    _$HomeGenreChangedImpl value,
    $Res Function(_$HomeGenreChangedImpl) then,
  ) = __$$HomeGenreChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? genreId});
}

/// @nodoc
class __$$HomeGenreChangedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeGenreChangedImpl>
    implements _$$HomeGenreChangedImplCopyWith<$Res> {
  __$$HomeGenreChangedImplCopyWithImpl(
    _$HomeGenreChangedImpl _value,
    $Res Function(_$HomeGenreChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? genreId = freezed}) {
    return _then(
      _$HomeGenreChangedImpl(
        freezed == genreId
            ? _value.genreId
            : genreId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$HomeGenreChangedImpl implements HomeGenreChanged {
  const _$HomeGenreChangedImpl(this.genreId);

  @override
  final int? genreId;

  @override
  String toString() {
    return 'HomeEvent.genreChanged(genreId: $genreId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeGenreChangedImpl &&
            (identical(other.genreId, genreId) || other.genreId == genreId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, genreId);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeGenreChangedImplCopyWith<_$HomeGenreChangedImpl> get copyWith =>
      __$$HomeGenreChangedImplCopyWithImpl<_$HomeGenreChangedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return genreChanged(genreId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return genreChanged?.call(genreId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (genreChanged != null) {
      return genreChanged(genreId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return genreChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return genreChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (genreChanged != null) {
      return genreChanged(this);
    }
    return orElse();
  }
}

abstract class HomeGenreChanged implements HomeEvent {
  const factory HomeGenreChanged(final int? genreId) = _$HomeGenreChangedImpl;

  int? get genreId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeGenreChangedImplCopyWith<_$HomeGenreChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeYearChangedImplCopyWith<$Res> {
  factory _$$HomeYearChangedImplCopyWith(
    _$HomeYearChangedImpl value,
    $Res Function(_$HomeYearChangedImpl) then,
  ) = __$$HomeYearChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? year});
}

/// @nodoc
class __$$HomeYearChangedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeYearChangedImpl>
    implements _$$HomeYearChangedImplCopyWith<$Res> {
  __$$HomeYearChangedImplCopyWithImpl(
    _$HomeYearChangedImpl _value,
    $Res Function(_$HomeYearChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? year = freezed}) {
    return _then(
      _$HomeYearChangedImpl(
        freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$HomeYearChangedImpl implements HomeYearChanged {
  const _$HomeYearChangedImpl(this.year);

  @override
  final int? year;

  @override
  String toString() {
    return 'HomeEvent.yearChanged(year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeYearChangedImpl &&
            (identical(other.year, year) || other.year == year));
  }

  @override
  int get hashCode => Object.hash(runtimeType, year);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeYearChangedImplCopyWith<_$HomeYearChangedImpl> get copyWith =>
      __$$HomeYearChangedImplCopyWithImpl<_$HomeYearChangedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return yearChanged(year);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return yearChanged?.call(year);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (yearChanged != null) {
      return yearChanged(year);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return yearChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return yearChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (yearChanged != null) {
      return yearChanged(this);
    }
    return orElse();
  }
}

abstract class HomeYearChanged implements HomeEvent {
  const factory HomeYearChanged(final int? year) = _$HomeYearChangedImpl;

  int? get year;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeYearChangedImplCopyWith<_$HomeYearChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeShowOnlyUnlikedChangedImplCopyWith<$Res> {
  factory _$$HomeShowOnlyUnlikedChangedImplCopyWith(
    _$HomeShowOnlyUnlikedChangedImpl value,
    $Res Function(_$HomeShowOnlyUnlikedChangedImpl) then,
  ) = __$$HomeShowOnlyUnlikedChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool show});
}

/// @nodoc
class __$$HomeShowOnlyUnlikedChangedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeShowOnlyUnlikedChangedImpl>
    implements _$$HomeShowOnlyUnlikedChangedImplCopyWith<$Res> {
  __$$HomeShowOnlyUnlikedChangedImplCopyWithImpl(
    _$HomeShowOnlyUnlikedChangedImpl _value,
    $Res Function(_$HomeShowOnlyUnlikedChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? show = null}) {
    return _then(
      _$HomeShowOnlyUnlikedChangedImpl(
        null == show
            ? _value.show
            : show // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$HomeShowOnlyUnlikedChangedImpl implements HomeShowOnlyUnlikedChanged {
  const _$HomeShowOnlyUnlikedChangedImpl(this.show);

  @override
  final bool show;

  @override
  String toString() {
    return 'HomeEvent.showOnlyUnlikedChanged(show: $show)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeShowOnlyUnlikedChangedImpl &&
            (identical(other.show, show) || other.show == show));
  }

  @override
  int get hashCode => Object.hash(runtimeType, show);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeShowOnlyUnlikedChangedImplCopyWith<_$HomeShowOnlyUnlikedChangedImpl>
  get copyWith =>
      __$$HomeShowOnlyUnlikedChangedImplCopyWithImpl<
        _$HomeShowOnlyUnlikedChangedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return showOnlyUnlikedChanged(show);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return showOnlyUnlikedChanged?.call(show);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (showOnlyUnlikedChanged != null) {
      return showOnlyUnlikedChanged(show);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return showOnlyUnlikedChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return showOnlyUnlikedChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (showOnlyUnlikedChanged != null) {
      return showOnlyUnlikedChanged(this);
    }
    return orElse();
  }
}

abstract class HomeShowOnlyUnlikedChanged implements HomeEvent {
  const factory HomeShowOnlyUnlikedChanged(final bool show) =
      _$HomeShowOnlyUnlikedChangedImpl;

  bool get show;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeShowOnlyUnlikedChangedImplCopyWith<_$HomeShowOnlyUnlikedChangedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeFiltersClearedImplCopyWith<$Res> {
  factory _$$HomeFiltersClearedImplCopyWith(
    _$HomeFiltersClearedImpl value,
    $Res Function(_$HomeFiltersClearedImpl) then,
  ) = __$$HomeFiltersClearedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeFiltersClearedImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeFiltersClearedImpl>
    implements _$$HomeFiltersClearedImplCopyWith<$Res> {
  __$$HomeFiltersClearedImplCopyWithImpl(
    _$HomeFiltersClearedImpl _value,
    $Res Function(_$HomeFiltersClearedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeFiltersClearedImpl implements HomeFiltersCleared {
  const _$HomeFiltersClearedImpl();

  @override
  String toString() {
    return 'HomeEvent.filtersCleared()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HomeFiltersClearedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return filtersCleared();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return filtersCleared?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (filtersCleared != null) {
      return filtersCleared();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return filtersCleared(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return filtersCleared?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (filtersCleared != null) {
      return filtersCleared(this);
    }
    return orElse();
  }
}

abstract class HomeFiltersCleared implements HomeEvent {
  const factory HomeFiltersCleared() = _$HomeFiltersClearedImpl;
}

/// @nodoc
abstract class _$$HomeClearErrorImplCopyWith<$Res> {
  factory _$$HomeClearErrorImplCopyWith(
    _$HomeClearErrorImpl value,
    $Res Function(_$HomeClearErrorImpl) then,
  ) = __$$HomeClearErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeClearErrorImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$HomeClearErrorImpl>
    implements _$$HomeClearErrorImplCopyWith<$Res> {
  __$$HomeClearErrorImplCopyWithImpl(
    _$HomeClearErrorImpl _value,
    $Res Function(_$HomeClearErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeClearErrorImpl implements HomeClearError {
  const _$HomeClearErrorImpl();

  @override
  String toString() {
    return 'HomeEvent.clearError()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HomeClearErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() refreshed,
    required TResult Function() fetchedNextChunk,
    required TResult Function(int movieId) favoriteToggled,
    required TResult Function(String? query) searchQueryChanged,
    required TResult Function(int? genreId) genreChanged,
    required TResult Function(int? year) yearChanged,
    required TResult Function(bool show) showOnlyUnlikedChanged,
    required TResult Function() filtersCleared,
    required TResult Function() clearError,
  }) {
    return clearError();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? refreshed,
    TResult? Function()? fetchedNextChunk,
    TResult? Function(int movieId)? favoriteToggled,
    TResult? Function(String? query)? searchQueryChanged,
    TResult? Function(int? genreId)? genreChanged,
    TResult? Function(int? year)? yearChanged,
    TResult? Function(bool show)? showOnlyUnlikedChanged,
    TResult? Function()? filtersCleared,
    TResult? Function()? clearError,
  }) {
    return clearError?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? refreshed,
    TResult Function()? fetchedNextChunk,
    TResult Function(int movieId)? favoriteToggled,
    TResult Function(String? query)? searchQueryChanged,
    TResult Function(int? genreId)? genreChanged,
    TResult Function(int? year)? yearChanged,
    TResult Function(bool show)? showOnlyUnlikedChanged,
    TResult Function()? filtersCleared,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    if (clearError != null) {
      return clearError();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeRefreshed value) refreshed,
    required TResult Function(HomeFetchedNextChunk value) fetchedNextChunk,
    required TResult Function(HomeFavoriteToggled value) favoriteToggled,
    required TResult Function(HomeSearchQueryChanged value) searchQueryChanged,
    required TResult Function(HomeGenreChanged value) genreChanged,
    required TResult Function(HomeYearChanged value) yearChanged,
    required TResult Function(HomeShowOnlyUnlikedChanged value)
    showOnlyUnlikedChanged,
    required TResult Function(HomeFiltersCleared value) filtersCleared,
    required TResult Function(HomeClearError value) clearError,
  }) {
    return clearError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeRefreshed value)? refreshed,
    TResult? Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult? Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult? Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(HomeGenreChanged value)? genreChanged,
    TResult? Function(HomeYearChanged value)? yearChanged,
    TResult? Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult? Function(HomeFiltersCleared value)? filtersCleared,
    TResult? Function(HomeClearError value)? clearError,
  }) {
    return clearError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeRefreshed value)? refreshed,
    TResult Function(HomeFetchedNextChunk value)? fetchedNextChunk,
    TResult Function(HomeFavoriteToggled value)? favoriteToggled,
    TResult Function(HomeSearchQueryChanged value)? searchQueryChanged,
    TResult Function(HomeGenreChanged value)? genreChanged,
    TResult Function(HomeYearChanged value)? yearChanged,
    TResult Function(HomeShowOnlyUnlikedChanged value)? showOnlyUnlikedChanged,
    TResult Function(HomeFiltersCleared value)? filtersCleared,
    TResult Function(HomeClearError value)? clearError,
    required TResult orElse(),
  }) {
    if (clearError != null) {
      return clearError(this);
    }
    return orElse();
  }
}

abstract class HomeClearError implements HomeEvent {
  const factory HomeClearError() = _$HomeClearErrorImpl;
}

/// @nodoc
mixin _$HomeState {
  List<Movie> get items => throw _privateConstructorUsedError;
  List<Movie> get filteredItems => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;
  Set<int> get favorites => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get searchQuery => throw _privateConstructorUsedError;
  int? get selectedGenre => throw _privateConstructorUsedError;
  int? get selectedYear => throw _privateConstructorUsedError;
  bool get showOnlyUnliked => throw _privateConstructorUsedError;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call({
    List<Movie> items,
    List<Movie> filteredItems,
    bool isLoading,
    bool hasMore,
    Set<int> favorites,
    String? error,
    String? searchQuery,
    int? selectedGenre,
    int? selectedYear,
    bool showOnlyUnliked,
  });
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? filteredItems = null,
    Object? isLoading = null,
    Object? hasMore = null,
    Object? favorites = null,
    Object? error = freezed,
    Object? searchQuery = freezed,
    Object? selectedGenre = freezed,
    Object? selectedYear = freezed,
    Object? showOnlyUnliked = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<Movie>,
            filteredItems: null == filteredItems
                ? _value.filteredItems
                : filteredItems // ignore: cast_nullable_to_non_nullable
                      as List<Movie>,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            hasMore: null == hasMore
                ? _value.hasMore
                : hasMore // ignore: cast_nullable_to_non_nullable
                      as bool,
            favorites: null == favorites
                ? _value.favorites
                : favorites // ignore: cast_nullable_to_non_nullable
                      as Set<int>,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            searchQuery: freezed == searchQuery
                ? _value.searchQuery
                : searchQuery // ignore: cast_nullable_to_non_nullable
                      as String?,
            selectedGenre: freezed == selectedGenre
                ? _value.selectedGenre
                : selectedGenre // ignore: cast_nullable_to_non_nullable
                      as int?,
            selectedYear: freezed == selectedYear
                ? _value.selectedYear
                : selectedYear // ignore: cast_nullable_to_non_nullable
                      as int?,
            showOnlyUnliked: null == showOnlyUnliked
                ? _value.showOnlyUnliked
                : showOnlyUnliked // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(
    _$HomeStateImpl value,
    $Res Function(_$HomeStateImpl) then,
  ) = __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<Movie> items,
    List<Movie> filteredItems,
    bool isLoading,
    bool hasMore,
    Set<int> favorites,
    String? error,
    String? searchQuery,
    int? selectedGenre,
    int? selectedYear,
    bool showOnlyUnliked,
  });
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(
    _$HomeStateImpl _value,
    $Res Function(_$HomeStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? filteredItems = null,
    Object? isLoading = null,
    Object? hasMore = null,
    Object? favorites = null,
    Object? error = freezed,
    Object? searchQuery = freezed,
    Object? selectedGenre = freezed,
    Object? selectedYear = freezed,
    Object? showOnlyUnliked = null,
  }) {
    return _then(
      _$HomeStateImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Movie>,
        filteredItems: null == filteredItems
            ? _value._filteredItems
            : filteredItems // ignore: cast_nullable_to_non_nullable
                  as List<Movie>,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        hasMore: null == hasMore
            ? _value.hasMore
            : hasMore // ignore: cast_nullable_to_non_nullable
                  as bool,
        favorites: null == favorites
            ? _value._favorites
            : favorites // ignore: cast_nullable_to_non_nullable
                  as Set<int>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        searchQuery: freezed == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String?,
        selectedGenre: freezed == selectedGenre
            ? _value.selectedGenre
            : selectedGenre // ignore: cast_nullable_to_non_nullable
                  as int?,
        selectedYear: freezed == selectedYear
            ? _value.selectedYear
            : selectedYear // ignore: cast_nullable_to_non_nullable
                  as int?,
        showOnlyUnliked: null == showOnlyUnliked
            ? _value.showOnlyUnliked
            : showOnlyUnliked // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl({
    final List<Movie> items = const [],
    final List<Movie> filteredItems = const [],
    this.isLoading = false,
    this.hasMore = true,
    final Set<int> favorites = const <int>{},
    this.error,
    this.searchQuery,
    this.selectedGenre,
    this.selectedYear,
    this.showOnlyUnliked = false,
  }) : _items = items,
       _filteredItems = filteredItems,
       _favorites = favorites;

  final List<Movie> _items;
  @override
  @JsonKey()
  List<Movie> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<Movie> _filteredItems;
  @override
  @JsonKey()
  List<Movie> get filteredItems {
    if (_filteredItems is EqualUnmodifiableListView) return _filteredItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredItems);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool hasMore;
  final Set<int> _favorites;
  @override
  @JsonKey()
  Set<int> get favorites {
    if (_favorites is EqualUnmodifiableSetView) return _favorites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_favorites);
  }

  @override
  final String? error;
  @override
  final String? searchQuery;
  @override
  final int? selectedGenre;
  @override
  final int? selectedYear;
  @override
  @JsonKey()
  final bool showOnlyUnliked;

  @override
  String toString() {
    return 'HomeState(items: $items, filteredItems: $filteredItems, isLoading: $isLoading, hasMore: $hasMore, favorites: $favorites, error: $error, searchQuery: $searchQuery, selectedGenre: $selectedGenre, selectedYear: $selectedYear, showOnlyUnliked: $showOnlyUnliked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(
              other._filteredItems,
              _filteredItems,
            ) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            const DeepCollectionEquality().equals(
              other._favorites,
              _favorites,
            ) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.selectedGenre, selectedGenre) ||
                other.selectedGenre == selectedGenre) &&
            (identical(other.selectedYear, selectedYear) ||
                other.selectedYear == selectedYear) &&
            (identical(other.showOnlyUnliked, showOnlyUnliked) ||
                other.showOnlyUnliked == showOnlyUnliked));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    const DeepCollectionEquality().hash(_filteredItems),
    isLoading,
    hasMore,
    const DeepCollectionEquality().hash(_favorites),
    error,
    searchQuery,
    selectedGenre,
    selectedYear,
    showOnlyUnliked,
  );

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState({
    final List<Movie> items,
    final List<Movie> filteredItems,
    final bool isLoading,
    final bool hasMore,
    final Set<int> favorites,
    final String? error,
    final String? searchQuery,
    final int? selectedGenre,
    final int? selectedYear,
    final bool showOnlyUnliked,
  }) = _$HomeStateImpl;

  @override
  List<Movie> get items;
  @override
  List<Movie> get filteredItems;
  @override
  bool get isLoading;
  @override
  bool get hasMore;
  @override
  Set<int> get favorites;
  @override
  String? get error;
  @override
  String? get searchQuery;
  @override
  int? get selectedGenre;
  @override
  int? get selectedYear;
  @override
  bool get showOnlyUnliked;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
