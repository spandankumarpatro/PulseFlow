import 'package:equatable/equatable.dart';

enum AlbumType {
  album,
  single,
  compilation,
}

class Album extends Equatable {
  final String id;

  final String name;

  final String artist;

  final AlbumType type;

  final DateTime? releaseDate;

  final List<String> genres;

  final int totalTracks;

  final double popularityScore;

  final String? coverImageUrl;

  const Album({
    required this.id,
    required this.name,
    required this.artist,
    required this.type,
    this.releaseDate,
    this.genres = const [],
    this.totalTracks = 0,
    this.popularityScore = 0,
    this.coverImageUrl,
  });

  Album copyWith({
    String? id,
    String? name,
    String? artist,
    AlbumType? type,
    DateTime? releaseDate,
    List<String>? genres,
    int? totalTracks,
    double? popularityScore,
    String? coverImageUrl,
  }) {
    return Album(
      id: id ?? this.id,
      name: name ?? this.name,
      artist: artist ?? this.artist,
      type: type ?? this.type,
      releaseDate: releaseDate ?? this.releaseDate,
      genres: genres ?? this.genres,
      totalTracks: totalTracks ?? this.totalTracks,
      popularityScore:
          popularityScore ?? this.popularityScore,
      coverImageUrl:
          coverImageUrl ?? this.coverImageUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        artist,
        type,
        releaseDate,
        genres,
        totalTracks,
        popularityScore,
        coverImageUrl,
      ];
}