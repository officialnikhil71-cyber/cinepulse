import 'package:cineplus/core/network/dio_client.dart';
import 'package:cineplus/features/home/data/models/movie_model.dart';

class SearchRepo {
  final DioClient _dioClient;

  SearchRepo(this._dioClient);

  Future<List<MovieModel>> searchMovies(String query, {int page = 1}) async {
    final response = await _dioClient.get(
      '/search/movie',
      queryParameters: {'query': query, 'page': page},
    );
    final results = response.data['results'] as List<dynamic>? ?? [];
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }
}
