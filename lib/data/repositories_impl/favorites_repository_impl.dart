import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/movie_repository.dart';
import '../remote/firestore_user_service.dart';
import '../models/movie_mapper.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FirestoreUserService _firestoreUserService;
  final FirebaseAuth _firebaseAuth;
  final MovieRepository _movieRepository;

  const FavoritesRepositoryImpl(
    this._firestoreUserService,
    this._firebaseAuth,
    this._movieRepository,
  );

  String? get _currentUserId => _firebaseAuth.currentUser?.uid;

  @override
  Future<List<Movie>> getFavoriteMovies() async {
    final userId = _currentUserId;
    if (userId == null) {
      return [];
    }

    try {
      final favoritesData = await _firestoreUserService.getFavoriteMovies(
        userId,
      );

      // Extract movie IDs
      final movieIds = favoritesData
          .map((data) => int.tryParse(data['id']?.toString() ?? ''))
          .where((id) => id != null)
          .cast<int>()
          .toList();

      if (movieIds.isEmpty) return [];

      // Fetch movie details from TMDB
      return await _movieRepository.fetchByIds(movieIds);
    } catch (e, stackTrace) {
      // Log favorites fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching favorite movies',
        requestId: null,
        context: {
          'action': 'favorites_fetch_error',
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return [];
    }
  }

  @override
  Future<void> addToFavorites(Movie movie) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw Exception('No authenticated user found');
    }

    try {
      final movieData = MovieMapper.toDto(movie).toJson();
      await _firestoreUserService.addToFavorites(
        userId: userId,
        movieId: movie.id,
        movieData: movieData,
      );
    } catch (e, stackTrace) {
      // Log add to favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error adding movie to favorites',
        requestId: null,
        context: {
          'action': 'add_to_favorites_error',
          'user_id': userId,
          'movie_id': movie.id,
          'movie_title': movie.title,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<void> removeFromFavorites(int movieId) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw Exception('No authenticated user found');
    }

    try {
      await _firestoreUserService.removeFromFavorites(
        userId: userId,
        movieId: movieId,
      );
    } catch (e, stackTrace) {
      // Log remove from favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error removing movie from favorites',
        requestId: null,
        context: {
          'action': 'remove_from_favorites_error',
          'user_id': userId,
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
  Future<bool> isFavorite(int movieId) async {
    final userId = _currentUserId;
    if (userId == null) {
      return false;
    }

    try {
      return await _firestoreUserService.isFavorite(
        userId: userId,
        movieId: movieId,
      );
    } catch (e, stackTrace) {
      // Log favorite status check error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking favorite status',
        requestId: null,
        context: {
          'action': 'favorite_status_check_error',
          'user_id': userId,
          'movie_id': movieId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  /// Get all favorite movie IDs for the current user
  Future<Set<int>> getFavoriteIds() async {
    final userId = _currentUserId;
    if (userId == null) {
      return <int>{};
    }

    try {
      final favoritesData = await _firestoreUserService.getFavoriteMovies(
        userId,
      );
      return favoritesData
          .map((data) => int.tryParse(data['id']?.toString() ?? ''))
          .where((id) => id != null)
          .cast<int>()
          .toSet();
    } catch (e, stackTrace) {
      // Log favorite IDs fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching favorite IDs',
        requestId: null,
        context: {
          'action': 'favorite_ids_fetch_error',
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return <int>{};
    }
  }
}
