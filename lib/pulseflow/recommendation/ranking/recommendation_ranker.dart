class RecommendationRanker {
  double calculateScore({
    required int playCount,
    required int likes,
    required int skips,
    required double completionRate,
  }) {
    final engagement =
        (playCount * 0.30) +
        (likes * 0.50) -
        (skips * 0.20);

    return engagement + (completionRate * 0.40);
  }
}