part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.refreshed() = HomeRefreshed;
  const factory HomeEvent.fetchedNextChunk() = HomeFetchedNextChunk;
  const factory HomeEvent.favoriteToggled(int movieId) = HomeFavoriteToggled;
  const factory HomeEvent.searchQueryChanged(String? query) =
      HomeSearchQueryChanged;
  const factory HomeEvent.genreChanged(int? genreId) = HomeGenreChanged;
  const factory HomeEvent.yearChanged(int? year) = HomeYearChanged;
  const factory HomeEvent.showOnlyUnlikedChanged(bool show) =
      HomeShowOnlyUnlikedChanged;
  const factory HomeEvent.filtersCleared() = HomeFiltersCleared;
  const factory HomeEvent.clearError() = HomeClearError;
}
