import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/local_workouts_repository.dart';
import '../../data/repositories/supabase_workouts_repository.dart';
import '../../domain/models/workout_model.dart';
import '../../domain/repositories/workouts_repository.dart';

final workoutsRepositoryProvider = Provider<WorkoutsRepository>((ref) {
  try {
    final client = Supabase.instance.client;
    return SupabaseWorkoutsRepository(client);
  } catch (_) {
    return LocalWorkoutsRepository();
  }
});

class WorkoutsNotifier extends Notifier<List<WorkoutModel>> {
  @override
  List<WorkoutModel> build() {
    return [];
  }

  Future<void> fetchWorkouts() async {
    final repo = ref.read(workoutsRepositoryProvider);
    state = await repo.fetchWorkouts();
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
