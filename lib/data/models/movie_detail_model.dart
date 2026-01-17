import '../../domain/entities/movie_detail.dart';

class MovieDetailModel extends MovieDetail {
  MovieDetailModel({
    required int id,
    required String title,
    String? posterPath,
    String? backdropPath,
    required double voteAverage,
    String? releaseDate,
    required List<int> genreIds,
    required String overview,
    required int runtime,
    required List<Genre> genres,
  }) : super(
          id: id,
          title: title,
          posterPath: posterPath,
          backdropPath: backdropPath,
          voteAverage: voteAverage,
          releaseDate: releaseDate,
          genreIds: genreIds,
          overview: overview,
          runtime: runtime,
          genres: genres,
        );

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      id: json['id'],
      title: json['title'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] as num).toDouble(),
      releaseDate: json['release_date'],
      genreIds: [], // Detail endpoint usually gives 'genres' list object, not ids
      overview: json['overview'] ?? '',
      runtime: json['runtime'] ?? 0,
      genres: (json['genres'] as List?)
              ?.map((e) => Genre(id: e['id'], name: e['name']))
              .toList() ??
          [],
    );
  }
}
