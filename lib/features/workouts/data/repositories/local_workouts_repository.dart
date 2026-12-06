import '../../domain/models/workout_model.dart';
import '../../domain/repositories/workouts_repository.dart';

class LocalWorkoutsRepository implements WorkoutsRepository {
  final List<WorkoutModel> _workouts = [];

  @override
  Future<List<WorkoutModel>> fetchWorkouts() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_workouts);
  }

  @override
  Future<void> logWorkout({
    required String activityType,
    required int durationMins,
    required int caloriesBurned,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final workout = WorkoutModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'user_local',
      activityType: activityType,
      durationMins: durationMins,
      caloriesBurned: caloriesBurned,
      createdAt: DateTime.now(),
    );
    _workouts.insert(0, workout);
  }
}
