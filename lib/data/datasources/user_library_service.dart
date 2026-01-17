import 'package:shared_preferences/shared_preferences.dart';

class UserLibraryService {
  static const String _favoritesKey = 'favorites';
  static const String _watchlistKey = 'watchlist';

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<void> addToFavorites(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favoritesKey) ?? [];
    if (!list.contains(movieId)) {
      list.add(movieId);
      await prefs.setStringList(_favoritesKey, list);
    }
  }

  Future<void> removeFromFavorites(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favoritesKey) ?? [];
    if (list.contains(movieId)) {
      list.remove(movieId);
      await prefs.setStringList(_favoritesKey, list);
    }
  }

  Future<List<String>> getWatchlist() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_watchlistKey) ?? [];
  }

  Future<void> addToWatchlist(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_watchlistKey) ?? [];
    if (!list.contains(movieId)) {
      list.add(movieId);
      await prefs.setStringList(_watchlistKey, list);
    }
  }

  Future<void> removeFromWatchlist(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_watchlistKey) ?? [];
    if (list.contains(movieId)) {
      list.remove(movieId);
      await prefs.setStringList(_watchlistKey, list);
    }
  }
}
