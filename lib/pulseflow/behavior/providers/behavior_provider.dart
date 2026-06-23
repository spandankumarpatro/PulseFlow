import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/behavior_service.dart';

final behaviorServiceProvider =
    Provider<BehaviorService>((ref) {
  return BehaviorService();
});