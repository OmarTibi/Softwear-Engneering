import 'package:flutter/material.dart';

import '../auth/auth_failure.dart';
import '../auth/auth_repository.dart';
import '../auth/validators.dart';
import '../widgets/auth_layout.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen(
      {super.key, required this.repository, required this.email});
  final AuthRepository repository;
  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _form = GlobalKey<FormState>();
  late String _email = widget.email;
  bool _busy = false;
  bool _accepted = false;
  String? _error;

  Future<void> _submit() async {
    if (_busy || _accepted || !_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.repository.requestPasswordReset(_email.trim());
      if (mounted) setState(() => _accepted = true);
    } on AuthFailure catch (failure) {
      if (mounted) setState(() => _error = failure.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthLayout(
        title: 'Reset password',
        child: Form(
          key: _form,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (_accepted)
              Semantics(
                  liveRegion: true,
                  child: const Text(
                      'Request received. If this email is registered, open only the newest message in this browser. Expand the email thread and use the link once.'))
            else ...[
              const Text('Enter the email you used to create your account.'),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: widget.email,
                enabled: !_busy,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                    labelText: 'Email', border: OutlineInputBorder()),
                validator: Validators.email,
                onChanged: (value) => _email = value,
                onFieldSubmitted: (_) => _submit(),
              ),
              if (_error != null)
                Text(_error!,
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error)),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: _busy ? null : _submit,
                  child:
                      Text(_busy ? 'Requesting…' : 'Send reset instructions')),
            ],
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back to sign in')),
          ]),
        ),
      );
}
