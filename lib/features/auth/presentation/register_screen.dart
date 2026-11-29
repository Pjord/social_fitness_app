import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.signUp),
      ),
      body: const Center(
        child: Text('Register Screen'),
      ),
    );
  }
}
