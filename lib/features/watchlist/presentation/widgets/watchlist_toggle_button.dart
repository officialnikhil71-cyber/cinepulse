import 'package:cineplus/features/watchlist/data/models/watchlist_model.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_cubit.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistToggleButton extends StatelessWidget {
  final int id;
  final String title;
  final String? posterPath;
  final double voteAverage;

  const WatchlistToggleButton({
    super.key,
    required this.id,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistCubit, WatchlistState>(
      builder: (context, state) {
        final isSaved = context.read<WatchlistCubit>().isInWatchlist(id);

        return IconButton(
          icon: Icon(
            isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          ),
          onPressed: () {
            context.read<WatchlistCubit>().toggleWatchlist(
              WatchlistModel(
                id: id,
                title: title,
                posterPath: posterPath,
                voteAverage: voteAverage,
              ),
            );
          },
        );
      },
    );
  }
}
