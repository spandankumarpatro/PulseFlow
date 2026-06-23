import 'package:equatable/equatable.dart';

enum UserEventType {
  play,
  pause,
  skip,
  like,
  complete,
}

class UserEvent extends Equatable {
  final String trackId;
  final UserEventType type;
  final DateTime timestamp;

  const UserEvent({
    required this.trackId,
    required this.type,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
        trackId,
        type,
        timestamp,
      ];
}