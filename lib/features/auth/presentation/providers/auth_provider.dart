import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoggedIn;
  final String? username;
  final String? bio;

  const AuthState({
    required this.isLoggedIn,
    this.username,
    this.bio,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    String? username,
    String? bio,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      username: username ?? this.username,
      bio: bio ?? this.bio,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState(isLoggedIn: false);
  }

  void login({required String username}) {
    state = AuthState(
      isLoggedIn: true,
      username: username,
      bio: 'Pushing limits every day 🏃‍♂️',
    );
  }

  void updateProfile({String? username, String? bio}) {
    state = state.copyWith(
      username: username,
      bio: bio,
    );
  }

  void logout() {
    state = const AuthState(
      isLoggedIn: false,
      username: null,
      bio: null,
    );
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});
