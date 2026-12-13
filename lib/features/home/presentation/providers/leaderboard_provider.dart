import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final leaderboardProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  try {
    final client = Supabase.instance.client;
    final response = await client
        .from('profiles')
        .select('username, points')
        .order('points', ascending: false)
        .limit(20);

    final list = response as List;
    if (list.isEmpty) {
      return _fallbackLeaderboard();
    }

    return List.generate(list.length, (index) {
      final item = list[index] as Map<String, dynamic>;
      final username = item['username'] ?? 'User';
      final pts = item['points'] ?? 0;
      return {
        'rank': index + 1,
        'name': username,
        'pts': '$pts pts',
        'avatar': 'Athlete',
      };
    });
  } catch (_) {
    return _fallbackLeaderboard();
  }
});

List<Map<String, dynamic>> _fallbackLeaderboard() {
  return [
    {'rank': 1, 'name': 'Sarah Connor', 'pts': '1,420 pts', 'avatar': 'Top Challenger'},
    {'rank': 2, 'name': 'Alex Rivera (You)', 'pts': '1,280 pts', 'avatar': 'Athlete'},
    {'rank': 3, 'name': 'Marcus Vance', 'pts': '1,150 pts', 'avatar': 'Athlete'},
    {'rank': 4, 'name': 'Elena Rostova', 'pts': '980 pts', 'avatar': 'Athlete'},
    {'rank': 5, 'name': 'David Kim', 'pts': '850 pts', 'avatar': 'Athlete'},
  ];
}
