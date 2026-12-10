import 'package:flutter/material.dart';

import '../auth/app_user.dart';
import '../auth/auth_repository.dart';
import 'home_placeholder_screen.dart';
import 'welcome_screen.dart';

/// Route guard: authenticated content is built only when a user is signed in.
///
/// A signed-out user always lands on the welcome screen, so protected screens
/// cannot be opened without a session; after sign-out the app returns here.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.authRepository});

  final AuthRepository authRepository;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final Stream<AppUser?> _authChanges;

  @override
  void initState() {
    super.initState();
    _authChanges = widget.authRepository.authStateChanges;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AppUser?>(
      stream: _authChanges,
      initialData: widget.authRepository.currentUser,
      builder: (BuildContext context, AsyncSnapshot<AppUser?> snapshot) {
        final AppUser? user = snapshot.data;
        if (user != null) {
          return HomePlaceholderScreen(
            user: user,
            authRepository: widget.authRepository,
          );
        }
        return WelcomeScreen(authRepository: widget.authRepository);
      },
    );
  }
}
