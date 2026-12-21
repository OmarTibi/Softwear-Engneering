import 'package:flutter/material.dart';

import '../auth/validators.dart';
import '../widgets/auth_layout.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen(
      {super.key, required this.onSave, required this.onExit});
  final Future<void> Function(String) onSave;
  final Future<void> Function() onExit;
  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final form = GlobalKey<FormState>();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool busy = false, saved = false;
  String? error;

  @override
  void dispose() {
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  Future<void> submit({bool exit = false}) async {
    if (busy || (!exit && !form.currentState!.validate())) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      if (exit) {
        await widget.onExit();
        return;
      }
      await widget.onSave(password.text);
      if (!mounted) return;
      password.clear();
      confirm.clear();
      setState(() => saved = true);
    } catch (_) {
      if (mounted)
        setState(() => error = exit
            ? 'Could not sign out. Try again.'
            : 'Could not update password. Choose a different password or request a new link.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthLayout(
      title: 'Set a new password',
      child: Form(
          key: form,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (saved)
              const Text(
                  'Password updated. Sign out and sign in with your new password.')
            else ...[
              const Text(
                  'Use at least 8 characters, an uppercase letter and a number.'),
              const SizedBox(height: 16),
              TextFormField(
                  controller: password,
                  enabled: !busy,
                  obscureText: true,
                  validator: Validators.newPassword,
                  decoration: const InputDecoration(labelText: 'New password'),
                  textInputAction: TextInputAction.next),
              TextFormField(
                  controller: confirm,
                  enabled: !busy,
                  obscureText: true,
                  validator: (value) =>
                      Validators.confirmPassword(value, password.text),
                  decoration:
                      const InputDecoration(labelText: 'Confirm new password'),
                  onFieldSubmitted: (_) => submit()),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: busy ? null : () => submit(),
                  child: const Text('Update password')),
            ],
            if (error != null)
              Text(error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error)),
            TextButton(
                onPressed: busy ? null : () => submit(exit: true),
                child: Text(saved ? 'Sign out' : 'Cancel and sign out')),
          ])));
}
