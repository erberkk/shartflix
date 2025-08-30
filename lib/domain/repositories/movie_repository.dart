import '../entities/movie.dart';

abstract class MovieRepository {
  /// Fetch next chunk of movies (5 movies per chunk from 20-movie TMDB pages)
  Future<List<Movie>> fetchNextChunk();

  /// Fetch movies by IDs (for favorites)
  Future<List<Movie>> fetchByIds(List<int> ids);

  /// Get movie details by ID
  Future<Movie> getMovieDetails(int movieId);

  /// Search movies by query
  Future<List<Movie>> searchMovies(String query, {int page = 1});

  /// Reset pagination (start from beginning)
  void resetPagination();

  /// Check if more movies are available
  bool get hasMoreMovies;

  /// Get current page info
  int get currentPage;
  int get currentChunkIndex;
}
