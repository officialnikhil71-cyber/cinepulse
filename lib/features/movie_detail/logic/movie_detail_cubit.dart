import 'package:cineplus/core/network/network_exceptions.dart';
import 'package:cineplus/features/movie_detail/data/models/cast_model.dart';
import 'package:cineplus/features/movie_detail/data/models/movie_detail_model.dart';
import 'package:cineplus/features/movie_detail/data/repos/movie_detail_repo.dart';
import 'package:cineplus/features/movie_detail/logic/movie_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final MovieDetailRepo _movieDetailRepo;

  MovieDetailCubit(this._movieDetailRepo) : super(MovieDetailInitial());

  Future<void> fetchMovieData(int movieId) async {
    emit(MovieDetailLoading());

    try {
      final result = await Future.wait([
        _movieDetailRepo.getMovieDetail(movieId),
        _movieDetailRepo.getCastDetail(movieId),
        _movieDetailRepo.getTrailerKey(movieId),
      ]);
      emit(
        MovieDetailLoaded(
          movie: result[0] as MovieDetailModel,
          cast: result[1] as List<CastModel>,
          trailerKey: result[2] as String?,
        ),
      );
    } on NetworkException catch (e) {
      emit(MovieDetailError(e.message));
    } catch (e) {
      emit(MovieDetailError('Could not load movie details. Please try again.'));
    }
  }
}
