import 'package:equatable/equatable.dart';

class WatchlistModel extends Equatable {
  final int id;
  final String title;
  final String? posterPath;
  final double voteAverage;

  const WatchlistModel({
    required this.id,
    required this.title,
    this.posterPath,
    required this.voteAverage,
  });

  factory WatchlistModel.fromMap(Map<dynamic, dynamic> json) {
    return WatchlistModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Untitled',
      posterPath: json['poster_path'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'poster_path': posterPath,
      'vote_average': voteAverage,
    };
  }

  @override
  List<Object?> get props => [id, title, posterPath, voteAverage];
}
