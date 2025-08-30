import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../domain/entities/movie.dart';
import '../bloc/favorites_bloc.dart';
import '../../../common/widgets/loading_widget.dart';
import '../../../common/widgets/empty_state_widget.dart';
import '../../../common/widgets/movie_detail_popup.dart';
import '../../../common/widgets/movie_filter_bottom_sheet.dart';
import '../../../common/services/scroll_service.dart';
import '../../../../app/theme.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  final ScrollService _scrollService = ScrollService();
  static const String _pageKey = 'favorites';

  // Filter state
  String? _searchQuery;
  int? _selectedGenre;
  int? _selectedYear;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollService.registerController(_pageKey, _scrollController);

    context.read<FavoritesBloc>().add(const FavoritesEvent.loadRequested());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<FavoritesBloc>().add(const FavoritesEvent.refreshRequested());
  }

  @override
  void dispose() {
    _scrollService.unregisterController(_pageKey);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabFavorites), elevation: 0),
      body: BlocConsumer<FavoritesBloc, FavoritesState>(
        listener: (context, state) {
          state.maybeWhen(
            error: (error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(error), backgroundColor: Colors.red),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const LoadingWidget(message: 'Loading favorites...'),
            loading: () => const LoadingWidget(message: 'Loading favorites...'),
            loaded: (favoriteMovies) {
              if (favoriteMovies.isEmpty) {
                return EmptyStateWidget(
                  title: 'No favorites yet',
                  subtitle: 'Movies you mark as favorites will appear here',
                  actionLabel: 'Refresh',
                  onActionPressed: () {
                    context.read<FavoritesBloc>().add(
                      const FavoritesEvent.refreshRequested(),
                    );
                  },
                );
              }

              return Stack(
                children: [
                  RefreshIndicator(
                    onRefresh: () async {
                      context.read<FavoritesBloc>().add(
                        const FavoritesEvent.refreshRequested(),
                      );
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: CustomScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        // Filter Button
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () =>
                                        _showFilterBottomSheet(context),
                                    icon: const Icon(Icons.filter_list),
                                    label: Text(l10n.filter),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.all(16.0),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.75,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  mainAxisExtent: 280,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final movie = favoriteMovies[index];

                              return _buildFavoriteMovieCard(context, movie);
                            }, childCount: favoriteMovies.length),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Floating Action Button - Scroll to top
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: FloatingActionButton(
                      onPressed: () {
                        _scrollController.animateTo(
                          0,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      child: const Icon(Icons.keyboard_arrow_up),
                    ),
                  ),
                ],
              );
            },
            refreshing: () =>
                const LoadingWidget(message: 'Refreshing favorites...'),
            error: (error) => EmptyStateWidget(
              title: 'Error loading favorites',
              subtitle: error,
              actionLabel: 'Retry',
              onActionPressed: () {
                context.read<FavoritesBloc>().add(
                  const FavoritesEvent.loadRequested(),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildFavoriteMovieCard(BuildContext context, Movie movie) {
    const baseImageUrl = 'https://image.tmdb.org/t/p/w342';
    final posterUrl = movie.hasPoster
        ? '$baseImageUrl${movie.posterPath}'
        : null;

    return SizedBox(
      height: 280,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap: () {
            // Check if movie is still in favorites (for accurate state)
            final currentState = context.read<FavoritesBloc>().state;
            bool isFavorite =
                true; // Default to true since we're on favorites page
            currentState.maybeWhen(
              loaded: (favoriteMovies) {
                isFavorite = favoriteMovies.any((m) => m.id == movie.id);
              },
              orElse: () {},
            );

            MovieDetailPopup.show(
              context: context,
              movie: movie,
              isFavorite: isFavorite,
              onFavoriteToggle: () {
                context.read<FavoritesBloc>().add(
                  FavoritesEvent.removeRequested(movie: movie),
                );
              },
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster Image with Remove from Favorites Button
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    // Poster Image
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: posterUrl != null
                            ? CachedNetworkImage(
                                imageUrl: posterUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: Colors.grey[300],
                                  child: const Icon(
                                    Icons.movie,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.movie,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                    // Remove from Favorites Button
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Material(
                        color: Theme.of(
                          context,
                        ).colorScheme.surface.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                        child: InkWell(
                          onTap: () {
                            context.read<FavoritesBloc>().add(
                              FavoritesEvent.removeRequested(movie: movie),
                            );
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.favorite,
                              color:
                                  Theme.of(
                                    context,
                                  ).extension<CustomColors>()?.favorite ??
                                  Colors.red,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Rating Badge
                    if (movie.voteAverage != null && movie.voteAverage! > 0)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getRatingColor(movie.ratingPercentage),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.white,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${movie.ratingPercentage}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Movie Info
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (movie.releaseYear != null)
                        Text(
                          movie.releaseYear!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getRatingColor(int rating) {
    if (rating >= 75) return Colors.green;
    if (rating >= 50) return Colors.orange;
    return Colors.red;
  }

  void _showFilterBottomSheet(BuildContext context) {
    MovieFilterBottomSheet.show(
      context: context,
      initialSearchQuery: _searchQuery,
      initialSelectedGenre: _selectedGenre,
      initialSelectedYear: _selectedYear,
      showUnlikedFilter: false,
      availableGenres: _getAvailableGenres(),
      onSearchQueryChanged: (query) {
        setState(() {
          _searchQuery = query;
        });
      },
      onGenreChanged: (genreId) {
        setState(() {
          _selectedGenre = genreId;
        });
      },
      onYearChanged: (year) {
        setState(() {
          _selectedYear = year;
        });
      },
      onClearFilters: () {
        setState(() {
          _searchQuery = null;
          _selectedGenre = null;
          _selectedYear = null;
        });
      },
    );
  }

  List<GenreOption> _getAvailableGenres() {
    return const [
      GenreOption(id: 28, name: 'Action'),
      GenreOption(id: 12, name: 'Adventure'),
      GenreOption(id: 16, name: 'Animation'),
      GenreOption(id: 35, name: 'Comedy'),
      GenreOption(id: 80, name: 'Crime'),
      GenreOption(id: 28, name: 'Documentary'),
      GenreOption(id: 18, name: 'Drama'),
      GenreOption(id: 10751, name: 'Family'),
      GenreOption(id: 14, name: 'Fantasy'),
      GenreOption(id: 36, name: 'History'),
      GenreOption(id: 27, name: 'Horror'),
      GenreOption(id: 10402, name: 'Music'),
      GenreOption(id: 9648, name: 'Mystery'),
      GenreOption(id: 10749, name: 'Romance'),
      GenreOption(id: 878, name: 'Science Fiction'),
      GenreOption(id: 10770, name: 'TV Movie'),
      GenreOption(id: 53, name: 'Thriller'),
      GenreOption(id: 10752, name: 'War'),
      GenreOption(id: 37, name: 'Western'),
    ];
  }
}
