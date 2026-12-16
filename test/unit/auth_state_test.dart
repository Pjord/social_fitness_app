import 'package:flutter_test/flutter_test.dart';
import 'package:social_fitness_app/features/auth/presentation/providers/auth_provider.dart';

void main() {
  group('AuthState Unit Tests', () {
    test('Default AuthState has isLoggedIn false and no errors', () {
      const state = AuthState(isLoggedIn: false);

      expect(state.isLoggedIn, false);
      expect(state.isLoading, false);
      expect(state.username, null);
      expect(state.errorMessage, null);
    });

    test('copyWith correctly updates specified fields immutably', () {
      const initialState = AuthState(isLoggedIn: false);
      final updatedState = initialState.copyWith(
        isLoggedIn: true,
        username: 'TestUser',
        isLoading: false,
      );

      expect(updatedState.isLoggedIn, true);
      expect(updatedState.username, 'TestUser');
      expect(updatedState.isLoading, false);
      expect(initialState.isLoggedIn, false); // Original state remains untouched
    });
  });
}
