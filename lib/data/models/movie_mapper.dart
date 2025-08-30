import '../../domain/entities/movie.dart';
import 'movie_dto.dart';

class MovieMapper {
  /// Convert Movie entity to MovieDto
  static MovieDto toDto(Movie movie) {
    return MovieDto(
      id: movie.id,
      title: movie.title,
      overview: movie.overview,
      posterPath: movie.posterPath,
      backdropPath: movie.backdropPath,
      releaseDate: movie.releaseDate,
      voteAverage: movie.voteAverage,
      voteCount: movie.voteCount,
      adult: movie.adult,
      originalLanguage: movie.originalLanguage,
      originalTitle: movie.originalTitle,
      popularity: movie.popularity,
      video: movie.video,
      genreIds: movie.genreIds,
    );
  }

  /// Convert MovieDto to Movie entity
  static Movie fromDto(MovieDto dto) {
    return Movie(
      id: dto.id,
      title: dto.title,
      overview: dto.overview,
      posterPath: dto.posterPath,
      backdropPath: dto.backdropPath,
      releaseDate: dto.releaseDate,
      voteAverage: dto.voteAverage,
      voteCount: dto.voteCount,
      adult: dto.adult,
      originalLanguage: dto.originalLanguage,
      originalTitle: dto.originalTitle,
      popularity: dto.popularity,
      video: dto.video,
      genreIds: dto.genreIds,
    );
  }
}

extension MovieDtoMapper on MovieDto {
  /// Convert MovieDto to Movie entity
  Movie toEntity() {
    return MovieMapper.fromDto(this);
  }
}

extension MovieDtoListMapper on List<MovieDto> {
  /// Convert list of MovieDto to list of Movie entities
  List<Movie> toEntityList() {
    return map((dto) => dto.toEntity()).toList();
  }
}
