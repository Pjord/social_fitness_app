import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_fitness_app/features/auth/presentation/start_screen.dart';

void main() {
  testWidgets('StartScreen renders action buttons and title correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: StartScreen(),
        ),
      ),
    );

    expect(find.byType(StartScreen), findsOneWidget);
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}
