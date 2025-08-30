import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import '../../../../app/logger.dart';
import '../../../../domain/entities/movie.dart';
import '../../../../domain/repositories/movie_repository.dart';
import '../../../../data/repositories_impl/favorites_repository_impl.dart';
import '../../../../data/remote/analytics_service.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository _movieRepository;
  final FavoritesRepositoryImpl _favoritesRepository;
  final AnalyticsService _analyticsService;

  HomeBloc(
    this._movieRepository,
    this._favoritesRepository,
    this._analyticsService,
  ) : super(const HomeState()) {
    on<HomeRefreshed>(_onHomeRefreshed);
    on<HomeFetchedNextChunk>(_onHomeFetchedNextChunk);
    on<HomeFavoriteToggled>(_onHomeFavoriteToggled);
    on<HomeSearchQueryChanged>(_onSearchQueryChanged);
    on<HomeGenreChanged>(_onGenreChanged);
    on<HomeYearChanged>(_onYearChanged);
    on<HomeShowOnlyUnlikedChanged>(_onShowOnlyUnlikedChanged);
    on<HomeFiltersCleared>(_onFiltersCleared);
    on<HomeClearError>(_onClearError);
  }

  Future<void> _onHomeRefreshed(
    HomeRefreshed event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(
        state.copyWith(isLoading: true, error: null, items: [], hasMore: true),
      );

      _movieRepository.resetPagination();

      final futures = await Future.wait([
        _favoritesRepository.getFavoriteIds(),
        _movieRepository.fetchNextChunk(),
      ]);

      final favoriteIds = futures[0] as Set<int>;
      final firstChunk = futures[1] as List<Movie>;

      emit(
        state.copyWith(
          items: firstChunk,
          favorites: favoriteIds,
          isLoading: false,
          hasMore: _movieRepository.hasMoreMovies,
        ),
      );

      await _applyFilters(emit);
    } catch (e, stackTrace) {
      // Log movie fetching error
      AppLogger.instance.logWithContext(
        Level.error,
        'Movie fetching failed - home refresh',
        requestId: AppLogger.instance.generateRequestId(),
        context: {
          'action': 'movie_fetch_error',
          'error_type': 'home_refresh',
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      // Error already logged above with AppLogger
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to load movies. Please try again.',
        ),
      );
    }
  }

  Future<void> _onHomeFetchedNextChunk(
    HomeFetchedNextChunk event,
    Emitter<HomeState> emit,
  ) async {
    if (state.isLoading || !_shouldLoadMoreMovies()) return;

    try {
      emit(state.copyWith(isLoading: true));

      final nextChunk = await _movieRepository.fetchNextChunk();

      if (nextChunk.isEmpty) {
        emit(state.copyWith(isLoading: false, hasMore: false));
        return;
      }

      final updatedItems = [...state.items, ...nextChunk];

      emit(
        state.copyWith(
          items: updatedItems,
          isLoading: false,
          hasMore: _movieRepository.hasMoreMovies,
        ),
      );

      await _applyFilters(emit);
    } catch (e, stackTrace) {
      // Log movie fetching error
      AppLogger.instance.logWithContext(
        Level.error,
        'Movie fetching failed - next chunk',
        requestId: AppLogger.instance.generateRequestId(),
        context: {
          'action': 'movie_fetch_error',
          'error_type': 'next_chunk',
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      // Error already logged above with AppLogger
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to load more movies. Please try again.',
        ),
      );
    }
  }

  Future<void> _onHomeFavoriteToggled(
    HomeFavoriteToggled event,
    Emitter<HomeState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      final movieId = event.movieId;
      final currentFavorites = Set<int>.from(state.favorites);
      final wasFavorite = currentFavorites.contains(movieId);
      final action = wasFavorite ? 'remove_favorite' : 'add_favorite';

      // Log favorite action attempt
      AppLogger.instance.logWithContext(
        Level.info,
        'Favorite action started',
        requestId: requestId,
        context: {
          'action': 'favorite_action_started',
          'favorite_action': action,
          'movie_id': movieId,
          'was_favorite': wasFavorite,
          'user_id': null, // Will be added when user auth is implemented
        },
      );

      if (wasFavorite) {
        currentFavorites.remove(movieId);
      } else {
        currentFavorites.add(movieId);
      }

      emit(state.copyWith(favorites: currentFavorites));

      // Get movie info for logging
      final movie = state.items.firstWhere(
        (movie) => movie.id == movieId,
        orElse: () => Movie(id: movieId, title: 'Unknown', overview: ''),
      );
      
      try {
        if (wasFavorite) {
          await _favoritesRepository.removeFromFavorites(movieId);
        } else {
          await _favoritesRepository.addToFavorites(movie);
        }

        await _analyticsService.logFavoriteToggled(
          movieId: movieId,
          movieTitle: movie.title,
          isFavorited: !wasFavorite,
        );

        // Log successful favorite action
        AppLogger.instance.logWithContext(
          Level.info,
          'Favorite action successful',
          requestId: requestId,
          context: {
            'action': 'favorite_action_success',
            'favorite_action': action,
            'movie_id': movieId,
            'movie_title': movie.title,
            'is_favorited': !wasFavorite,
            'user_id': null, // Will be added when user auth is implemented
          },
        );
      } catch (e, stackTrace) {
        // Log favorite action error
        AppLogger.instance.logWithContext(
          Level.error,
          'Favorite action failed',
          requestId: requestId,
          context: {
            'action': 'favorite_action_error',
            'favorite_action': action,
            'movie_id': movieId,
            'movie_title': movie.title,
            'error_message': e.toString(),
            'user_id': null, // Will be added when user auth is implemented
          },
          error: e,
          stackTrace: stackTrace,
        );
        
        // Old logger call removed - using AppLogger above

        final revertedFavorites = Set<int>.from(state.favorites);
        if (wasFavorite) {
          revertedFavorites.add(movieId);
        } else {
          revertedFavorites.remove(movieId);
        }

        emit(
          state.copyWith(
            favorites: revertedFavorites,
            error: 'Failed to update favorite. Please try again.',
          ),
        );
      }
    } catch (e, stackTrace) {
      // Log favorite toggle error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error in favorite toggle',
        requestId: requestId,
        context: {
          'action': 'favorite_toggle_error',
          'movie_id': event.movieId,
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      emit(
        state.copyWith(error: 'Failed to update favorite. Please try again.'),
      );
    }
  }

  Future<void> _onClearError(
    HomeClearError event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(error: null));
  }

  Future<void> _onSearchQueryChanged(
    HomeSearchQueryChanged event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(searchQuery: event.query));
    await _applyFilters(emit);
  }

  Future<void> _onGenreChanged(
    HomeGenreChanged event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(selectedGenre: event.genreId));
    await _applyFilters(emit);
  }

  Future<void> _onYearChanged(
    HomeYearChanged event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(selectedYear: event.year));
    await _applyFilters(emit);
  }

  Future<void> _onShowOnlyUnlikedChanged(
    HomeShowOnlyUnlikedChanged event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(showOnlyUnliked: event.show));
    await _applyFilters(emit);
  }

  Future<void> _onFiltersCleared(
    HomeFiltersCleared event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        searchQuery: null,
        selectedGenre: null,
        selectedYear: null,
        showOnlyUnliked: false,
        filteredItems: state.items,
      ),
    );
  }

  Future<void> _applyFilters(Emitter<HomeState> emit) async {
    if (state.searchQuery != null && state.searchQuery!.isNotEmpty) {
      try {
        final searchResults = await _movieRepository.searchMovies(
          state.searchQuery!,
        );
        List<Movie> filtered = searchResults;

        if (state.selectedGenre != null) {
          filtered = filtered
              .where(
                (movie) =>
                    movie.genreIds != null &&
                    movie.genreIds!.contains(state.selectedGenre!),
              )
              .toList();
        }

        if (state.selectedYear != null) {
          filtered = filtered
              .where(
                (movie) =>
                    movie.releaseYear != null &&
                    int.tryParse(movie.releaseYear!) == state.selectedYear,
              )
              .toList();
        }

        if (state.showOnlyUnliked) {
          filtered = filtered
              .where((movie) => !state.favorites.contains(movie.id))
              .toList();
        }

        emit(state.copyWith(filteredItems: filtered));
        return;
      } catch (e) {
        // Log movie search error
        AppLogger.instance.logWithContext(
          Level.error,
          'Error searching movies',
          requestId: AppLogger.instance.generateRequestId(),
          context: {
            'action': 'movie_search_error',
            'search_query': state.searchQuery,
            'error_message': e.toString(),
            'user_id': null, // Will be added when user auth is implemented
          },
          error: e,
        );
      }
    }

    List<Movie> filtered = state.items;

    if (state.selectedGenre != null) {
      filtered = filtered
          .where(
            (movie) =>
                movie.genreIds != null &&
                movie.genreIds!.contains(state.selectedGenre!),
          )
          .toList();
    }

    if (state.selectedYear != null) {
      filtered = filtered
          .where(
            (movie) =>
                movie.releaseYear != null &&
                int.tryParse(movie.releaseYear!) == state.selectedYear,
          )
          .toList();
    }

    if (state.showOnlyUnliked) {
      filtered = filtered
          .where((movie) => !state.favorites.contains(movie.id))
          .toList();
    }

    emit(state.copyWith(filteredItems: filtered));
  }

  bool _shouldLoadMoreMovies() {
    if (state.searchQuery != null && state.searchQuery!.isNotEmpty ||
        state.selectedGenre != null ||
        state.selectedYear != null ||
        state.showOnlyUnliked) {
      if (state.filteredItems.length < 20 && state.hasMore) {
        return true;
      }

      if (state.filteredItems.length < 20 && state.hasMore) {
        return true;
      }
    }

    if (state.items.length < 50 && state.hasMore) {
      return true;
    }

    return state.hasMore && !state.isLoading;
  }
}
