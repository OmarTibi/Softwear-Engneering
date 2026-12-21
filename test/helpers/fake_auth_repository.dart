import 'dart:async';

import 'package:bookin/auth/account_type.dart';
import 'package:bookin/auth/app_user.dart';
import 'package:bookin/auth/auth_failure.dart';
import 'package:bookin/auth/auth_repository.dart';

class _Account {
  const _Account(this.id, this.password, this.accountType);

  final String id;
  final String password;
  final AccountType accountType;
}

/// In-memory [AuthRepository] used instead of Supabase in tests.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({AppUser? signedInUser}) : _user = signedInUser;

  final StreamController<AppUser?> _controller =
      StreamController<AppUser?>.broadcast();
  final Map<String, _Account> _accounts = <String, _Account>{};
  AppUser? _user;

  final List<String> resetRequests = <String>[];
  bool failReset = false;

  @override
  Future<void> requestPasswordReset(String email) async {
    resetRequests.add(email);
    if (failReset) throw const AuthFailure('Please try again later.');
  }

  /// Emails passed to [signUp], in order, for assertions.
  final List<String> signUpEmails = <String>[];

  /// Account types passed to [signUp], in order, for assertions.
  final List<AccountType> signUpTypes = <AccountType>[];

  /// Registers an account without signing in.
  void addAccount(String email, String password, AccountType accountType) {
    _accounts[email.trim().toLowerCase()] =
        _Account('id-${_accounts.length + 1}', password, accountType);
  }

  @override
  AppUser? get currentUser => _user;

  @override
  Stream<AppUser?> get authStateChanges => _controller.stream;

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required AccountType accountType,
    String? displayName,
  }) async {
    signUpEmails.add(email);
    signUpTypes.add(accountType);
    final String key = email.trim().toLowerCase();
    if (_accounts.containsKey(key)) {
      throw const AuthFailure(
        'This email is already registered. Please sign in instead.',
      );
    }
    addAccount(email, password, accountType);
    final AppUser user = AppUser(
      id: _accounts[key]!.id,
      email: email.trim(),
      accountType: accountType,
    );
    _user = user;
    _controller.add(user);
    return SignUpResult(user: user, needsEmailConfirmation: false);
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    final String key = email.trim().toLowerCase();
    final _Account? account = _accounts[key];
    if (account == null || account.password != password) {
      throw const AuthFailure('Incorrect email or password.');
    }
    final AppUser user = AppUser(
      id: account.id,
      email: email.trim(),
      accountType: account.accountType,
    );
    _user = user;
    _controller.add(user);
    return user;
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }
}
