import 'package:cineplus/app/theme/app_colors.dart';
import 'package:cineplus/core/di/service_locator.dart';
import 'package:cineplus/core/presentation/widgets/app_error_widget.dart';
import 'package:cineplus/core/presentation/widgets/app_loading_widget.dart';
import 'package:cineplus/features/movie_detail/logic/movie_detail_cubit.dart';
import 'package:cineplus/features/movie_detail/logic/movie_detail_state.dart';
import 'package:cineplus/features/movie_detail/presentation/widgets/movie_cast_list.dart';
import 'package:cineplus/features/movie_detail/presentation/widgets/movie_detail_backdrop.dart';
import 'package:cineplus/features/movie_detail/presentation/widgets/movie_detail_info.dart';
import 'package:cineplus/features/watchlist/presentation/widgets/watchlist_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailScreen extends StatelessWidget {
  final int movieId;
  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MovieDetailCubit>()..fetchMovieData(movieId),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocBuilder<MovieDetailCubit, MovieDetailState>(
          builder: (context, state) {
            return switch (state) {
              MovieDetailInitial() ||
              MovieDetailLoading() => const AppLoadingWidget(),

              MovieDetailLoaded(:final movie, :final cast, :final trailerKey) =>
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          MovieDetailBackdrop(backdropPath: movie.backdropPath),
                          Positioned(
                            top: 0,
                            right: 16,
                            child: SafeArea(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  shape: BoxShape.circle,
                                ),
                                child: WatchlistToggleButton(
                                  id: movie.id,
                                  title: movie.title,
                                  posterPath: movie.posterPath,
                                  voteAverage: movie.voteAverage,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      MovieDetailInfo(
                        movie: movie,
                        onWatchTrailer:
                            trailerKey != null && trailerKey.isNotEmpty
                            ? () {
                                // Navigator.of(context).push(
                                //   MaterialPageRoute(
                                //     builder: (_) => TrailerPlayerScreen(
                                //       videokey: trailerKey,
                                //       movietitle: movie.title,
                                //     ),
                                //   ),
                                // );
                              }
                            : null,
                      ),
                      const SizedBox(height: 24),
                      MovieCastList(cast: cast),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),

              MovieDetailError(:final errorMessage) => AppErrorWidget(
                message: errorMessage,
                onRetry: () =>
                    context.read<MovieDetailCubit>().fetchMovieData(movieId),
              ),
            };
          },
        ),
      ),
    );
  }
}
