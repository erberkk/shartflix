import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    this.voteAverage,
    this.voteCount,
    this.adult,
    this.originalLanguage,
    this.originalTitle,
    this.popularity,
    this.video,
    this.genreIds,
  });

  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;
  final double? voteAverage;
  final int? voteCount;
  final bool? adult;
  final String? originalLanguage;
  final String? originalTitle;
  final double? popularity;
  final bool? video;
  final List<int>? genreIds;

  /// Get formatted release year
  String? get releaseYear {
    if (releaseDate == null || releaseDate!.isEmpty) return null;
    return releaseDate!.split('-').first;
  }

  /// Get rating as percentage
  int get ratingPercentage {
    if (voteAverage == null) return 0;
    return (voteAverage! * 10).round();
  }

  /// Check if movie has poster
  bool get hasPoster => posterPath != null && posterPath!.isNotEmpty;

  /// Check if movie has backdrop
  bool get hasBackdrop => backdropPath != null && backdropPath!.isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    posterPath,
    backdropPath,
    releaseDate,
    voteAverage,
    voteCount,
    adult,
    originalLanguage,
    originalTitle,
    popularity,
    video,
    genreIds,
  ];
}
