import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.logIn),
      ),
      body: const Center(
        child: Text('Login Screen'),
      ),
    );
  }
}
