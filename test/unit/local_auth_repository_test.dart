import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/auth/data/repositories/local_auth_repository.dart';

void main() {
  group('LocalAuthRepository Unit Tests', () {
    late LocalAuthRepository repository;

    setUp(() {
      repository = LocalAuthRepository();
    });

    test('signIn completes successfully without error', () async {
      expect(
        repository.signIn(email: 'test@example.com', password: 'password123'),
        completes,
      );
    });

    test('signUp completes successfully without error', () async {
      expect(
        repository.signUp(email: 'test@example.com', password: 'password123', username: 'TestUser'),
        completes,
      );
    });

    test('signOut completes successfully without error', () async {
      expect(repository.signOut(), completes);
    });
  });
}
