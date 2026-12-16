import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/core/theme/app_colors.dart';
import 'package:social_fitness_app/core/theme/app_spacing.dart';
import 'package:social_fitness_app/core/theme/app_theme.dart';

void main() {
  group('AppTheme & AppColors Unit Tests', () {
    test('AppTheme.darkTheme uses Dark brightness', () {
      final theme = AppTheme.darkTheme;
      expect(theme.brightness, Brightness.dark);
    });

    test('AppColors contains primary accent color', () {
      expect(AppColors.primary, isNotNull);
      expect(AppColors.background, isNotNull);
      expect(AppColors.surface, isNotNull);
    });

    test('AppSpacing dimensions are strictly positive', () {
      expect(AppSpacing.xs, greaterThan(0));
      expect(AppSpacing.sm, greaterThan(AppSpacing.xs));
      expect(AppSpacing.md, greaterThan(AppSpacing.sm));
      expect(AppSpacing.lg, greaterThan(AppSpacing.md));
      expect(AppSpacing.xl, greaterThan(AppSpacing.lg));
    });
  });
}
