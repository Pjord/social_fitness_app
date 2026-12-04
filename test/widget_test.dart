import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:social_fitness_app/main.dart';

void main() {
  testWidgets('LockInApp renders start screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: LockInApp(),
      ),
    );

    expect(find.byType(LockInApp), findsOneWidget);
  });
}
