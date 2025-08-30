part of 'favorites_bloc.dart';

@freezed
class FavoritesEvent with _$FavoritesEvent {
  const factory FavoritesEvent.loadRequested() = FavoritesLoadRequested;

  const factory FavoritesEvent.addRequested({required Movie movie}) =
      FavoritesAddRequested;

  const factory FavoritesEvent.removeRequested({required Movie movie}) =
      FavoritesRemoveRequested;

  const factory FavoritesEvent.refreshRequested() = FavoritesRefreshRequested;
}
