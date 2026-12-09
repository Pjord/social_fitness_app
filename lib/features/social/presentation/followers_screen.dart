import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key});

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  final List<Map<String, dynamic>> _followers = [
    {
      'name': 'Sarah Connor',
      'handle': '@sarah_runner',
      'avatarColor': Colors.pinkAccent,
      'isFollowing': true,
    },
    {
      'name': 'Marcus Vance',
      'handle': '@marcus_lifts',
      'avatarColor': Colors.orangeAccent,
      'isFollowing': false,
    },
    {
      'name': 'Elena Rostova',
      'handle': '@elena_yoga',
      'avatarColor': Colors.purpleAccent,
      'isFollowing': true,
    },
    {
      'name': 'David Kim',
      'handle': '@david_hiit',
      'avatarColor': Colors.tealAccent,
      'isFollowing': false,
    },
  ];

  final List<Map<String, dynamic>> _following = [
    {
      'name': 'Sarah Connor',
      'handle': '@sarah_runner',
      'avatarColor': Colors.pinkAccent,
      'isFollowing': true,
    },
    {
      'name': 'Elena Rostova',
      'handle': '@elena_yoga',
      'avatarColor': Colors.purpleAccent,
      'isFollowing': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Connections'),
          bottom: const TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: 'Followers'),
              Tab(text: 'Following'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildUserList(_followers),
            _buildUserList(_following),
          ],
        ),
      ),
    );
  }

  Widget _buildUserList(List<Map<String, dynamic>> users) {
    if (users.isEmpty) {
      return const Center(
        child: Text(
          'No users found',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: AppSpacing.paddingLg,
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        final isFollowing = user['isFollowing'] as bool;

        return Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            tileColor: AppColors.card,
            leading: CircleAvatar(
              backgroundColor: user['avatarColor'] as Color,
              child: Text(
                (user['name'] as String)[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              user['name'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            subtitle: Text(
              user['handle'] as String,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
            trailing: SizedBox(
              height: 36,
              child: isFollowing
                  ? OutlinedButton(
                      onPressed: () {
                        setState(() {
                          user['isFollowing'] = false;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textSecondary,
                        side: const BorderSide(color: Colors.white30),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: const Text('Following', style: TextStyle(fontSize: 12)),
                    )
                  : ElevatedButton(
                      onPressed: () {
                        setState(() {
                          user['isFollowing'] = true;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: const Text('Follow', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
            ),
          ),
        );
      },
    );
  }
}
