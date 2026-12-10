import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class FitnessGoalsScreen extends StatefulWidget {
  const FitnessGoalsScreen({super.key});

  @override
  State<FitnessGoalsScreen> createState() => _FitnessGoalsScreenState();
}

class _FitnessGoalsScreenState extends State<FitnessGoalsScreen> {
  double _stepsGoal = 10000;
  double _minutesGoal = 45;
  double _caloriesGoal = 500;

  void _handleSave() {
    context.pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fitness goals updated successfully! 🎯'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Goals'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.paddingLg,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Set Your Targets',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Customize your daily health and workout milestones',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Steps Goal Card
              _GoalCard(
                icon: Icons.directions_walk,
                title: 'Daily Steps Goal',
                valueText: '${_stepsGoal.toInt()} steps',
                child: Slider(
                  value: _stepsGoal,
                  min: 3000,
                  max: 25000,
                  divisions: 22,
                  activeColor: AppColors.primary,
                  label: '${_stepsGoal.toInt()} steps',
                  onChanged: (val) {
                    setState(() {
                      _stepsGoal = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Active Minutes Card
              _GoalCard(
                icon: Icons.timer,
                title: 'Active Time Goal',
                valueText: '${_minutesGoal.toInt()} minutes',
                child: Slider(
                  value: _minutesGoal,
                  min: 15,
                  max: 120,
                  divisions: 21,
                  activeColor: AppColors.primary,
                  label: '${_minutesGoal.toInt()} mins',
                  onChanged: (val) {
                    setState(() {
                      _minutesGoal = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Calorie Burn Card
              _GoalCard(
                icon: Icons.local_fire_department,
                title: 'Daily Calorie Target',
                valueText: '${_caloriesGoal.toInt()} kcal',
                child: Slider(
                  value: _caloriesGoal,
                  min: 200,
                  max: 1500,
                  divisions: 26,
                  activeColor: AppColors.primary,
                  label: '${_caloriesGoal.toInt()} kcal',
                  onChanged: (val) {
                    setState(() {
                      _caloriesGoal = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _handleSave,
                  child: const Text('Save Goals'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String valueText;
  final Widget child;

  const _GoalCard({
    required this.icon,
    required this.title,
    required this.valueText,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.paddingMd,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ],
              ),
              Text(
                valueText,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          child,
        ],
      ),
    );
  }
}
