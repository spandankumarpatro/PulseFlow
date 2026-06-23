import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final int totalPlays;
  final int totalLikes;
  final int totalSkips;

  const UserProfile({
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