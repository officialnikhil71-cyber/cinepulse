import 'package:cineplus/core/network/network_exceptions.dart';
import 'package:cineplus/features/home/data/models/movie_model.dart';
import 'package:cineplus/features/home/data/repos/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _homeRepository;
  HomeCubit(this._homeRepository) : super(const HomeInitial());

  Future<void> fetchHomeData() async {
    emit(const HomeLoading());
    try {
      final results = await Future.wait([
        _homeRepository.getTrendingMovies(),
        _homeRepository.getPopularMovies(),
        _homeRepository.getTopRatedMovies(),
        _homeRepository.getUpcomingMovies(),
        _homeRepository.getGenres(),
      ]);
      emit(
        HomeLoaded(
          trendingMovies: results[0] as List<MovieModel>,
          popularMovies: results[1] as List<MovieModel>,
          topRatedMovies: results[2] as List<MovieModel>,
          upcomingMovies: results[3] as List<MovieModel>,
          genres: results[4] as Map<int, String>,
        ),
      );
    } on NetworkException catch (e) {
      emit(HomeError(e.message));
    } catch (e) {
      emit(const HomeError('Something went wrong while loading movies.'));
    }
  }
}
