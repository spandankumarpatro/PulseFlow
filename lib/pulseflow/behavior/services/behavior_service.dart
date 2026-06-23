import '../models/user_event.dart';

class BehaviorService {
  final List<UserEvent> _events = [];

  void trackEvent(UserEvent event) {
    _events.add(event);
  }

  List<UserEvent> get events => List.unmodifiable(_events);

  int get totalEvents => _events.length;
}