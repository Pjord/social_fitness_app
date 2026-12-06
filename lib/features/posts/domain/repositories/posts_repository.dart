import '../models/post_model.dart';

abstract class PostsRepository {
  Future<List<PostModel>> fetchPosts();
  Future<void> createPost({
    required String title,
    required String subtitle,
    required String stats,
  });
  Future<void> toggleLike(String postId);
}
