import 'package:cineplus/features/home/data/models/movie_model.dart';
import 'package:equatable/equatable.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<MovieModel> trendingMovies;
  final List<MovieModel> popularMovies;
  final List<MovieModel> topRatedMovies;
  final List<MovieModel> upcomingMovies;
  final Map<int, String> genres;     

  const HomeLoaded({
    required this.trendingMovies,
    required this.popularMovies,
    required this.topRatedMovies,
    required this.upcomingMovies, 
    required this.genres,
  });

  @override
  List<Object?> get props => [
    trendingMovies,
    popularMovies,
    topRatedMovies,
    upcomingMovies,
    genres,
  ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
