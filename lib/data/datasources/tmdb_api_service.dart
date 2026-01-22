import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../../core/errors/exceptions.dart';

class TmdbApiService {
  final String _baseUrl = 'https://api.themoviedb.org/3';
  // TODO: REPLACE WITH VALID API KEY
  final String _apiKey = 'cf5c3227a01f784ccc26a276039d6239';

  Future<List<MovieModel>> getPopularMovies(int page) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&page=$page'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw ServerException('Failed to load popular movies');
    }
  }

  Future<List<MovieModel>> searchMovies(String query, int page) async {
    final response = await http.get(
      Uri.parse(
          '$_baseUrl/search/movie?api_key=$_apiKey&query=$query&page=$page'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw ServerException('Failed to search movies');
    }
  }

  Future<MovieDetailModel> getMovieDetail(int id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/movie/$id?api_key=$_apiKey'),
    );

    if (response.statusCode == 200) {
      return MovieDetailModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('Failed to load movie details');
    }
  }
}
