import 'package:cineplus/features/movie_detail/data/models/cast_model.dart';
import 'package:cineplus/features/movie_detail/data/models/movie_detail_model.dart';
import 'package:equatable/equatable.dart';

sealed class MovieDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MovieDetailInitial extends MovieDetailState {
  MovieDetailInitial();
}

class MovieDetailLoading extends MovieDetailState {
  MovieDetailLoading();
}

class MovieDetailLoaded extends MovieDetailState {
  final MovieDetailModel movie;
  final List<CastModel> cast;
  final String? trailerKey;

  MovieDetailLoaded({required this.movie, required this.cast, this.trailerKey});

  @override
  List<Object?> get props => [movie, cast, trailerKey];
}

class MovieDetailError extends MovieDetailState {
  final String errorMessage;
  MovieDetailError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
