import 'package:flutter/material.dart';

import '../auth/account_type.dart';
import '../auth/auth_failure.dart';
import '../auth/auth_repository.dart';
import '../auth/validators.dart';
import '../widgets/auth_layout.dart';
import 'login_screen.dart';

/// US-01: create a Bookin account as a Customer or a Provider.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.authRepository});

  final AuthRepository authRepository;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  AccountType _accountType = AccountType.customer;
  bool _hidePassword = true;
  bool _submitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting) {
      return;
    }
    final FormState? form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }
    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final SignUpResult result = await widget.authRepository.signUp(
        email: _emailController.text,
        password: _passwordController.text,
        accountType: _accountType,
        displayName: _nameController.text,
      );
      if (!mounted) {
        return;
      }
      if (result.needsEmailConfirmation) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Account created. Check your email to confirm it, then sign in.',
            ),
          ),
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                LoginScreen(authRepository: widget.authRepository),
          ),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully.')),
      );
      // The auth gate now shows the signed-in screen; remove the form routes.
      Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
    } on AuthFailure catch (failure) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = failure.message;
      });
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AuthLayout(
      title: 'Create account',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text('I am a', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<AccountType>(
              key: const Key('register_account_type'),
              showSelectedIcon: false,
              segments: const <ButtonSegment<AccountType>>[
                ButtonSegment<AccountType>(
                  value: AccountType.customer,
                  label: Text('Customer'),
                ),
                ButtonSegment<AccountType>(
                  value: AccountType.provider,
                  label: Text('Provider'),
                ),
              ],
              selected: <AccountType>{_accountType},
              onSelectionChanged: (Set<AccountType> selection) {
                setState(() {
                  _accountType = selection.first;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('register_name'),
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Display name (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('register_email'),
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: Validators.email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('register_password'),
              controller: _passwordController,
              obscureText: _hidePassword,
              textInputAction: TextInputAction.next,
              validator: Validators.newPassword,
              decoration: InputDecoration(
                labelText: 'Password',
                helperText:
                    'At least 8 characters, a number and an uppercase letter.',
                helperMaxLines: 2,
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  tooltip: _hidePassword ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _hidePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _hidePassword = !_hidePassword;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('register_confirm_password'),
              controller: _confirmController,
              obscureText: _hidePassword,
              textInputAction: TextInputAction.done,
              validator: (String? value) =>
                  Validators.confirmPassword(value, _passwordController.text),
              onFieldSubmitted: (String _) => _submit(),
              decoration: const InputDecoration(
                labelText: 'Confirm password',
                border: OutlineInputBorder(),
              ),
            ),
            if (_errorMessage != null) ...<Widget>[
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                key: const Key('register_error'),
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              key: const Key('register_submit'),
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create account'),
            ),
            const SizedBox(height: 8),
            TextButton(
              key: const Key('register_go_to_sign_in'),
              onPressed: _submitting
                  ? null
                  : () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) => LoginScreen(
                            authRepository: widget.authRepository,
                          ),
                        ),
                      );
                    },
              child: const Text('Already have an account? Sign in'),
            ),
          ],
        ),
      ),
    );
  }
}
