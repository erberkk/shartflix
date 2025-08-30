part of 'favorites_bloc.dart';

@freezed
class FavoritesState with _$FavoritesState {
  const factory FavoritesState.initial() = _Initial;

  const factory FavoritesState.loading() = _Loading;

  const factory FavoritesState.loaded({required List<Movie> favoriteMovies}) =
      _Loaded;

  const factory FavoritesState.refreshing() = _Refreshing;

  const factory FavoritesState.error({required String error}) = _Error;
}
