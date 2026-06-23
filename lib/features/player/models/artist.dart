import 'package:equatable/equatable.dart';

class Artist extends Equatable {
  final String id;

  final String name;

  final List<String> genres;

  final int followers;

  final String? imageUrl;

  const Artist({
    required this.id,
    required this.name,
    this.genres = const [],
    this.followers = 0,
    this.imageUrl,
  });

  Artist copyWith({
    String? id,
    String? name,
    List<String>? genres,
    int? followers,
    String? imageUrl,
  }) {
    return Artist(
      id: id ?? this.id,
      name: name ?? this.name,
      genres: genres ?? this.genres,
      followers: followers ?? this.followers,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        genres,
        followers,
        imageUrl,
      ];
}