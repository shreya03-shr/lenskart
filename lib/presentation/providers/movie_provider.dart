import 'package:flutter/material.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/get_popular_movies.dart';
import '../../domain/usecases/search_movies.dart';

enum MovieState { initial, loading, loaded, error }

class MovieProvider with ChangeNotifier {
  final GetPopularMovies getPopularMovies;
  final SearchMovies searchMovies;

  MovieProvider({
    required this.getPopularMovies,
    required this.searchMovies,
  });

  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  MovieState _state = MovieState.initial;
  MovieState get state => _state;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  bool _isSearching = false;
  bool get isSearching => _isSearching;

  Future<void> loadPopularMovies() async {
    _state = MovieState.loading;
    _isSearching = false;
    notifyListeners();

    try {
      _movies = await getPopularMovies();
      _state = MovieState.loaded;
    } catch (e) {
      _state = MovieState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      loadPopularMovies();
      return;
    }

    _state = MovieState.loading;
    _isSearching = true;
    notifyListeners();

    try {
      _movies = await searchMovies(query);
      _state = MovieState.loaded;
    } catch (e) {
      _state = MovieState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }
}
