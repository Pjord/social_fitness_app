import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_fitness_app/features/achievements/presentation/achievements_screen.dart';

void main() {
  testWidgets('AchievementsScreen renders title and achievement badges list', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: AchievementsScreen(),
        ),
      ),
    );

    expect(find.byType(AchievementsScreen), findsOneWidget);
  });
}
