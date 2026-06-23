import 'package:equatable/equatable.dart';

class AnalyticsSummary extends Equatable {
  final int totalPlays;
  final int totalLikes;
  final int totalSkips;

  const AnalyticsSummary({
    required this.totalPlays,
    required this.totalLikes,
    required this.totalSkips,
  });

  @override
  List<Object?> get props => [
        totalPlays,
        totalLikes,
        totalSkips,
      ];
}