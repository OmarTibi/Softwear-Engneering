import 'package:bookin/auth/account_type.dart';
import 'package:bookin/auth/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.email', () {
    test('rejects empty input', () {
      expect(Validators.email(''), 'Please enter your email.');
      expect(Validators.email('   '), 'Please enter your email.');
      expect(Validators.email(null), 'Please enter your email.');
    });

    test('rejects malformed addresses', () {
      expect(Validators.email('user'), 'Please enter a valid email address.');
      expect(Validators.email('user@'), 'Please enter a valid email address.');
      expect(
        Validators.email('user@example'),
        'Please enter a valid email address.',
      );
      expect(
        Validators.email('us er@example.com'),
        'Please enter a valid email address.',
      );
    });

    test('accepts a valid address, ignoring surrounding spaces', () {
      expect(Validators.email('user@example.com'), isNull);
      expect(Validators.email('  user@example.com  '), isNull);
    });
  });

  group('Validators.newPassword', () {
    test('rejects empty input', () {
      expect(Validators.newPassword(''), 'Please enter a password.');
      expect(Validators.newPassword(null), 'Please enter a password.');
    });

    test('rejects fewer than 8 characters', () {
      expect(
        Validators.newPassword('Abc1234'),
        'Password must be at least 8 characters.',
      );
    });

    test('accepts exactly 8 characters when all rules are met', () {
      expect(Validators.newPassword('Abcdef12'), isNull);
    });

    test('rejects a password without a number', () {
      expect(
        Validators.newPassword('Abcdefgh'),
        'Password must contain at least one number.',
      );
    });

    test('rejects a password without an uppercase letter', () {
      expect(
        Validators.newPassword('abcdefg1'),
        'Password must contain at least one uppercase letter.',
      );
    });

    test('accepts a strong password', () {
      expect(Validators.newPassword('Bookin2026'), isNull);
    });
  });

  group('Validators.existingPassword', () {
    test('only requires a value', () {
      expect(Validators.existingPassword(''), 'Please enter your password.');
      expect(Validators.existingPassword(null), 'Please enter your password.');
      expect(Validators.existingPassword('x'), isNull);
    });
  });

  group('Validators.confirmPassword', () {
    test('requires a value', () {
      expect(
        Validators.confirmPassword('', 'Bookin2026'),
        'Please confirm your password.',
      );
    });

    test('rejects a different value', () {
      expect(
        Validators.confirmPassword('Bookin2027', 'Bookin2026'),
        'Passwords do not match.',
      );
    });

    test('accepts a matching value', () {
      expect(Validators.confirmPassword('Bookin2026', 'Bookin2026'), isNull);
    });
  });

  group('AccountType', () {
    test('maps stored values to account types', () {
      expect(AccountType.fromValue('customer'), AccountType.customer);
      expect(AccountType.fromValue('provider'), AccountType.provider);
    });

    test('returns null for unknown values', () {
      expect(AccountType.fromValue('admin'), isNull);
      expect(AccountType.fromValue(null), isNull);
    });

    test('keeps Customer and Provider distinguishable', () {
      expect(AccountType.customer.value, isNot(AccountType.provider.value));
    });
  });
}
