import '../../../../core/network/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/movie_model.dart';

class HomeRepository {
  final DioClient _dioClient;

  HomeRepository(this._dioClient);

  /// Private DRY helper for endpoints returning TMDB movie lists
  Future<List<MovieModel>> _fetchMovieList(
    String endpoint, {
    int page = 1,
  }) async {
    final response = await _dioClient.get(
      endpoint,
      queryParameters: {'page': page},
    );

    final results = response.data['results'] as List<dynamic>? ?? [];
    return results
        .map((json) => MovieModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<MovieModel>> getTrendingMovies({int page = 1}) {
    return _fetchMovieList(ApiConstants.trendingMovies, page: page);
  }

  Future<List<MovieModel>> getPopularMovies({int page = 1}) {
    return _fetchMovieList(ApiConstants.popularMovies, page: page);
  }

  Future<List<MovieModel>> getTopRatedMovies({int page = 1}) {
    return _fetchMovieList(ApiConstants.topRatedMovies, page: page);
  }

  Future<List<MovieModel>> getUpcomingMovies({int page = 1}) {
    return _fetchMovieList(ApiConstants.upcomingMovies, page: page);
  }

  /// Returns a map of {genreId: genreName} for easy lookup in UI
  Future<Map<int, String>> getGenres() async {
    final response = await _dioClient.get(ApiConstants.genreList);
    final genresList = response.data['genres'] as List<dynamic>? ?? [];

    final Map<int, String> genreMap = {};
    for (final item in genresList) {
      final map = item as Map<String, dynamic>;
      final id = map['id'] as int?;
      final name = map['name'] as String?;
      if (id != null && name != null) {
        genreMap[id] = name;
      }
    }
    return genreMap;
  }
}
