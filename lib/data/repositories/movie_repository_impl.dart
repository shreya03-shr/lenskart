import '../../domain/entities/movie.dart';
import '../../domain/entities/movie_detail.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/tmdb_api_service.dart';

class MovieRepositoryImpl implements MovieRepository {
  final TmdbApiService apiService;

  MovieRepositoryImpl(this.apiService);

  @override
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    return await apiService.getPopularMovies(page);
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    return await apiService.searchMovies(query, page);
  }

  @override
  Future<MovieDetail> getMovieDetail(int id) async {
    return await apiService.getMovieDetail(id);
  }
}
