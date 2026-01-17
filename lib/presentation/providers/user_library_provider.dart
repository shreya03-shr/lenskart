import 'package:flutter/material.dart';
import '../../data/datasources/user_library_service.dart';

class UserLibraryProvider with ChangeNotifier {
  final UserLibraryService _service;

  List<String> _favoriteIds = [];
  List<String> get favoriteIds => _favoriteIds;

  List<String> _watchlistIds = [];
  List<String> get watchlistIds => _watchlistIds;

  UserLibraryProvider(this._service) {
    _loadData();
  }

  Future<void> _loadData() async {
    _favoriteIds = await _service.getFavorites();
    _watchlistIds = await _service.getWatchlist();
    notifyListeners();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);
  bool inWatchlist(String id) => _watchlistIds.contains(id);

  Future<void> toggleFavorite(String id) async {
    if (_favoriteIds.contains(id)) {
      await _service.removeFromFavorites(id);
      _favoriteIds.remove(id);
    } else {
      await _service.addToFavorites(id);
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  Future<void> toggleWatchlist(String id) async {
    if (_watchlistIds.contains(id)) {
      await _service.removeFromWatchlist(id);
      _watchlistIds.remove(id);
    } else {
      await _service.addToWatchlist(id);
      _watchlistIds.add(id);
    }
    notifyListeners();
  }
}
