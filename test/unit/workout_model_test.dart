import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/workouts/domain/models/workout_model.dart';

void main() {
  group('WorkoutModel Unit Tests', () {
    final now = DateTime.now();
    final sampleMap = {
      'id': 'workout-123',
      'user_id': 'user-456',
      'activity_type': 'Running',
      'duration_mins': 45,
      'calories_burned': 350,
      'created_at': now.toIso8601String(),
    };

    test('fromMap creates valid WorkoutModel object', () {
      final workout = WorkoutModel.fromMap(sampleMap);

      expect(workout.id, 'workout-123');
      expect(workout.userId, 'user-456');
      expect(workout.activityType, 'Running');
      expect(workout.durationMins, 45);
      expect(workout.caloriesBurned, 350);
    });

    test('toMap converts WorkoutModel object to valid Map', () {
      final workout = WorkoutModel(
        id: 'workout-123',
        userId: 'user-456',
        activityType: 'Weightlifting',
        durationMins: 60,
        caloriesBurned: 400,
        createdAt: now,
      );

      final map = workout.toMap();

      expect(map['user_id'], 'user-456');
      expect(map['activity_type'], 'Weightlifting');
      expect(map['duration_mins'], 60);
      expect(map['calories_burned'], 400);
    });
  });
}
