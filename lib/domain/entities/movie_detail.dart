import 'movie.dart';

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});
}

class MovieDetail extends Movie {
  final String overview;
  final int runtime;
  final List<Genre> genres;

  MovieDetail({
    required int id,
    required String title,
    String? posterPath,
    String? backdropPath,
    required double voteAverage,
    String? releaseDate,
    required List<int> genreIds, // Kept for super, but we use genres list mostly
    required this.overview,
    required this.runtime,
    required this.genres,
  }) : super(
          id: id,
          title: title,
          posterPath: posterPath,
          backdropPath: backdropPath,
          voteAverage: voteAverage,
          releaseDate: releaseDate,
          genreIds: genreIds,
        );
}
