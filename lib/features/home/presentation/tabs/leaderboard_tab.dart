import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/leaderboard_provider.dart';

class LeaderboardTab extends ConsumerWidget {
  const LeaderboardTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leaderboardAsync = ref.watch(leaderboardProvider);

    return SafeArea(
      child: ListView(
        padding: AppSpacing.paddingLg,
        children: [
          const Text(
            'Leaderboard',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text(
            'Weekly competition rankings',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Podium Banner Card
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
            child: const Column(
              children: [
                Icon(Icons.emoji_events, size: 48, color: AppColors.primary),
                SizedBox(height: AppSpacing.sm),
                Text(
                  'Top Challenger',
                  style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                ),
                Text(
                  'Weekly Competition',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  'Live Leaderboard',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          const Text(
            'Rankings',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.md),

          leaderboardAsync.when(
            data: (leaderboard) {
              if (leaderboard.isEmpty) {
                return Container(
                  padding: AppSpacing.paddingLg,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.leaderboard_outlined,
                          size: 40,
                          color: AppColors.textMuted,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        Text(
                          'No rankings active',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Column(
                children: leaderboard.map((item) {
                  final isTop1 = item['rank'] == 1;
                  return Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                    padding: AppSpacing.paddingMd,
                    decoration: BoxDecoration(
                      color: isTop1
                          ? const Color(0x268BEA54)
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: isTop1
                          ? Border.all(color: AppColors.primary)
                          : Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 24,
                          child: Text(
                            '#${item['rank']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isTop1 ? AppColors.primary : AppColors.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: isTop1 ? AppColors.primary : Colors.white10,
                          child: Text(
                            (item['name'] as String)[0],
                            style: TextStyle(
                              color: isTop1 ? Colors.black : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            item['name'] as String,
                            style: TextStyle(
                              fontWeight: isTop1 ? FontWeight.bold : FontWeight.normal,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Text(
                          item['pts'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (err, _) => Center(
              child: Text(
                'Error loading rankings: $err',
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
