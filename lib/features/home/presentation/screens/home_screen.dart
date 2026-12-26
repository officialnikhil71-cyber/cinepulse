import 'package:cineplus/core/presentation/widgets/app_error_widget.dart';
import 'package:cineplus/core/presentation/widgets/app_loading_widget.dart';
import 'package:cineplus/features/home/logic/home_cubit.dart';
import 'package:cineplus/features/home/logic/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('CinePulse')),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() || HomeLoading() => const AppLoadingWidget(),

            HomeLoaded(:final trendingMovies) => Center(
              child: Text('total: ${trendingMovies.length}'),
            ),
            HomeError(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => context.read<HomeCubit>().fetchHomeData(),
            ),
          };
        },
      ),
    );
  }
}
