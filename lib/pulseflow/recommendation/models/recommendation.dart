import '../../features/player/models/track.dart';

import '../../pulseflow/recommendation/models/recommendation.dart';

class RecommendationDatasource {
  Future<List<Recommendation>> fetchRecommendations() async {
    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    final tracks = [
      Track(
        id: '1',
        title: 'Midnight Drive',
        artist: 'Pulse Artist',
        album: 'Neon Nights',
        genre: 'Synthwave',
        duration: const Duration(
          minutes: 3,
          seconds: 42,
        ),
        playCount: 120,
        likeCount: 45,
        skipCount: 8,
        popularityScore: 92,
      ),
      Track(
        id: '2',
        title: 'Deep Focus',
        artist: 'Flow Beats',
        album: 'Focus Sessions',
        genre: 'Lo-Fi',
        duration: const Duration(
          minutes: 4,
          seconds: 15,
        ),
        playCount: 90,
        likeCount: 38,
        skipCount: 5,
        popularityScore: 88,
      ),
    ];

    return tracks
        .map(
          (track) => Recommendation(
            track: track,
            score: track.popularityScore,
            reason: 'Popular among similar listeners',
          ),
        )
        .toList();
  }
}