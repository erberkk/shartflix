part of 'home_bloc.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default([]) List<Movie> items,
    @Default([]) List<Movie> filteredItems,
    @Default(false) bool isLoading,
    @Default(true) bool hasMore,
    @Default(<int>{}) Set<int> favorites,
    String? error,
    String? searchQuery,
    int? selectedGenre,
    int? selectedYear,
    @Default(false) bool showOnlyUnliked,
  }) = _HomeState;
}
