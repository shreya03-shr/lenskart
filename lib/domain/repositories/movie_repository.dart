import 'package:movie_discovery_app/domain/entities/movie.dart';
import 'package:movie_discovery_app/domain/entities/movie_detail.dart';

abstract class MovieRepository {
  Future<List<Movie>> getPopularMovies({int page = 1});
  Future<List<Movie>> searchMovies(String query, {int page = 1});
  Future<MovieDetail> getMovieDetail(int id);
}
