import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/models/post_model.dart';
import '../../domain/repositories/posts_repository.dart';

class SupabasePostsRepository implements PostsRepository {
  final SupabaseClient _client;

  SupabasePostsRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

  @override
  Future<List<PostModel>> fetchPosts() async {
    final response = await _client
        .from('posts')
        .select('*, profiles(username)')
        .order('created_at', ascending: false);

    return (response as List).map((map) {
      final profiles = map['profiles'] as Map<String, dynamic>?;
      final userName = profiles?['username'] ?? 'User';

      return PostModel(
        id: map['id'].toString(),
        userId: map['user_id'].toString(),
        userName: userName,
        title: map['title'] ?? '',
        subtitle: map['subtitle'] ?? '',
        stats: map['stats'] ?? '',
        likes: map['likes'] ?? 0,
        isLiked: false,
        createdAt: DateTime.tryParse(map['created_at'] ?? '') ?? DateTime.now(),
      );
    }).toList();
  }

  @override
  Future<void> createPost({
    required String title,
    required String subtitle,
    required String stats,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('posts').insert({
      'user_id': user.id,
      'title': title,
      'subtitle': subtitle,
      'stats': stats,
    });
  }

  @override
  Future<void> toggleLike(String postId) async {
    // Increment likes count on table row
    await _client.rpc('increment_likes', params: {'post_id': postId});
  }
}
