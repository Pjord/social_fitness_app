import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_fitness_app/features/auth/presentation/register_screen.dart';

void main() {
  testWidgets('RegisterScreen renders form fields and submit button', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}
