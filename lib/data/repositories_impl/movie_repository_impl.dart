import 'package:logger/logger.dart';
import '../../app/logger.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../remote/tmdb_api.dart';
import '../local/movie_cache.dart';
import '../local/prefs.dart';
import '../models/movie_mapper.dart';

class MovieRepositoryImpl implements MovieRepository {
  final TmdbApi _tmdbApi;
  final MovieCache _movieCache;
  final Prefs _prefs;

  int _currentPage = 1;
  int _currentChunkIndex = 0;
  int _totalPages = 1;
  List<Movie> _currentPageMovies = [];
  bool _isLoadingPage = false;

  static const int _moviesPerPage = 20;
  static const int _moviesPerChunk = 5;
  static const int _chunksPerPage = _moviesPerPage ~/ _moviesPerChunk;

  MovieRepositoryImpl(
    this._tmdbApi,
    this._movieCache,
    this._prefs,
  );

  @override
  Future<List<Movie>> fetchNextChunk() async {
    try {
      if (_currentPageMovies.isEmpty || _currentChunkIndex >= _chunksPerPage) {
        await _loadNextPage();
      }

      final startIndex = _currentChunkIndex * _moviesPerChunk;
      final endIndex = (startIndex + _moviesPerChunk).clamp(
        0,
        _currentPageMovies.length,
      );

      if (startIndex >= _currentPageMovies.length) {
        return [];
      }

      final chunk = _currentPageMovies.sublist(startIndex, endIndex);
      _currentChunkIndex++;

      return chunk;
    } catch (e, stackTrace) {
      // Log movie chunk fetching error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching next chunk',
        requestId: null,
        context: {
          'action': 'movie_chunk_fetch_error',
          'current_page': _currentPage,
          'current_chunk_index': _currentChunkIndex,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<List<Movie>> fetchByIds(List<int> ids) async {
    try {
      if (ids.isEmpty) return [];

      final cachedMovies = _movieCache.getCachedMovies(ids);
      final missingIds = _movieCache.getMissingMovieIds(ids);

      List<Movie> allMovies = List.from(cachedMovies);

      if (missingIds.isNotEmpty) {
        final language = _getLanguageCode();
        final movieDtos = await _tmdbApi.getMoviesByIds(
          movieIds: missingIds,
          language: language,
        );

        final fetchedMovies = movieDtos.toEntityList();

        for (final movie in fetchedMovies) {
          _movieCache.cacheMovie(movie);
        }

        allMovies.addAll(fetchedMovies);
      }

      allMovies.sort((a, b) {
        final aIndex = ids.indexOf(a.id);
        final bIndex = ids.indexOf(b.id);
        return aIndex.compareTo(bIndex);
      });

      return allMovies;
    } catch (e, stackTrace) {
      // Log movie fetch by IDs error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching movies by IDs',
        requestId: null,
        context: {
          'action': 'movie_fetch_by_ids_error',
          'requested_ids_count': ids.length,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<Movie> getMovieDetails(int movieId) async {
    try {
      final cachedMovie = _movieCache.getCachedMovie(movieId);
      if (cachedMovie != null) {
        return cachedMovie;
      }

      final language = _getLanguageCode();
      final movieDto = await _tmdbApi.getMovieDetails(
        movieId: movieId,
        language: language,
      );

      final movie = movieDto.toEntity();

      _movieCache.cacheMovie(movie);

      return movie;
    } catch (e, stackTrace) {
      // Log movie details fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching movie details for ID $movieId',
        requestId: null,
        context: {
          'action': 'movie_details_fetch_error',
          'movie_id': movieId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    try {
      if (query.trim().isEmpty) return [];

      final cacheKey = 'search_${query.toLowerCase()}_$page';
      final cachedResults = _movieCache.getCachedMovieList(cacheKey);
      if (cachedResults != null) {
        return cachedResults;
      }

      final language = _getLanguageCode();
      final response = await _tmdbApi.searchMovies(
        query: query,
        page: page,
        language: language,
      );

      final movies = response.results.toEntityList();

      _movieCache.cacheMovieList(cacheKey, movies);

      return movies;
    } catch (e, stackTrace) {
      // Log movie search error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error searching movies with query "$query"',
        requestId: null,
        context: {
          'action': 'movie_search_error',
          'search_query': query,
          'page': page,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  void resetPagination() {
    _currentPage = 1;
    _currentChunkIndex = 0;
    _totalPages = 1;
    _currentPageMovies.clear();
    _isLoadingPage = false;
  }

  @override
  bool get hasMoreMovies {
    return _currentChunkIndex < _chunksPerPage || _currentPage < _totalPages;
  }

  @override
  int get currentPage => _currentPage;

  @override
  int get currentChunkIndex => _currentChunkIndex;

  /// Load next page from TMDB API
  Future<void> _loadNextPage() async {
    if (_isLoadingPage || _currentPage > _totalPages) {
      return;
    }

    _isLoadingPage = true;

    try {
      final cacheKey = 'discover_page_$_currentPage';
      final cachedMovies = _movieCache.getCachedMovieList(cacheKey);

      if (cachedMovies != null) {
        _currentPageMovies = cachedMovies;
        _currentChunkIndex = 0;
        return;
      }

      final language = _getLanguageCode();
      final response = await _tmdbApi.discoverMovies(
        page: _currentPage,
        language: language,
      );

      _currentPageMovies = response.results.toEntityList();
      _totalPages = response.totalPages;
      _currentChunkIndex = 0;

      _movieCache.cacheMovieList(cacheKey, _currentPageMovies);

      _currentPage++;
    } finally {
      _isLoadingPage = false;
    }
  }

  String _getLanguageCode() {
    final locale = _prefs.getLanguage();
    switch (locale) {
      case 'tr':
        return 'tr-TR';
      case 'en':
      default:
        return 'en-US';
    }
  }
}
