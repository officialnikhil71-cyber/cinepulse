import 'package:cineplus/core/network/dio_client.dart';
import 'package:cineplus/features/movie_detail/data/models/cast_model.dart';
import 'package:cineplus/features/movie_detail/data/models/movie_detail_model.dart';

class MovieDetailRepo {
  final DioClient _dioClient;
  MovieDetailRepo(this._dioClient);

  Future<MovieDetailModel> getMovieDetail(int movieId) async {
    final response = await _dioClient.get('/movie/$movieId');
    return MovieDetailModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<CastModel>> getCastDetail(int movieId) async {
    final response = await _dioClient.get('/movie/$movieId/credits');
    final castList = response.data['cast'] as List<dynamic>? ?? [];
    return castList
        .map((c) => CastModel.fromJson(c as Map<String, dynamic>))
        .toList();
  }

  Future<String?> getTrailerKey(int movieId) async {
    final response = await _dioClient.get('/movie/$movieId/videos');
    final results = response.data['results'] as List<dynamic>? ?? [];
    for (final video in results) {
      final map = video as Map<String, dynamic>;
      if (map['site'] == 'YouTube' && map['type'] == 'Trailer') {
        return map['key'] as String?;
      }
    }
    return null;
  }
}
