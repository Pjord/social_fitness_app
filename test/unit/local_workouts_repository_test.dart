import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/workouts/data/repositories/local_workouts_repository.dart';
import 'package:social_fitness_app/features/workouts/domain/models/workout_model.dart';

void main() {
  group('LocalWorkoutsRepository Unit Tests', () {
    late LocalWorkoutsRepository repository;

    setUp(() {
      repository = LocalWorkoutsRepository();
    });

    test('getWorkouts returns initial mock list of workouts', () async {
      final workouts = await repository.getWorkouts('user-123');

      expect(workouts, isA<List<WorkoutModel>>());
      expect(workouts.isNotEmpty, true);
    });

    test('logWorkout adds new workout to repository list', () async {
      final initialWorkouts = await repository.getWorkouts('user-123');
      final initialCount = initialWorkouts.length;

      final newWorkout = WorkoutModel(
        id: 'workout-new',
        userId: 'user-123',
        activityType: 'Cycling',
        durationMins: 30,
        caloriesBurned: 250,
        createdAt: DateTime.now(),
      );

      await repository.logWorkout(newWorkout);
      final updatedWorkouts = await repository.getWorkouts('user-123');

      expect(updatedWorkouts.length, initialCount + 1);
      expect(updatedWorkouts.first.activityType, 'Cycling');
    });
  });
}
