import '../models/workout_model.dart';

abstract class WorkoutsRepository {
  Future<List<WorkoutModel>> fetchWorkouts();
  Future<void> logWorkout({
    required String activityType,
    required int durationMins,
    required int caloriesBurned,
  });
}
