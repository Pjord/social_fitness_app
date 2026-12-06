class WorkoutModel {
  final String id;
  final String userId;
  final String activityType;
  final int durationMins;
  final int caloriesBurned;
  final DateTime createdAt;

  const WorkoutModel({
    required this.id,
    required this.userId,
    required this.activityType,
    required this.durationMins,
    required this.caloriesBurned,
    required this.createdAt,
  });

  WorkoutModel copyWith({
    String? id,
    String? userId,
    String? activityType,
    int? durationMins,
    int? caloriesBurned,
    DateTime? createdAt,
  }) {
    return WorkoutModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      activityType: activityType ?? this.activityType,
      durationMins: durationMins ?? this.durationMins,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
