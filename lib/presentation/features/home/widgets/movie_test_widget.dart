import 'package:flutter/material.dart';
import '../../../../app/di.dart';
import '../../../../data/repositories_impl/movie_repository_impl.dart';
import '../../../../domain/entities/movie.dart';

class MovieTestWidget extends StatefulWidget {
  const MovieTestWidget({super.key});

  @override
  State<MovieTestWidget> createState() => _MovieTestWidgetState();
}

class _MovieTestWidgetState extends State<MovieTestWidget> {
  final MovieRepositoryImpl _movieRepository = getIt<MovieRepositoryImpl>();
  final List<Movie> _movies = [];
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final movies = await _movieRepository.fetchNextChunk();
      setState(() {
        _movies.addAll(movies);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Column(
        children: [
          Text('Error: $_error', style: const TextStyle(color: Colors.red)),
          ElevatedButton(onPressed: _loadMovies, child: const Text('Retry')),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Movies (${_movies.length})',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Spacer(),
            if (_movieRepository.hasMoreMovies)
              ElevatedButton(
                onPressed: _isLoading ? null : _loadMovies,
                child: _isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Load More'),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (_movies.isEmpty && !_isLoading)
          const Text('No movies found')
        else
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _movies.length,
              itemBuilder: (context, index) {
                final movie = _movies[index];
                return Container(
                  width: 120,
                  margin: const EdgeInsets.only(right: 8),
                  child: Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            color: Colors.grey[300],
                            child: movie.hasPoster
                                ? const Icon(Icons.movie, size: 40)
                                : const Icon(
                                    Icons.image_not_supported,
                                    size: 40,
                                  ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                movie.title,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (movie.releaseYear != null)
                                Text(
                                  movie.releaseYear!,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              if (movie.voteAverage != null)
                                Text(
                                  '⭐ ${movie.voteAverage!.toStringAsFixed(1)}',
                                  style: const TextStyle(fontSize: 10),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
