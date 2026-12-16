import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/core/constants/app_routes.dart';

void main() {
  group('AppRoutes Unit Tests', () {
    test('AppRoutes path constants are unique and valid', () {
      expect(AppRoutes.start, '/start');
      expect(AppRoutes.login, '/login');
      expect(AppRoutes.register, '/register');
      expect(AppRoutes.home, '/');
      expect(AppRoutes.profile, '/profile');
    });
  });
}
