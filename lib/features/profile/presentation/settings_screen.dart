import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _enableNotifications = true;
  bool _publicProfile = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.paddingLg,
          children: [
            const Text(
              'Preferences',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // Notifications Toggle
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: SwitchListTile(
                secondary: const Icon(Icons.notifications_outlined, color: AppColors.primary),
                title: const Text('Push Notifications', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Workout reminders and friend activity', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                activeColor: AppColors.primary,
                value: _enableNotifications,
                onChanged: (val) {
                  setState(() {
                    _enableNotifications = val;
                  });
                },
              ),
            ),

            // Public Profile Toggle
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: SwitchListTile(
                secondary: const Icon(Icons.lock_outline, color: AppColors.primary),
                title: const Text('Public Profile', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Allow non-followers to see your posts', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                activeColor: AppColors.primary,
                value: _publicProfile,
                onChanged: (val) {
                  setState(() {
                    _publicProfile = val;
                  });
                },
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
            const Text(
              'App Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // Dark Mode Indicator
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                tileColor: AppColors.card,
                leading: const Icon(Icons.dark_mode_outlined, color: AppColors.primary),
                title: const Text('Theme', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Dark Mode', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                trailing: const Icon(Icons.check, color: AppColors.primary),
              ),
            ),

            // Version info
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                tileColor: AppColors.card,
                leading: const Icon(Icons.info_outline, color: AppColors.primary),
                title: const Text('Version', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Lock-In v1.0.0', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
