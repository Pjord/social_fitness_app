import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseCommentsRepository {
  final SupabaseClient _client;

  SupabaseCommentsRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

  Future<List<Map<String, String>>> fetchComments(String postId) async {
    final response = await _client
        .from('comments')
        .select('*, profiles(username)')
        .eq('post_id', postId)
        .order('created_at', ascending: true);

    return (response as List).map<Map<String, String>>((map) {
      final profiles = map['profiles'] as Map<String, dynamic>?;
      final userName = (profiles?['username'] ?? 'User').toString();

      return {
        'user': userName,
        'text': (map['comment_text'] ?? '').toString(),
        'time': 'Just now',
      };
    }).toList();
  }

  Future<void> addComment({
    required String postId,
    required String text,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('comments').insert({
      'post_id': postId,
      'user_id': user.id,
      'comment_text': text,
    });
  }
}
