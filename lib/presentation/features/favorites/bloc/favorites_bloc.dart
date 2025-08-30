import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import '../../../../app/logger.dart';
import '../../../../domain/entities/movie.dart';
import '../../../../domain/repositories/favorites_repository.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';
part 'favorites_bloc.freezed.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FavoritesRepository _favoritesRepository;

  FavoritesBloc(this._favoritesRepository)
    : super(const FavoritesState.initial()) {
    on<FavoritesLoadRequested>(_onLoadRequested);
    on<FavoritesAddRequested>(_onAddRequested);
    on<FavoritesRemoveRequested>(_onRemoveRequested);
    on<FavoritesRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onLoadRequested(
    FavoritesLoadRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    emit(const FavoritesState.loading());

    try {
      final favoriteMovies = await _favoritesRepository.getFavoriteMovies();

      emit(FavoritesState.loaded(favoriteMovies: favoriteMovies));
    } catch (e) {
      // Log favorites loading error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error loading favorite movies',
        requestId: requestId,
        context: {
          'action': 'favorites_loading_error',
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
      );
      
      emit(FavoritesState.error(error: e.toString()));
    }
  }

  Future<void> _onAddRequested(
    FavoritesAddRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      state.maybeWhen(
        loaded: (favoriteMovies) {
          final updatedMovies = [...favoriteMovies, event.movie];
          emit(FavoritesState.loaded(favoriteMovies: updatedMovies));
        },
        orElse: () {},
      );

      try {
        await _favoritesRepository.addToFavorites(event.movie);
      } catch (e) {
        // Log add to favorites error
        AppLogger.instance.logWithContext(
          Level.error,
          'Error adding movie to favorites',
          requestId: requestId,
          context: {
            'action': 'add_to_favorites_error',
            'movie_id': event.movie.id,
            'movie_title': event.movie.title,
            'error_message': e.toString(),
            'user_id': null, // Will be added when user auth is implemented
          },
          error: e,
        );
        
        add(const FavoritesEvent.loadRequested());
        emit(
          FavoritesState.error(
            error: 'Failed to add to favorites. Please try again.',
          ),
        );
      }
    } catch (e) {
      // Log add to favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error adding movie to favorites',
        requestId: requestId,
        context: {
          'action': 'add_to_favorites_error',
          'movie_id': event.movie.id,
          'movie_title': event.movie.title,
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
      );
      
      emit(FavoritesState.error(error: e.toString()));
    }
  }

  Future<void> _onRemoveRequested(
    FavoritesRemoveRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      state.maybeWhen(
        loaded: (favoriteMovies) {
          final updatedMovies = favoriteMovies
              .where((movie) => movie.id != event.movie.id)
              .toList();
          emit(FavoritesState.loaded(favoriteMovies: updatedMovies));
        },
        orElse: () {},
      );

      try {
        await _favoritesRepository.removeFromFavorites(event.movie.id);
      } catch (e) {
        // Log remove from favorites error
        AppLogger.instance.logWithContext(
          Level.error,
          'Error removing movie from favorites',
          requestId: requestId,
          context: {
            'action': 'remove_from_favorites_error',
            'movie_id': event.movie.id,
            'movie_title': event.movie.title,
            'error_message': e.toString(),
            'user_id': null, // Will be added when user auth is implemented
          },
          error: e,
        );
        
        add(const FavoritesEvent.loadRequested());
        emit(
          FavoritesState.error(
            error: 'Failed to remove from favorites. Please try again.',
          ),
        );
      }
    } catch (e) {
      // Log remove from favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error removing movie from favorites',
        requestId: requestId,
        context: {
          'action': 'remove_from_favorites_error',
          'movie_id': event.movie.id,
          'movie_title': event.movie.title,
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
      );
      
      emit(FavoritesState.error(error: e.toString()));
    }
  }

  Future<void> _onRefreshRequested(
    FavoritesRefreshRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      emit(const FavoritesState.refreshing());

      final favoriteMovies = await _favoritesRepository.getFavoriteMovies();

      emit(FavoritesState.loaded(favoriteMovies: favoriteMovies));
    } catch (e) {
      // Log favorites refresh error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error refreshing favorite movies',
        requestId: requestId,
        context: {
          'action': 'favorites_refresh_error',
          'error_message': e.toString(),
          'user_id': null, // Will be added when user auth is implemented
        },
        error: e,
      );
      
      emit(FavoritesState.error(error: e.toString()));
    }
  }
}
