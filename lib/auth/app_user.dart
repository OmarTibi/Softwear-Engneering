import 'account_type.dart';

/// The signed-in user as the app sees it.
class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.accountType,
  });

  final String id;
  final String email;
  final AccountType accountType;
}
