import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final profileStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  try {
    final client = Supabase.instance.client;
    final user = client.auth.currentUser;
    if (user == null) {
      return {'workouts': 0, 'points': 0, 'streak': 0};
    }

    final profileResponse = await client
        .from('profiles')
        .select('points, streak_days')
        .eq('id', user.id)
        .maybeSingle();

    final workoutsResponse = await client
        .from('workouts')
        .select('id')
        .eq('user_id', user.id);

    final points = profileResponse?['points'] ?? 0;
    final streak = profileResponse?['streak_days'] ?? 0;
    final workoutsCount = (workoutsResponse as List).length;

    return {
      'workouts': workoutsCount,
      'points': points,
      'streak': streak,
    };
  } catch (_) {
    return {'workouts': 0, 'points': 0, 'streak': 0};
  }
});
