import '../../pulseflow/recommendation/models/recommendation.dart';

class RecommendationDatasource {
  Future<List<Recommendation>> fetchRecommendations() async {
    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    return const [
      Recommendation(
        id: '1',
        title: 'Midnight Drive',
        artist: 'Pulse Artist',
        genre: 'Synthwave',
        score: 95,
      ),
      Recommendation(
        id: '2',
        title: 'Deep Focus',
        artist: 'Flow Beats',
        genre: 'Lo-Fi',
        score: 90,
      ),
    ];
  }
}