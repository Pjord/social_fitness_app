import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/local_auth_repository.dart';
import '../../data/repositories/supabase_auth_repository.dart';
import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  try {
    final client = Supabase.instance.client;
    return SupabaseAuthRepository(client);
  } catch (_) {
    return LocalAuthRepository();
  }
});
