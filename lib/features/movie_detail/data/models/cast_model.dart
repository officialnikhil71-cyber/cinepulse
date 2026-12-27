import 'package:equatable/equatable.dart';

class CastModel extends Equatable {
  final int id;
  final String name;
  final String character;
  final String? profilePath;

  const CastModel({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      character: json['character'] as String? ?? '',
      profilePath: json['profile_path'] as String?,
    );
  }

  @override
  List<Object?> get props => [id, name, character, profilePath];
}
