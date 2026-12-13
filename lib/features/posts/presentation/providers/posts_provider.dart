import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/local_posts_repository.dart';
import '../../data/repositories/supabase_posts_repository.dart';
import '../../domain/models/post_model.dart';
import '../../domain/repositories/posts_repository.dart';

final postsRepositoryProvider = Provider<PostsRepository>((ref) {
  try {
    final client = Supabase.instance.client;
    return SupabasePostsRepository(client);
  } catch (_) {
    return LocalPostsRepository();
  }
});

class PostsNotifier extends Notifier<List<PostModel>> {
  @override
  List<PostModel> build() {
    return [];
  }

  Future<void> fetchPosts() async {
    final repo = ref.read(postsRepositoryProvider);
    state = await repo.fetchPosts();
  }

  Future<void> createPost({
    required String title,
    required String subtitle,
    required String stats,
  }) async {
    final repo = ref.read(postsRepositoryProvider);
    await repo.createPost(title: title, subtitle: subtitle, stats: stats);
    state = await repo.fetchPosts();
  }

  Future<void> toggleLike(String postId) async {
    final repo = ref.read(postsRepositoryProvider);
    await repo.toggleLike(postId);
    state = await repo.fetchPosts();
  }
}

final postsProvider = NotifierProvider<PostsNotifier, List<PostModel>>(() {
  return PostsNotifier();
});
