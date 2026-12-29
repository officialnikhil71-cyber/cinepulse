import 'package:cineplus/features/watchlist/data/models/watchlist_model.dart';
import 'package:cineplus/features/watchlist/data/repos/watchlist_repo.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistCubit extends Cubit<WatchlistState> {
  final WatchlistRepo _watchlistRepo;

  WatchlistCubit(this._watchlistRepo) : super(const WatchlistInitial());

  void loadWatchlist() {
    emit(WatchlistLoading());

    try {
      final movies = _watchlistRepo.getWatchlist();
      emit(WatchlistSuccess(movies));
    } catch (e) {
      emit(WatchlistError('Failed to load watchlist: $e'));
    }
  }

  Future<void> toggleWatchlist(WatchlistModel movie) async {
    try {
      if (_watchlistRepo.isInWatchlist(movie.id)) {
        await _watchlistRepo.removeFromWatchlist(movie.id);
      } else {
        await _watchlistRepo.addToWatchlist(movie);
      }
      loadWatchlist();
    } catch (e) {
      emit(WatchlistError('Failed to update watchlist: $e'));
    }
  }

  Future<void> removeFromWatchlist(int movieId) async {
    try {
      await _watchlistRepo.removeFromWatchlist(movieId);
      loadWatchlist();
    } catch (e) {
      emit(WatchlistError('Failed to remove from watchlist: $e'));
    }
  }

  bool isInWatchlist(int movieId) {
    return _watchlistRepo.isInWatchlist(movieId);
  }
}
