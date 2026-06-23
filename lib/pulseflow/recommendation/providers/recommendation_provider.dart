import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/datasource/recommendation_datasource.dart';
import '../../../data/repositories/recommendation_repository.dart';

import '../../profile/providers/user_profile_provider.dart';

import '../models/recommendation.dart';
import '../services/recommendation_service.dart';

final recommendationDatasourceProvider =
    Provider<RecommendationDatasource>((ref) {
  return RecommendationDatasource();
});

final recommendationRepositoryProvider =
    Provider<RecommendationRepository>((ref) {
  return RecommendationRepository(
    ref.watch(recommendationDatasourceProvider),
  );
});

final recommendationServiceProvider =
    Provider<RecommendationService>((ref) {
  return RecommendationService(
    ref.watch(recommendationRepositoryProvider),
  );
});

final recommendationProvider =
    FutureProvider<List<Recommendation>>((ref) async {
  final profile = await ref.watch(
    userProfileProvider.future,
  );

  return ref
      .watch(recommendationServiceProvider)
      .getRecommendations(
        profile: profile,
      );
});