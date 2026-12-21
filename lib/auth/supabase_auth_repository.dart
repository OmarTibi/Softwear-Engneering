import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import 'account_type.dart';
import 'app_user.dart';
import 'auth_failure.dart';
import 'auth_repository.dart';

/// [AuthRepository] backed by Supabase Auth and the `profiles` table.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final supa.SupabaseClient _client;

  @override
  AppUser? get currentUser => _fromUser(_client.auth.currentUser);

  @override
  Stream<AppUser?> get authStateChanges {
    return _client.auth.onAuthStateChange.asyncMap(
      (supa.AuthState state) async {
        final supa.User? user = state.session?.user;
        if (user == null) {
          return null;
        }
        return _withProfile(user);
      },
    );
  }

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required AccountType accountType,
    String? displayName,
  }) async {
    try {
      final String name = displayName?.trim() ?? '';
      final supa.AuthResponse response = await _client.auth.signUp(
        email: email.trim(),
        password: password,
        data: <String, dynamic>{
          'account_type': accountType.value,
          if (name.isNotEmpty) 'display_name': name,
        },
      );
      final supa.User? user = response.user;
      if (user == null) {
        throw const AuthFailure('Registration failed. Please try again.');
      }
      // With email confirmation enabled, Supabase hides duplicate emails by
      // returning a user with no identities instead of an error.
      final List<supa.UserIdentity>? identities = user.identities;
      if (identities != null && identities.isEmpty) {
        throw const AuthFailure(
          'This email is already registered. Please sign in instead.',
        );
      }
      if (response.session == null) {
        return const SignUpResult(needsEmailConfirmation: true);
      }
      return SignUpResult(
        user: _fromUser(user),
        needsEmailConfirmation: false,
      );
    } on supa.AuthException catch (error) {
      throw AuthFailure(_friendlyMessage(error.message));
    } on AuthFailure {
      rethrow;
    } catch (_) {
      throw const AuthFailure(
        'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final supa.AuthResponse response = await _client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final supa.User? user = response.user;
      if (user == null) {
        throw const AuthFailure('Sign in failed. Please try again.');
      }
      return await _withProfile(user);
    } on supa.AuthException catch (error) {
      throw AuthFailure(_friendlyMessage(error.message));
    } on AuthFailure {
      rethrow;
    } catch (_) {
      throw const AuthFailure(
        'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  @override
  Future<void> requestPasswordReset(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email.trim(),
          redirectTo: kIsWeb ? '${Uri.base.origin}/' : null);
    } on supa.AuthException catch (error) {
      if (error.statusCode == '429' ||
          error.code == 'over_email_send_rate_limit' ||
          error.code == 'over_request_rate_limit') {
        throw const AuthFailure(
          'Too many requests. No new email was sent. Wait before trying again.',
        );
      }
      throw const AuthFailure(
        'Could not request a reset. Please try again later.',
      );
    } catch (_) {
      throw const AuthFailure(
        'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } on supa.AuthException catch (error) {
      throw AuthFailure(_friendlyMessage(error.message));
    } catch (_) {
      throw const AuthFailure('Could not sign out. Please try again.');
    }
  }

  /// Builds the user from the session; the account type comes from the
  /// metadata saved at registration.
  AppUser? _fromUser(supa.User? user) {
    if (user == null) {
      return null;
    }
    final Object? raw = user.userMetadata?['account_type'];
    final AccountType type =
        AccountType.fromValue(raw is String ? raw : null) ??
            AccountType.customer;
    return AppUser(id: user.id, email: user.email ?? '', accountType: type);
  }

  /// Reads the account type from `profiles` (the source of truth) and falls
  /// back to the session metadata if the lookup fails.
  Future<AppUser> _withProfile(supa.User user) async {
    final AppUser fallback = _fromUser(user)!;
    try {
      final Map<String, dynamic>? row = await _client
          .from('profiles')
          .select('account_type')
          .eq('id', user.id)
          .maybeSingle();
      final Object? raw = row?['account_type'];
      final String? rawType = raw is String ? raw : null;
      final AccountType? type = AccountType.fromValue(rawType);
      if (type == null) {
        return fallback;
      }
      return AppUser(id: fallback.id, email: fallback.email, accountType: type);
    } catch (_) {
      return fallback;
    }
  }

  String _friendlyMessage(String message) {
    final String lower = message.toLowerCase();
    if (lower.contains('invalid login credentials')) {
      return 'Incorrect email or password.';
    }
    if (lower.contains('already registered') ||
        lower.contains('already exists')) {
      return 'This email is already registered. Please sign in instead.';
    }
    if (lower.contains('email not confirmed')) {
      return 'Please confirm your email first, then sign in.';
    }
    if (lower.contains('password')) {
      return message;
    }
    if (lower.contains('rate limit')) {
      return 'Too many attempts. Please wait a moment and try again.';
    }
    if (message.isEmpty) {
      return 'Something went wrong. Please try again.';
    }
    return message;
  }
}
