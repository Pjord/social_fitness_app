import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_repository_provider.dart';

class AuthState {
  final bool isLoggedIn;
  final bool isLoading;
  final String? username;
  final String? bio;
  final String? errorMessage;

  const AuthState({
    required this.isLoggedIn,
    this.isLoading = false,
    this.username,
    this.bio,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    bool? isLoading,
    String? username,
    String? bio,
    String? errorMessage,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      username: username ?? this.username,
      bio: bio ?? this.bio,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState(
      isLoggedIn: true,
      username: 'Alex Rivera',
      bio: 'Pushing limits every day',
    );
  }

  void login({required String username}) {
    state = AuthState(
      isLoggedIn: true,
      username: username,
      bio: 'Pushing limits every day',
    );
  }

  Future<bool> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.signIn(email: email, password: password);
      final derivedUsername = email.contains('@') ? email.split('@')[0] : 'User';
      state = AuthState(
        isLoggedIn: true,
        isLoading: false,
        username: derivedUsername,
        bio: 'Pushing limits every day',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String username,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.signUp(email: email, password: password, username: username);
      state = AuthState(
        isLoggedIn: true,
        isLoading: false,
        username: username,
        bio: 'Pushing limits every day',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      );
      return false;
    }
  }

  void updateProfile({String? username, String? bio}) {
    state = state.copyWith(
      username: username,
      bio: bio,
    );
  }

  Future<void> logout() async {
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.signOut();
    } catch (_) {}
    state = const AuthState(
      isLoggedIn: false,
      isLoading: false,
      username: null,
      bio: null,
    );
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});
