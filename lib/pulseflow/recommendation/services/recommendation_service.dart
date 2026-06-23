import '../../../data/repositories/recommendation_repository.dart';

import '../../profile/models/user_profile.dart';
import '../models/recommendation.dart';
import '../ranking/recommendation_ranker.dart';

class RecommendationService {
  final RecommendationRepository repository;

  RecommendationService(this.repository);

  final RecommendationRanker _ranker =
      RecommendationRanker();

  Future<List<Recommendation>> getRecommendations({
    UserProfile? profile,
  }) async {
    final recommendations =
        await repository.getRecommendations();

    if (profile == null) {
      return recommendations;
    }

    final affinityScore =
        _ranker.calculateScore(
      playCount: profile.totalPlays,
      likes: profile.totalLikes,
      skips: profile.totalSkips,
      completionRate: 0.85,
    );

    return recommendations
        .map(
          (recommendation) => Recommendation(
            track: recommendation.track,
            score:
                recommendation.score + affinityScore,
            reason: recommendation.reason,
          ),
        )
        .toList()
      ..sort(
        (a, b) =>
            b.score.compareTo(a.score),
      );
  }
}