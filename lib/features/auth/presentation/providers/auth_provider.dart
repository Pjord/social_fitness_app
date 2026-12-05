import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoggedIn;
  final String? username;

  const AuthState({
    required this.isLoggedIn,
    this.username,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    String? username,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      username: username ?? this.username,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState(isLoggedIn: false));

  void login({required String username}) {
    state = AuthState(
      isLoggedIn: true,
      username: username,
    );
  }

  void logout() {
    state = const AuthState(
      isLoggedIn: false,
      username: null,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
