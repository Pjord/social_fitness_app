import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../profile/presentation/providers/profile_stats_provider.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final statsAsync = ref.watch(profileStatsProvider);
    final username = authState.username ?? 'Lock-In User';
    final bio = authState.bio ?? 'Pushing limits every day';

    return SafeArea(
      child: ListView(
        padding: AppSpacing.paddingLg,
        children: [
          // Profile Header
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.primary,
                  child: Icon(
                    Icons.person,
                    size: 48,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  username,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                GestureDetector(
                  onTap: () => context.push(AppRoutes.achievements),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0x1A8BEA54),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      border: Border.all(color: const Color(0x4D8BEA54)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.emoji_events, size: 14, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          '@${username.toLowerCase().replaceAll(' ', '_')} • Level 1 Athlete',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  bio,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Edit Profile Button
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.editProfile),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(140, 36),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                  ),
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit Profile'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // User Stats Row
          Container(
            padding: AppSpacing.paddingMd,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.border),
            ),
            child: statsAsync.when(
              data: (stats) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ProfileStat(title: 'Workouts', value: '${stats['workouts']}'),
                    _ProfileStat(title: 'Points', value: '${stats['points']}'),
                    _ProfileStat(title: 'Streak', value: '${stats['streak']} Days'),
                  ],
                );
              },
              loading: () => const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ProfileStat(title: 'Workouts', value: '...'),
                  _ProfileStat(title: 'Points', value: '...'),
                  _ProfileStat(title: 'Streak', value: '...'),
                ],
              ),
              error: (err, stack) => const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ProfileStat(title: 'Workouts', value: '0'),
                  _ProfileStat(title: 'Points', value: '0'),
                  _ProfileStat(title: 'Streak', value: '0 Days'),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Options List
          _ProfileMenuTile(
            icon: Icons.people_outline,
            title: 'Connections',
            subtitle: 'Manage followers & following users',
            onTap: () => context.push(AppRoutes.followers),
          ),
          _ProfileMenuTile(
            icon: Icons.track_changes,
            title: 'Fitness Goals',
            subtitle: 'Set weight loss, endurance & strength goals',
            onTap: () => context.push(AppRoutes.fitnessGoals),
          ),
          _ProfileMenuTile(
            icon: Icons.emoji_events_outlined,
            title: 'Achievements & Badges',
            subtitle: 'View unlocked milestone badges & trophies',
            onTap: () => context.push(AppRoutes.achievements),
          ),
          const _ProfileMenuTile(
            icon: Icons.favorite_border,
            title: 'Saved Workouts',
            subtitle: 'Bookmarked routines & plans',
          ),
          const _ProfileMenuTile(
            icon: Icons.notifications_none,
            title: 'Notifications',
            subtitle: 'Daily reminders & activity alerts',
          ),
          _ProfileMenuTile(
            icon: Icons.settings_outlined,
            title: 'Settings',
            subtitle: 'Privacy, account & devices',
            onTap: () => context.push(AppRoutes.settings),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Log Out Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () => ref.read(authProvider.notifier).logout(),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.redAccent,
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text(
                'Log Out',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const _ProfileStat({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        tileColor: AppColors.card,
        leading: Icon(icon, color: AppColors.primary),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white38),
        onTap: onTap,
      ),
    );
  }
}
