import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/posts/data/repositories/local_posts_repository.dart';
import 'package:social_fitness_app/features/posts/domain/models/post_model.dart';

void main() {
  group('LocalPostsRepository Unit Tests', () {
    late LocalPostsRepository repository;

    setUp(() {
      repository = LocalPostsRepository();
    });

    test('getPosts returns non-empty list of initial posts', () async {
      final posts = await repository.getPosts();

      expect(posts, isA<List<PostModel>>());
      expect(posts.isNotEmpty, true);
    });

    test('createPost inserts new post at the top of the feed', () async {
      final newPost = PostModel(
        id: 'post-new',
        userId: 'user-123',
        title: 'Evening Jog',
        subtitle: 'Ran 4km around the park',
        stats: '4km • 20 mins',
        likes: 0,
        createdAt: DateTime.now(),
      );

      await repository.createPost(newPost);
      final posts = await repository.getPosts();

      expect(posts.first.title, 'Evening Jog');
      expect(posts.first.id, 'post-new');
    });

    test('likePost increments like count on specified post', () async {
      final initialPosts = await repository.getPosts();
      final targetPost = initialPosts.first;
      final initialLikes = targetPost.likes;

      await repository.likePost(targetPost.id);
      final updatedPosts = await repository.getPosts();
      final updatedPost = updatedPosts.firstWhere((p) => p.id == targetPost.id);

      expect(updatedPost.likes, initialLikes + 1);
    });
  });
}
