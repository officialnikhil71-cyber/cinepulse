import 'package:cineplus/app/router/app_routes.dart';
import 'package:cineplus/core/di/service_locator.dart';
import 'package:cineplus/core/presentation/widgets/app_error_widget.dart';
import 'package:cineplus/core/presentation/widgets/app_loading_widget.dart';
import 'package:cineplus/core/presentation/widgets/movie_poster_card.dart';
import 'package:cineplus/features/search/logic/search_cubit.dart';
import 'package:cineplus/features/search/logic/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SearchCubit>(),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => __SearchViewState();
}

class __SearchViewState extends State<_SearchView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: cubit.onQueryChanged,
          decoration: InputDecoration(
            hintText: 'Search movies...',
            border: InputBorder.none,
            suffixIcon: IconButton(
              onPressed: () {
                _controller.clear();
                cubit.clearSearch();
              },
              icon: const Icon(Icons.close),
            ),
          ),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          return switch (state) {
            SearchInitial() => const Center(
              child: Text('Type a movie name to search'),
            ),
            SearchLoading() => const AppLoadingWidget(),
            SearchError(:final errorMessage) => AppErrorWidget(
              message: errorMessage,
              onRetry: () => cubit.onQueryChanged(_controller.text),
            ),
            SearchSuccess(:final movies) when movies.isEmpty => const Center(
              child: Text('No movies found'),
            ),
            SearchSuccess(:final movies) => GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.65,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return MoviePosterCard(
                  title: movie.title,
                  posterPath: movie.posterPath,
                  voteAverage: movie.voteAverage,
                  width: double.infinity,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.movieDetail,
                      arguments: movie.id,
                    );
                  },
                );
              },
            ),
          };
        },
      ),
    );
  }
}
