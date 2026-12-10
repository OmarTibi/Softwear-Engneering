import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'auth/supabase_auth_repository.dart';
import 'config/app_config.dart';
import 'screens/config_error_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!AppConfig.isConfigured) {
    runApp(const ConfigErrorApp());
    return;
  }

  try {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseClientKey,
    );
  } catch (error) {
    runApp(ConfigErrorApp(details: error.toString()));
    return;
  }

  runApp(
    BookinApp(
      authRepository: SupabaseAuthRepository(Supabase.instance.client),
    ),
  );
}
