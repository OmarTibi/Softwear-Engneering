import 'package:flutter/material.dart';

/// Shown instead of the app when Supabase settings were not provided, so the
/// app explains what to do rather than crashing.
class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({super.key, this.details});

  final String? details;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookin',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Supabase is not configured',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Copy env.example.json to env.json, fill in SUPABASE_URL '
                      'and SUPABASE_ANON_KEY, then run:',
                    ),
                    const SizedBox(height: 12),
                    const SelectableText(
                      'flutter run --dart-define-from-file=env.json',
                      style: TextStyle(fontFamily: 'monospace'),
                    ),
                    if (details != null) ...<Widget>[
                      const SizedBox(height: 12),
                      Text('Details: $details'),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
