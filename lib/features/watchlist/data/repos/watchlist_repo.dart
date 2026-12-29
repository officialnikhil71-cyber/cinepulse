import 'package:cineplus/core/external_services/local_storage_service.dart';
import 'package:cineplus/features/watchlist/data/models/watchlist_model.dart';

class WatchlistRepo {
  final LocalStorageService _storageService;

  WatchlistRepo(this._storageService);

  List<WatchlistModel> getWatchlist() {
    return _storageService
        .getAllFavorites()
        .map((map) => WatchlistModel.fromMap(map))
        .toList();
  }

  Future<void> addToWatchlist(WatchlistModel movie) {
    return _storageService.saveFavorite(movie.id, movie.toMap());
  }

  Future<void> removeFromWatchlist(int movieId) {
    return _storageService.removeFavorite(movieId);
  }

  bool isInWatchlist(int movieId) {
    return _storageService.isFavorite(movieId);
  }
}
