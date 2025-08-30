import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import '../models/movie_dto.dart';

class TmdbApi {
  final Dio _dio;
  late final String _readToken;
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  TmdbApi(this._dio) {
    _readToken = dotenv.env['TMDB_READ_TOKEN'] ?? '';

    _dio.options.baseUrl = _baseUrl;
    _dio.options.headers = {
      'Authorization': 'Bearer $_readToken',
      'Content-Type': 'application/json',
    };
  }

  Future<TmdbMovieResponse> discoverMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    try {
      final response = await _dio.get(
        '/discover/movie',
        queryParameters: {
          'page': page,
          'language': language,
          'sort_by': 'popularity.desc',
        },
      );

      return TmdbMovieResponse.fromJson(response.data);
    } catch (e, stackTrace) {
      // Log discover movies error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching discover movies',
        requestId: null,
        context: {
          'action': 'discover_movies_error',
          'page': page,
          'language': language,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<MovieDto> getMovieDetails({
    required int movieId,
    String language = 'en-US',
  }) async {
    try {
      final response = await _dio.get(
        '/movie/$movieId',
        queryParameters: {'language': language},
      );

      return MovieDto.fromJson(response.data);
    } catch (e, stackTrace) {
      // Log movie details fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching movie details for ID $movieId',
        requestId: null,
        context: {
          'action': 'movie_details_fetch_error',
          'movie_id': movieId,
          'language': language,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<TmdbMovieResponse> searchMovies({
    required String query,
    int page = 1,
    String language = 'en-US',
  }) async {
    try {
      final response = await _dio.get(
        '/search/movie',
        queryParameters: {'query': query, 'page': page, 'language': language},
      );

      return TmdbMovieResponse.fromJson(response.data);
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
          'language': language,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<List<MovieDto>> getMoviesByIds({
    required List<int> movieIds,
    String language = 'en-US',
  }) async {
    try {
      final List<MovieDto> movies = [];

      final futures = movieIds.map(
        (id) => getMovieDetails(movieId: id, language: language),
      );

      final results = await Future.wait(futures, eagerError: false);

      for (int i = 0; i < results.length; i++) {
        try {
          movies.add(results[i]);
        } catch (e) {
          // Log individual movie fetch warning
          AppLogger.instance.logWithContext(
            Level.warning,
            'Failed to fetch movie with ID ${movieIds[i]}',
            requestId: null,
            context: {
              'action': 'individual_movie_fetch_warning',
              'movie_id': movieIds[i],
              'error_message': e.toString(),
            },
            error: e,
          );
        }
      }

      return movies;
    } catch (e, stackTrace) {
      // Log movies by IDs fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching movies by IDs',
        requestId: null,
        context: {
          'action': 'movies_by_ids_fetch_error',
          'movie_ids_count': movieIds.length,
          'language': language,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  String getImageUrl(String? imagePath, {String size = 'w500'}) {
    if (imagePath == null || imagePath.isEmpty) {
      return '';
    }
    return 'https://image.tmdb.org/t/p/$size$imagePath';
  }

  String getBackdropUrl(String? backdropPath) {
    return getImageUrl(backdropPath, size: 'w780');
  }

  String getPosterUrl(String? posterPath) {
    return getImageUrl(posterPath, size: 'w500');
  }
}

class TmdbMovieResponse {
  final int page;
  final List<MovieDto> results;
  final int totalPages;
  final int totalResults;

  const TmdbMovieResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TmdbMovieResponse.fromJson(Map<String, dynamic> json) {
    return TmdbMovieResponse(
      page: json['page'] ?? 1,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((movieJson) => MovieDto.fromJson(movieJson))
              .toList() ??
          [],
      totalPages: json['total_pages'] ?? 0,
      totalResults: json['total_results'] ?? 0,
    );
  }
}
