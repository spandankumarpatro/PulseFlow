import '../models/user_event.dart';
import '../services/behavior_service.dart';

class TrackEventTracker {
  final BehaviorService service;

  TrackEventTracker(this.service);

  void play(String trackId) {
    service.trackEvent(
      UserEvent(
        trackId: trackId,
        type: UserEventType.play,
        timestamp: DateTime.now(),
      ),
    );
  }

  void skip(String trackId) {
    service.trackEvent(
      UserEvent(
        trackId: trackId,
        type: UserEventType.skip,
        timestamp: DateTime.now(),
      ),
    );
  }

  void like(String trackId) {
    service.trackEvent(
      UserEvent(
        trackId: trackId,
        type: UserEventType.like,
        timestamp: DateTime.now(),
      ),
    );
  }
}