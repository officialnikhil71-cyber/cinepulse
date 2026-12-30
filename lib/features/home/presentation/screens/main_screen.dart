import 'package:cineplus/core/di/service_locator.dart';
import 'package:cineplus/features/home/logic/home_cubit.dart';
import 'package:cineplus/features/home/presentation/screens/home_screen.dart';
import 'package:cineplus/features/search/presentation/screens/search_screen.dart';
import 'package:cineplus/features/watchlist/presentation/screens/watchlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeCubit>()..fetchHomeData(),
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: const [HomeScreen(), SearchScreen(), WatchlistScreen()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
          ],
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
        ),
      ),
    );
  }
}
