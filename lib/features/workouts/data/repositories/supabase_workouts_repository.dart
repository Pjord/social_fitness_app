import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/models/workout_model.dart';
import '../../domain/repositories/workouts_repository.dart';

class SupabaseWorkoutsRepository implements WorkoutsRepository {
  final SupabaseClient _client;

  SupabaseWorkoutsRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

  @override
  Future<List<WorkoutModel>> fetchWorkouts() async {
    final user = _client.auth.currentUser;
    if (user == null) return [];

    final response = await _client
        .from('workouts')
        .select('*')
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return (response as List).map((map) {
      return WorkoutModel(
        id: map['id'].toString(),
        userId: map['user_id'].toString(),
        activityType: map['activity_type'] ?? 'Workout',
        durationMins: map['duration_mins'] ?? 0,
        caloriesBurned: map['calories_burned'] ?? 0,
        createdAt: DateTime.tryParse(map['created_at'] ?? '') ?? DateTime.now(),
      );
    }).toList();
  }

  @override
  Future<void> logWorkout({
    required String activityType,
    required int durationMins,
    required int caloriesBurned,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('workouts').insert({
      'user_id': user.id,
      'activity_type': activityType,
      'duration_mins': durationMins,
      'calories_burned': caloriesBurned,
    });
  }
}
