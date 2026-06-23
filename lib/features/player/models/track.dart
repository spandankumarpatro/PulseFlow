import 'package:equatable/equatable.dart';

class Track extends Equatable {
  final String id;
  final String title;

  final String artist;
  final String album;

  final String genre;

  final Duration duration;

  final int playCount;
  final int likeCount;
  final int skipCount;

  final double popularityScore;

  final String? coverImageUrl;

  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.genre,
    required this.duration,
    this.playCount = 0,
    this.likeCount = 0,
    this.skipCount = 0,
    this.popularityScore = 0,
    this.coverImageUrl,
  });

  Track copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? genre,
    Duration? duration,
    int? playCount,
    int? likeCount,
    int? skipCount,
    double? popularityScore,
    String? coverImageUrl,
  }) {
    return Track(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      genre: genre ?? this.genre,
      duration: duration ?? this.duration,
      playCount: playCount ?? this.playCount,
      likeCount: likeCount ?? this.likeCount,
      skipCount: skipCount ?? this.skipCount,
      popularityScore:
          popularityScore ?? this.popularityScore,
      coverImageUrl:
          coverImageUrl ?? this.coverImageUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        artist,
        album,
        genre,
        duration,
        playCount,
        likeCount,
        skipCount,
        popularityScore,
        coverImageUrl,
      ];
}