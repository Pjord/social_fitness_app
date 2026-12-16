import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/posts/domain/models/post_model.dart';

void main() {
  group('PostModel Unit Tests', () {
    final now = DateTime.now();
    final sampleMap = {
      'id': 'post-100',
      'user_id': 'user-456',
      'title': 'Morning Run',
      'subtitle': 'Pushed for 5km today!',
      'stats': '5.0 km • 25 mins',
      'image_url': 'https://example.com/image.png',
      'likes': 12,
      'created_at': now.toIso8601String(),
    };

    test('fromMap creates valid PostModel instance', () {
      final post = PostModel.fromMap(sampleMap);

      expect(post.id, 'post-100');
      expect(post.userId, 'user-456');
      expect(post.title, 'Morning Run');
      expect(post.likes, 12);
      expect(post.imageUrl, 'https://example.com/image.png');
    });

    test('toMap serializes PostModel instance accurately', () {
      final post = PostModel(
        id: 'post-100',
        userId: 'user-456',
        title: 'Gym Workout',
        subtitle: 'Heavy leg day',
        stats: '60 mins • 450 kcal',
        likes: 5,
        createdAt: now,
      );

      final map = post.toMap();

      expect(map['user_id'], 'user-456');
      expect(map['title'], 'Gym Workout');
      expect(map['subtitle'], 'Heavy leg day');
      expect(map['likes'], 5);
    });
  });
}
