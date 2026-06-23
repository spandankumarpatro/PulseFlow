import '../datasource/recommendation_datasource.dart';
import '../../pulseflow/recommendation/models/recommendation.dart';

class RecommendationRepository {
  final RecommendationDatasource datasource;

  RecommendationRepository(this.datasource);

  Future<List<Recommendation>> getRecommendations() {
    return datasource.fetchRecommendations();
  }
}