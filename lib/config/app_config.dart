/// Build-time configuration, passed with `--dart-define` or
/// `--dart-define-from-file=env.json`.
///
/// Supabase publishable keys are intended for client applications. Database
/// access must still be protected by Row Level Security (RLS) policies.
class AppConfig {
  const AppConfig._();

  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// Current Supabase client key name.
  static const String supabasePublishableKey =
      String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  /// Backward compatibility with older local env files.
  static const String _legacyAnonKey =
      String.fromEnvironment('SUPABASE_ANON_KEY');

  /// Supabase Flutter's initialize API currently names this parameter
  /// `anonKey`; it accepts the project's client publishable key as well.
  static String get supabaseClientKey => supabasePublishableKey.isNotEmpty
      ? supabasePublishableKey
      : _legacyAnonKey;

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabaseClientKey.isNotEmpty;
}
