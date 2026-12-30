import 'package:cineplus/app/router/app_routes.dart';
import 'package:cineplus/core/presentation/widgets/app_error_widget.dart';
import 'package:cineplus/core/presentation/widgets/app_loading_widget.dart';
import 'package:cineplus/core/presentation/widgets/movie_poster_card.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_cubit.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist')),
      body: BlocBuilder<WatchlistCubit, WatchlistState>(
        builder: (context, state) {
          return switch (state) {
            WatchlistInitial() ||
            WatchlistLoading() => const AppLoadingWidget(),
            WatchlistError(:final errorMessage) => AppErrorWidget(
              message: errorMessage,
            ),
            WatchlistSuccess(:final movies) =>
              movies.isEmpty
                  ? const Center(child: Text('Your watchlist is empty'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: movies.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.68,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemBuilder: (context, index) {
                        final movie = movies[index];
                        return Stack(
                          children: [
                            MoviePosterCard(
                              width: double.infinity,
                              title: movie.title,
                              posterPath: movie.posterPath,
                              voteAverage: movie.voteAverage,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.movieDetail,
                                  arguments: movie.id,
                                );
                              },
                            ),
                            Positioned(
                              top: 8,
                              left: 8,
                              child: GestureDetector(
                                onTap: () => context
                                    .read<WatchlistCubit>()
                                    .removeFromWatchlist(movie.id),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.bookmark_remove_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
          };
        },
      ),
    );
  }
}
