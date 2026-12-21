import 'account_type.dart';
import 'app_user.dart';

/// Result of a registration request.
class SignUpResult {
  const SignUpResult({this.user, required this.needsEmailConfirmation});

  /// The signed-in user, or null when the email must be confirmed first.
  final AppUser? user;

  /// True when Supabase requires the user to confirm the email before sign-in.
  final bool needsEmailConfirmation;
}

/// Account-access operations used by the UI.
///
/// The UI depends on this interface only, so it can be tested with a fake and
/// the Supabase implementation can be replaced without touching the screens.
abstract class AuthRepository {
  /// The current user, or null when signed out.
  AppUser? get currentUser;

  /// Emits the current user (or null) whenever the auth state changes.
  Stream<AppUser?> get authStateChanges;

  /// Creates an account. Throws [AuthFailure] with a readable message on error.
  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required AccountType accountType,
    String? displayName,
  });

  /// Signs in. Throws [AuthFailure] with a readable message on error.
  Future<AppUser> signIn({required String email, required String password});

  Future<void> requestPasswordReset(String email);

  /// Ends the session.
  Future<void> signOut();
}
