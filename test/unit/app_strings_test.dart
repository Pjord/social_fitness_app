import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/core/constants/app_strings.dart';

void main() {
  group('AppStrings Unit Tests', () {
    test('appName is correctly defined as LockIn', () {
      expect(AppStrings.appName, 'LockIn');
    });

    test('Auth related strings are non-empty', () {
      expect(AppStrings.login.isNotEmpty, true);
      expect(AppStrings.register.isNotEmpty, true);
      expect(AppStrings.emailHint.isNotEmpty, true);
      expect(AppStrings.passwordHint.isNotEmpty, true);
    });

    test('Navigation tab label strings are valid', () {
      expect(AppStrings.tabHome, 'Home');
      expect(AppStrings.tabLeaderboard, 'Leaderboard');
      expect(AppStrings.tabWorkouts, 'Workouts');
      expect(AppStrings.tabProfile, 'Profile');
    });
  });
}
