import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String _favoritesBoxName = 'favorites_box';
  static const String _recentSearchesBoxName = 'recent_searches_box';

  late Box _favoritesBox;
  late Box<String> _recentSearchesBox;

  /// Call once before runApp
  Future<void> init() async {
    await Hive.initFlutter();

    _favoritesBox = await Hive.openBox(_favoritesBoxName);
    _recentSearchesBox = await Hive.openBox<String>(_recentSearchesBoxName);
  }

  // --- Favorites Operations ---

  Future<void> saveFavorite(int movieId, Map<String, dynamic> movieJson) async {
    await _favoritesBox.put(movieId, movieJson);
  }

  Future<void> removeFavorite(int movieId) async {
    await _favoritesBox.delete(movieId);
  }

  bool isFavorite(int movieId) {
    return _favoritesBox.containsKey(movieId);
  }

  List<Map<String, dynamic>> getAllFavorites() {
    return _favoritesBox.values
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  // --- Recent Searches Operations ---

  Future<void> addRecentSearch(String query) async {
    final cleaned = query.trim();

    if (cleaned.isEmpty) return;

    // Remove duplicate searches
    final existingKeys = _recentSearchesBox.keys.where(
      (key) =>
          _recentSearchesBox.get(key)?.toLowerCase() == cleaned.toLowerCase(),
    ).toList();

    await _recentSearchesBox.deleteAll(existingKeys);

    await _recentSearchesBox.add(cleaned);

    // Keep only latest 10 searches
    if (_recentSearchesBox.length > 10) {
      await _recentSearchesBox.deleteAt(0);
    }
  }

  List<String> getRecentSearches() {
    return _recentSearchesBox.values.toList().reversed.toList();
  }

  Future<void> clearRecentSearches() async {
    await _recentSearchesBox.clear();
  }
}
