import 'package:flutter/material.dart';

import '../auth/auth_repository.dart';
import '../public_listings.dart';
import 'public_listings_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// First screen for visitors who are not signed in.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.authRepository,
    this.loadListings = fetchPublicListings,
  });

  final AuthRepository authRepository;
  final Future<List<PublicListing>> Function() loadListings;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      key: const Key('welcome_screen'),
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
                    Icons.event_available,
                    size: 72,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Bookin',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Discover, compare and book hotels, places and services.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 40),
                  FilledButton.tonalIcon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            PublicListingsScreen(load: loadListings),
                      ),
                    ),
                    icon: const Icon(Icons.explore_outlined),
                    label: const Text('Browse services'),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    key: const Key('welcome_register_button'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              RegisterScreen(authRepository: authRepository),
                        ),
                      );
                    },
                    child: const Text('Create account'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    key: const Key('welcome_sign_in_button'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              LoginScreen(authRepository: authRepository),
                        ),
                      );
                    },
                    child: const Text('Sign in'),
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
