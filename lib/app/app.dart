import 'package:cineplus/app/router/app_router.dart';
import 'package:cineplus/app/router/app_routes.dart';
import 'package:cineplus/core/di/service_locator.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import './theme/app_theme.dart';

class CinePulseApp extends StatelessWidget {
  const CinePulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistCubit>(
          create: (_) => sl<WatchlistCubit>()..loadWatchlist(),
        ),
      ],
      child: MaterialApp(
        title: 'CinePulse',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: AppRoutes.main,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
