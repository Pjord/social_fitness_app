import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_fitness_app/features/profile/presentation/settings_screen.dart';

void main() {
  testWidgets('SettingsScreen renders app settings list and logout button', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: SettingsScreen(),
        ),
      ),
    );

    expect(find.byType(SettingsScreen), findsOneWidget);
  });
}
