import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../domain/entities/movie.dart';
import '../../../common/widgets/loading_widget.dart';
import '../../../common/widgets/empty_state_widget.dart';

class FavoritesSection extends StatelessWidget {
  final List<Movie> favoriteMovies;
  final bool isLoading;
  final VoidCallback onRefresh;

  const FavoritesSection({
    super.key,
    required this.favoriteMovies,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && favoriteMovies.isEmpty) {
      return const SizedBox(
        height: 200,
        child: LoadingWidget(message: 'Loading favorites...', size: 60),
      );
    }

    if (favoriteMovies.isEmpty) {
      return SizedBox(
        height: 200,
        child: EmptyStateWidget(
          title: 'No favorites yet',
          subtitle: 'Movies you mark as favorites will appear here',
          actionLabel: 'Refresh',
          onActionPressed: onRefresh,
          size: 60,
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: favoriteMovies.length > 4 ? 320 : 160,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: favoriteMovies.length > 4 ? 2 : 1,
              childAspectRatio: 0.75,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 200,
            ),
            itemCount: favoriteMovies.length > 8 ? 8 : favoriteMovies.length,
            itemBuilder: (context, index) {
              final movie = favoriteMovies[index];
              return _buildFavoriteMovieCard(context, movie);
            },
          ),
        ),

        if (favoriteMovies.length > 8)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'You have ${favoriteMovies.length} favorite movies',
                    ),
                  ),
                );
              },
              child: Text('View all ${favoriteMovies.length} favorites'),
            ),
          ),
      ],
    );
  }

  Widget _buildFavoriteMovieCard(BuildContext context, Movie movie) {
    const baseImageUrl = 'https://image.tmdb.org/t/p/w342';
    final posterUrl = movie.hasPoster
        ? '$baseImageUrl${movie.posterPath}'
        : null;

    return SizedBox(
      height: 200,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Tapped on ${movie.title}')));
          },
          borderRadius: BorderRadius.circular(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(8),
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
                                    size: 30,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.movie,
                                  size: 30,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                    const Positioned(
                      top: 4,
                      right: 4,
                      child: Icon(Icons.favorite, color: Colors.red, size: 16),
                    ),
                    if (movie.voteAverage != null && movie.voteAverage! > 0)
                      Positioned(
                        bottom: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getRatingColor(movie.ratingPercentage),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${movie.ratingPercentage}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (movie.releaseYear != null)
                        Text(
                          movie.releaseYear!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600], fontSize: 10),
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
}
