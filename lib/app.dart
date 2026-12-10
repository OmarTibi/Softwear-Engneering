import 'package:flutter/material.dart';

import 'auth/auth_repository.dart';
import 'screens/auth_gate.dart';

/// Brand colour carried over from the earlier Bookin prototype.
const Color kBrandColor = Color(0xFF6A61F9);

ThemeData buildBookinTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: kBrandColor),
  );
}

/// Root widget. Material 3 application shell for Bookin.
class BookinApp extends StatelessWidget {
  const BookinApp({super.key, required this.authRepository});

  final AuthRepository authRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookin',
      debugShowCheckedModeBanner: false,
      theme: buildBookinTheme(),
      home: AuthGate(authRepository: authRepository),
    );
  }
}
