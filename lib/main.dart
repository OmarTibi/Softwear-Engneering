import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'auth/clear_callback.dart'
    if (dart.library.js_interop) 'auth/clear_callback_web.dart';
import 'auth/supabase_auth_repository.dart';
import 'config/app_config.dart';
import 'screens/auth_gate.dart';
import 'screens/config_error_screen.dart';
import 'screens/login_screen.dart';
import 'screens/new_password_screen.dart';
import 'screens/reset_password_screen.dart';
import 'widgets/auth_layout.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!AppConfig.isConfigured) {
    runApp(const ConfigErrorApp());
    return;
  }

  final callback = kIsWeb ? Uri.base : null;
  final code = callback?.queryParameters['code'];
  final failed = callback?.queryParameters.containsKey('error') == true ||
      (callback?.fragment.startsWith('error=') ?? false);
  if (code != null || failed) clearCallback();
  try {
    await Supabase.initialize(
      authOptions: FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
          detectSessionInUri: code == null && !failed),
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseClientKey,
    );
  } catch (error) {
    runApp(ConfigErrorApp(details: error.toString()));
    return;
  }

  final auth = Supabase.instance.client.auth;
  final app = BookinApp(
      authRepository: SupabaseAuthRepository(Supabase.instance.client));
  if (code != null || failed) {
    try {
      if (failed || code == null) throw const FormatException();
      final result = await auth.exchangeCodeForSession(code);
      if (result.redirectType == AuthChangeEvent.passwordRecovery.name) {
        final userId = result.session.user.id;
        runApp(MaterialApp(
            theme: buildBookinTheme(),
            home: NewPasswordScreen(
              onSave: (password) async {
                if (auth.currentUser?.id != userId) {
                  throw StateError('Session changed');
                }
                await auth.updateUser(UserAttributes(password: password));
              },
              onExit: () async {
                if (auth.currentUser?.id == userId) {
                  await auth.signOut(scope: SignOutScope.local);
                }
                runApp(app);
              },
            )));
        return;
      }
    } catch (error) {
      final message = failed
          ? 'Supabase rejected this link. It may have expired or already been used. Expand the newest message in your inbox and open its link once.'
          : error is AuthException && error.message.contains('verifier')
              ? 'This browser cannot match the request. Request a new link here and open it in this same browser profile.'
              : 'Verification failed. Check your connection and request a fresh link. Keep the same browser profile.';
      runApp(MaterialApp(
          theme: buildBookinTheme(),
          home: AuthLayout(
            title: 'Reset password',
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(message),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: () => runApp(MaterialApp(
                          key: const ValueKey('retryRecovery'),
                          theme: buildBookinTheme(),
                          home: AuthGate(authRepository: app.authRepository),
                          initialRoute: '/login/reset',
                          routes: {
                            '/login': (_) =>
                                LoginScreen(authRepository: app.authRepository),
                            '/login/reset': (_) => ResetPasswordScreen(
                                repository: app.authRepository, email: '')
                          })),
                  child: const Text('Request a new link')),
              TextButton(
                  onPressed: () => runApp(app),
                  child: const Text('Return to Bookin')),
            ]),
          )));
      return;
    }
  }
  runApp(app);
}
