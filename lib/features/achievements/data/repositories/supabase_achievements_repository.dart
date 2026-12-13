import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAchievementsRepository {
  final SupabaseClient _client;

  SupabaseAchievementsRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

  Future<List<String>> fetchUnlockedAchievements() async {
    final user = _client.auth.currentUser;
    if (user == null) return [];

    final response = await _client
        .from('user_achievements')
        .select('achievement_key')
        .eq('user_id', user.id);

    return (response as List)
        .map((map) => map['achievement_key'].toString())
        .toList();
  }

  Future<void> unlockAchievement(String achievementKey) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('user_achievements').insert({
      'user_id': user.id,
      'achievement_key': achievementKey,
    });
  }
}
