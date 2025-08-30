import 'package:logger/logger.dart';
import '../../app/logger.dart';
import '../../domain/entities/movie.dart';

class MovieCache {
  final Map<int, Movie> _movieCache = {};
  final Map<String, List<Movie>> _listCache = {};
  final Map<String, DateTime> _cacheTimestamps = {};

  static const Duration _cacheExpiry = Duration(minutes: 30);
  static const int _maxCacheSize = 1000;

  MovieCache();

  /// Cache a single movie
  void cacheMovie(Movie movie) {
    try {
      _movieCache[movie.id] = movie;
      _cacheTimestamps['movie_${movie.id}'] = DateTime.now();

      _cleanupIfNeeded();
    } catch (e) {
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error caching movie',
        requestId: null,
        context: {
          'movie_id': movie.id,
          'error': e.toString(),
          'operation': 'cache_movie',
        },
        error: e,
      );
    }
  }

  /// Cache a list of movies with a key
  void cacheMovieList(String key, List<Movie> movies) {
    try {
      _listCache[key] = List.from(movies); // Create a copy
      _cacheTimestamps[key] = DateTime.now();

      // Also cache individual movies
      for (final movie in movies) {
        _movieCache[movie.id] = movie;
        _cacheTimestamps['movie_${movie.id}'] = DateTime.now();
      }

      _cleanupIfNeeded();
    } catch (e) {
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error caching movie list',
        requestId: null,
        context: {
          'cache_key': key,
          'movie_count': movies.length,
          'error': e.toString(),
          'operation': 'cache_movie_list',
        },
        error: e,
      );
    }
  }

  /// Get cached movie by ID
  Movie? getCachedMovie(int movieId) {
    try {
      final key = 'movie_$movieId';

      if (!_isCacheValid(key)) {
        _movieCache.remove(movieId);
        _cacheTimestamps.remove(key);
        return null;
      }

      final movie = _movieCache[movieId];
      if (movie != null) {}

      return movie;
    } catch (e) {
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error getting cached movie',
        requestId: null,
        context: {
          'movie_id': movieId,
          'error': e.toString(),
          'operation': 'get_cached_movie',
        },
        error: e,
      );
      return null;
    }
  }

  /// Get cached movie list by key
  List<Movie>? getCachedMovieList(String key) {
    try {
      if (!_isCacheValid(key)) {
        _listCache.remove(key);
        _cacheTimestamps.remove(key);
        return null;
      }

      final movies = _listCache[key];
      if (movies != null) {
        return List.from(movies); // Return a copy
      }

      return null;
    } catch (e) {
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error getting cached movie list',
        requestId: null,
        context: {
          'cache_key': key,
          'error': e.toString(),
          'operation': 'get_cached_movie_list',
        },
        error: e,
      );
      return null;
    }
  }

  /// Get multiple movies by IDs from cache
  List<Movie> getCachedMovies(List<int> movieIds) {
    final List<Movie> cachedMovies = [];

    for (final id in movieIds) {
      final movie = getCachedMovie(id);
      if (movie != null) {
        cachedMovies.add(movie);
      }
    }

    if (cachedMovies.isNotEmpty) {}

    return cachedMovies;
  }

  /// Get missing movie IDs that are not in cache
  List<int> getMissingMovieIds(List<int> movieIds) {
    final missing = <int>[];

    for (final id in movieIds) {
      if (getCachedMovie(id) == null) {
        missing.add(id);
      }
    }

    return missing;
  }

  /// Check if cache entry is valid (not expired)
  bool _isCacheValid(String key) {
    final timestamp = _cacheTimestamps[key];
    if (timestamp == null) return false;

    return DateTime.now().difference(timestamp) < _cacheExpiry;
  }

  /// Clean up expired entries and limit cache size
  void _cleanupIfNeeded() {
    try {
      // Remove expired entries
      final now = DateTime.now();
      final expiredKeys = <String>[];

      _cacheTimestamps.forEach((key, timestamp) {
        if (now.difference(timestamp) >= _cacheExpiry) {
          expiredKeys.add(key);
        }
      });

      for (final key in expiredKeys) {
        _cacheTimestamps.remove(key);

        if (key.startsWith('movie_')) {
          final movieId = int.tryParse(key.substring(6));
          if (movieId != null) {
            _movieCache.remove(movieId);
          }
        } else {
          _listCache.remove(key);
        }
      }

      if (expiredKeys.isNotEmpty) {}

      // Limit cache size (remove oldest entries if too large)
      if (_movieCache.length > _maxCacheSize) {
        final sortedEntries =
            _cacheTimestamps.entries
                .where((e) => e.key.startsWith('movie_'))
                .toList()
              ..sort((a, b) => a.value.compareTo(b.value));

        final toRemove = sortedEntries.take(_movieCache.length - _maxCacheSize);

        for (final entry in toRemove) {
          final movieId = int.tryParse(entry.key.substring(6));
          if (movieId != null) {
            _movieCache.remove(movieId);
            _cacheTimestamps.remove(entry.key);
          }
        }
      }
    } catch (e) {
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error during cache cleanup',
        requestId: null,
        context: {
          'error': e.toString(),
          'operation': 'cache_cleanup',
        },
        error: e,
      );
    }
  }

  /// Clear all cached data
  void clearCache() {
    _movieCache.clear();
    _listCache.clear();
    _cacheTimestamps.clear();
  }

  /// Clear cached data for a specific key
  void clearCacheKey(String key) {
    _listCache.remove(key);
    _cacheTimestamps.remove(key);
  }

  /// Get cache statistics
  Map<String, dynamic> getCacheStats() {
    final now = DateTime.now();
    int validMovies = 0;
    int validLists = 0;

    _cacheTimestamps.forEach((key, timestamp) {
      if (now.difference(timestamp) < _cacheExpiry) {
        if (key.startsWith('movie_')) {
          validMovies++;
        } else {
          validLists++;
        }
      }
    });

    return {
      'total_movies': _movieCache.length,
      'total_lists': _listCache.length,
      'valid_movies': validMovies,
      'valid_lists': validLists,
      'cache_expiry_minutes': _cacheExpiry.inMinutes,
      'max_cache_size': _maxCacheSize,
    };
  }
}
