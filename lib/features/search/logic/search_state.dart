import 'package:cineplus/features/home/data/models/movie_model.dart';
import 'package:equatable/equatable.dart';

sealed class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {
  const SearchInitial();
}

class SearchLoading extends SearchState {
  const SearchLoading();
}

class SearchSuccess extends SearchState {
  final List<MovieModel> movies;
  const SearchSuccess(this.movies);

  @override
  List<Object?> get props => [movies];
}

class SearchError extends SearchState {
  final String errorMessage;
  const SearchError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
