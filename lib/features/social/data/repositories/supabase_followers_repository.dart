import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseFollowersRepository {
  final SupabaseClient _client;

  SupabaseFollowersRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchFollowers() async {
    final user = _client.auth.currentUser;
    if (user == null) return [];

    final response = await _client
        .from('followers')
        .select('*, profiles!followers_follower_id_fkey(username, avatar_url)')
        .eq('following_id', user.id);

    return (response as List).map((map) {
      final profile = map['profiles'] as Map<String, dynamic>?;
      final name = profile?['username'] ?? 'User';
      return {
        'name': name,
        'handle': '@${name.toString().toLowerCase().replaceAll(' ', '_')}',
        'isFollowing': true,
      };
    }).toList();
  }

  Future<void> followUser(String targetUserId) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('followers').insert({
      'follower_id': user.id,
      'following_id': targetUserId,
    });
  }

  Future<void> unfollowUser(String targetUserId) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client
        .from('followers')
        .delete()
        .eq('follower_id', user.id)
        .eq('following_id', targetUserId);
  }
}
