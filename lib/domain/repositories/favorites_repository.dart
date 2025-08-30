import '../entities/movie.dart';

abstract class FavoritesRepository {
  Future<List<Movie>> getFavoriteMovies();
  Future<void> addToFavorites(Movie movie);
  Future<void> removeFromFavorites(int movieId);
  Future<bool> isFavorite(int movieId);
}
