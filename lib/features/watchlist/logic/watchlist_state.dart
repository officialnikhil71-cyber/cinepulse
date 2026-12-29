import 'package:cineplus/features/watchlist/data/models/watchlist_model.dart';
import 'package:equatable/equatable.dart';

sealed class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

class WatchlistLoading extends WatchlistState {
  const WatchlistLoading();
}

class WatchlistSuccess extends WatchlistState {
  final List<WatchlistModel> movies;

  const WatchlistSuccess(this.movies);

  @override
  List<Object?> get props => [movies];
}

class WatchlistError extends WatchlistState {
  final String errorMessage;

  const WatchlistError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
