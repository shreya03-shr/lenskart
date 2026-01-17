import 'movie.dart';
import 'movie_detail.dart';

abstract class MovieRepository {
  Future<List<Movie>> getPopularMovies({int page = 1});
  Future<List<Movie>> searchMovies(String query, {int page = 1});
  Future<MovieDetail> getMovieDetail(int id);
}
