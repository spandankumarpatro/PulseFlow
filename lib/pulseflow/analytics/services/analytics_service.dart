import '../../behavior/models/user_event.dart';
import '../models/analytics_summary.dart';

class AnalyticsService {
  AnalyticsSummary generateSummary(
    List<UserEvent> events,
  ) {
    final plays = events.where(
      (e) => e.type == UserEventType.play,
    ).length;

    final likes = events.where(
      (e) => e.type == UserEventType.like,
    ).length;

    final skips = events.where(
      (e) => e.type == UserEventType.skip,
    ).length;

    return AnalyticsSummary(
      totalPlays: plays,
      totalLikes: likes,
      totalSkips: skips,
    );
  }
}