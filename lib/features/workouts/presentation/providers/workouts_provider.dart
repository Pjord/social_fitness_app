import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/local_workouts_repository.dart';
import '../../domain/models/workout_model.dart';
import '../../domain/repositories/workouts_repository.dart';

final workoutsRepositoryProvider = Provider<WorkoutsRepository>((ref) {
  return LocalWorkoutsRepository();
});

class WorkoutsNotifier extends Notifier<List<WorkoutModel>> {
  @override
  List<WorkoutModel> build() {
    return [];
  }

  Future<void> logWorkout({
    required String activityType,
    required int durationMins,
    required int caloriesBurned,
  }) async {
    final repo = ref.read(workoutsRepositoryProvider);
    await repo.logWorkout(
      activityType: activityType,
      durationMins: durationMins,
      caloriesBurned: caloriesBurned,
    );
    state = await repo.fetchWorkouts();
  }
}

final workoutsProvider = NotifierProvider<WorkoutsNotifier, List<WorkoutModel>>(() {
  return WorkoutsNotifier();
});
