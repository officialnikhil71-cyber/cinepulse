import 'package:cineplus/features/home/data/repos/home_repo.dart';
import 'package:cineplus/features/home/logic/home_cubit.dart';
import 'package:cineplus/features/movie_detail/data/repos/movie_detail_repo.dart';
import 'package:cineplus/features/movie_detail/logic/movie_detail_cubit.dart';
import 'package:cineplus/features/search/data/repos/search_repo.dart';
import 'package:cineplus/features/search/logic/search_cubit.dart';
import 'package:cineplus/features/watchlist/data/repos/watchlist_repo.dart';
import 'package:cineplus/features/watchlist/logic/watchlist_cubit.dart';
import 'package:get_it/get_it.dart';

import '../external_services/local_storage_service.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // for local storage
  final localStorageService = LocalStorageService();
  await localStorageService.init();
  sl.registerSingleton<LocalStorageService>(localStorageService);

  // dio client
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // repos
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepository(sl<DioClient>()),
  );
  sl.registerLazySingleton<MovieDetailRepo>(
    () => MovieDetailRepo(sl<DioClient>()),
  );
  sl.registerLazySingleton<SearchRepo>(() => SearchRepo(sl<DioClient>()));
  sl.registerLazySingleton<WatchlistRepo>(
    () => WatchlistRepo(sl<LocalStorageService>()),
  );

  // cubits
  sl.registerFactory<HomeCubit>(() => HomeCubit(sl<HomeRepository>()));
  sl.registerFactory<MovieDetailCubit>(
    () => MovieDetailCubit(sl<MovieDetailRepo>()),
  );
  sl.registerFactory<SearchCubit>(() => SearchCubit(sl<SearchRepo>()));
  sl.registerFactory<WatchlistCubit>(() => WatchlistCubit(sl<WatchlistRepo>()));
}
