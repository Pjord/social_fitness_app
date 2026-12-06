import '../../domain/models/post_model.dart';
import '../../domain/repositories/posts_repository.dart';

class LocalPostsRepository implements PostsRepository {
  final List<PostModel> _posts = [];

  @override
  Future<List<PostModel>> fetchPosts() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_posts);
  }

  @override
  Future<void> createPost({
    required String title,
    required String subtitle,
    required String stats,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final newPost = PostModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'user_local',
      userName: 'Lock-In User',
      title: title,
      subtitle: subtitle,
      stats: stats,
      likes: 0,
      isLiked: false,
      createdAt: DateTime.now(),
    );
    _posts.insert(0, newPost);
  }

  @override
  Future<void> toggleLike(String postId) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final old = _posts[index];
      _posts[index] = old.copyWith(
        isLiked: !old.isLiked,
        likes: old.isLiked ? old.likes - 1 : old.likes + 1,
      );
    }
  }
}
