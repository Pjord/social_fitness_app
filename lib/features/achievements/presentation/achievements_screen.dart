import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = [
      {
        'title': 'First Step',
        'desc': 'Logged your first activity on Lock-In',
        'points': '+25 pts',
        'icon': Icons.fitness_center,
        'unlocked': true,
      },
      {
        'title': 'First 5K Run',
        'desc': 'Completed your first 5.0 km running activity',
        'points': '+50 pts',
        'icon': Icons.directions_run,
        'unlocked': true,
      },
      {
        'title': '7-Day Streak Master',
        'desc': 'Maintained a 7-day consecutive workout streak',
        'points': '+100 pts',
        'icon': Icons.bolt,
        'unlocked': true,
      },
      {
        'title': 'Calorie Crusher',
        'desc': 'Burn a total of 5,000 kcal through workouts',
        'points': '+150 pts',
        'icon': Icons.local_fire_department,
        'unlocked': false,
      },
      {
        'title': 'Century Club',
        'desc': 'Log 100 total workouts on your profile',
        'points': '+200 pts',
        'icon': Icons.emoji_events,
        'unlocked': false,
      },
      {
        'title': 'Zen Master',
        'desc': 'Complete 10 yoga and flexibility sessions',
        'points': '+75 pts',
        'icon': Icons.self_improvement,
        'unlocked': false,
      },
    ];

    final unlockedCount = achievements.where((a) => a['unlocked'] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements & Badges'),
      ),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.paddingLg,
          children: [
            // Trophy Overview Header Card
            Container(
              padding: AppSpacing.paddingLg,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0x338BEA54),
                    AppColors.card,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: const Color(0x4D8BEA54)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.emoji_events, size: 56, color: AppColors.primary),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'Milestone Trophies',
                    style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  ),
                  Text(
                    '$unlockedCount of ${achievements.length} Badges Unlocked',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            const Text(
              'Milestones',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),

            ...achievements.map((item) {
              final isUnlocked = item['unlocked'] as bool;
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                padding: AppSpacing.paddingMd,
                decoration: BoxDecoration(
                  color: isUnlocked
                      ? const Color(0x1A8BEA54)
                      : AppColors.card,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(
                    color: isUnlocked ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: isUnlocked
                          ? AppColors.primary
                          : Colors.white10,
                      child: Icon(
                        item['icon'] as IconData,
                        color: isUnlocked ? Colors.black : AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item['title'] as String,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: isUnlocked ? Colors.white : AppColors.textMuted,
                                ),
                              ),
                              Text(
                                item['points'] as String,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: isUnlocked ? AppColors.primary : AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            item['desc'] as String,
                            style: TextStyle(
                              color: isUnlocked ? AppColors.textSecondary : AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Icon(
                      isUnlocked ? Icons.check_circle : Icons.lock_outline,
                      color: isUnlocked ? AppColors.primary : AppColors.textMuted,
                      size: 20,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
