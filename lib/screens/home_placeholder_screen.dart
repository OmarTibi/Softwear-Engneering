import 'package:flutter/material.dart';

import '../auth/app_user.dart';
import '../auth/auth_failure.dart';
import '../auth/auth_repository.dart';
import '../public_listings.dart';
import 'public_listings_screen.dart';

/// Authenticated placeholder shown after sign-in (not a dashboard feature).
/// Also hosts US-03: sign out.
class HomePlaceholderScreen extends StatefulWidget {
  const HomePlaceholderScreen({
    super.key,
    required this.user,
    required this.authRepository,
  });

  final AppUser user;
  final AuthRepository authRepository;

  @override
  State<HomePlaceholderScreen> createState() => _HomePlaceholderScreenState();
}

class _HomePlaceholderScreenState extends State<HomePlaceholderScreen> {
  bool _signingOut = false;

  Future<void> _signOut() async {
    if (_signingOut) {
      return;
    }
    setState(() {
      _signingOut = true;
    });
    try {
      await widget.authRepository.signOut();
      // The auth gate returns to the welcome screen when the session ends.
    } on AuthFailure catch (failure) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      );
    } finally {
      if (mounted) {
        setState(() {
          _signingOut = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      key: const Key('home_screen'),
      appBar: AppBar(title: const Text('Bookin')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Icon(
                    Icons.verified_user,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'You are signed in',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Email: ${widget.user.email}',
                    key: const Key('home_email'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Account type: ${widget.user.accountType.label}',
                    key: const Key('home_account_type'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PublicListingsScreen(
                            load: fetchPublicListings),
                      ),
                    ),
                    icon: const Icon(Icons.explore_outlined),
                    label: const Text('Browse services'),
                  ),
                  const SizedBox(height: 32),
                  OutlinedButton.icon(
                    key: const Key('sign_out_button'),
                    onPressed: _signingOut ? null : _signOut,
                    icon: const Icon(Icons.logout),
                    label: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
