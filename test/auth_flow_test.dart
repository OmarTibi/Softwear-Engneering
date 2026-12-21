import 'package:bookin/app.dart';
import 'package:bookin/auth/account_type.dart';
import 'package:bookin/auth/app_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';

Future<void> pumpApp(WidgetTester tester, FakeAuthRepository repository) async {
  tester.view.physicalSize = const Size(900, 1800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(BookinApp(authRepository: repository));
  await tester.pumpAndSettle();
}

Future<void> openRegister(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('welcome_register_button')));
  await tester.pumpAndSettle();
}

Future<void> openSignIn(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('welcome_sign_in_button')));
  await tester.pumpAndSettle();
}

Future<void> fillRegistration(
  WidgetTester tester, {
  required String email,
  required String password,
  String? confirm,
}) async {
  await tester.enterText(find.byKey(const Key('register_email')), email);
  await tester.enterText(find.byKey(const Key('register_password')), password);
  await tester.enterText(
    find.byKey(const Key('register_confirm_password')),
    confirm ?? password,
  );
}

void main() {
  group('US-04 password reset', () {
    testWidgets('uses the sign-in email and stays signed out', (tester) async {
      final repo = FakeAuthRepository();
      repo.addAccount('guest@example.com', 'password', AccountType.customer);
      await pumpApp(tester, repo);
      await openSignIn(tester);
      await tester.enterText(
          find.byKey(const Key('login_email')), ' guest@example.com ');
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send reset instructions'));
      await tester.pumpAndSettle();
      expect(repo.resetRequests, ['guest@example.com']);
      expect(find.textContaining('Request received.'), findsOneWidget);
      expect(repo.currentUser, isNull);
      await tester.tap(find.text('Back to sign in'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('login_submit')), findsOneWidget);
    });

    testWidgets(
        'rejects invalid input and supports retry without disclosing accounts',
        (tester) async {
      final repo = FakeAuthRepository()..failReset = true;
      await pumpApp(tester, repo);
      await openSignIn(tester);
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      final send = find.text('Send reset instructions');
      for (final email in ['', 'broken']) {
        await tester.enterText(find.byType(TextFormField), email);
        await tester.tap(send);
        await tester.pumpAndSettle();
        expect(repo.resetRequests, isEmpty);
      }
      await tester.enterText(find.byType(TextFormField), 'unknown@example.com');
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(find.text('Please try again later.'), findsOneWidget);
      expect(find.textContaining('Request received.'), findsNothing);
      repo.failReset = false;
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(find.textContaining('Request received.'), findsOneWidget);
      expect(repo.resetRequests, hasLength(2));
    });
  });

  group('Signed-out visitor', () {
    testWidgets('sees the welcome screen and no protected content',
        (WidgetTester tester) async {
      await pumpApp(tester, FakeAuthRepository());

      expect(find.byKey(const Key('welcome_screen')), findsOneWidget);
      expect(find.byKey(const Key('welcome_register_button')), findsOneWidget);
      expect(find.byKey(const Key('welcome_sign_in_button')), findsOneWidget);
      expect(find.byKey(const Key('home_screen')), findsNothing);
    });
  });

  group('US-01 registration', () {
    testWidgets('shows the registration form', (WidgetTester tester) async {
      await pumpApp(tester, FakeAuthRepository());
      await openRegister(tester);

      expect(find.byKey(const Key('register_email')), findsOneWidget);
      expect(find.byKey(const Key('register_password')), findsOneWidget);
      expect(
        find.byKey(const Key('register_confirm_password')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('register_account_type')), findsOneWidget);
    });

    testWidgets('shows validation feedback for empty fields',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository();
      await pumpApp(tester, repository);
      await openRegister(tester);

      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your email.'), findsOneWidget);
      expect(find.text('Please enter a password.'), findsOneWidget);
      expect(find.text('Please confirm your password.'), findsOneWidget);
      expect(repository.signUpEmails, isEmpty);
    });

    testWidgets('rejects a password that breaks the rule',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository();
      await pumpApp(tester, repository);
      await openRegister(tester);

      await fillRegistration(
        tester,
        email: 'new@example.com',
        password: 'abcdefgh',
      );
      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(
        find.text('Password must contain at least one number.'),
        findsOneWidget,
      );
      expect(repository.signUpEmails, isEmpty);
    });

    testWidgets('rejects mismatching passwords', (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository();
      await pumpApp(tester, repository);
      await openRegister(tester);

      await fillRegistration(
        tester,
        email: 'new@example.com',
        password: 'Bookin2026',
        confirm: 'Bookin2027',
      );
      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Passwords do not match.'), findsOneWidget);
      expect(repository.signUpEmails, isEmpty);
    });

    testWidgets('registers a Customer by default and signs the user in',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository();
      await pumpApp(tester, repository);
      await openRegister(tester);

      await fillRegistration(
        tester,
        email: 'customer@example.com',
        password: 'Bookin2026',
      );
      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(repository.signUpTypes, <AccountType>[AccountType.customer]);
      expect(find.byKey(const Key('home_screen')), findsOneWidget);
      expect(find.text('Account type: Customer'), findsOneWidget);
      expect(find.text('Account created successfully.'), findsOneWidget);
    });

    testWidgets('registers a Provider when Provider is selected',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository();
      await pumpApp(tester, repository);
      await openRegister(tester);

      await tester.tap(find.text('Provider'));
      await tester.pumpAndSettle();
      await fillRegistration(
        tester,
        email: 'provider@example.com',
        password: 'Bookin2026',
      );
      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(repository.signUpTypes, <AccountType>[AccountType.provider]);
      expect(find.text('Account type: Provider'), findsOneWidget);
    });

    testWidgets('shows an error for an email that is already registered',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository()
        ..addAccount('taken@example.com', 'Bookin2026', AccountType.customer);
      await pumpApp(tester, repository);
      await openRegister(tester);

      await fillRegistration(
        tester,
        email: 'taken@example.com',
        password: 'Bookin2026',
      );
      await tester.tap(find.byKey(const Key('register_submit')));
      await tester.pumpAndSettle();

      expect(
        find.text('This email is already registered. Please sign in instead.'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('home_screen')), findsNothing);
    });
  });

  group('US-02 sign in', () {
    testWidgets('shows the sign-in form', (WidgetTester tester) async {
      await pumpApp(tester, FakeAuthRepository());
      await openSignIn(tester);

      expect(find.byKey(const Key('login_email')), findsOneWidget);
      expect(find.byKey(const Key('login_password')), findsOneWidget);
      expect(find.byKey(const Key('login_submit')), findsOneWidget);
    });

    testWidgets('signs in a registered user and shows the account type',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository()
        ..addAccount('host@example.com', 'Bookin2026', AccountType.provider);
      await pumpApp(tester, repository);
      await openSignIn(tester);

      await tester.enterText(
        find.byKey(const Key('login_email')),
        'host@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('login_password')),
        'Bookin2026',
      );
      await tester.tap(find.byKey(const Key('login_submit')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('home_screen')), findsOneWidget);
      expect(find.text('Email: host@example.com'), findsOneWidget);
      expect(find.text('Account type: Provider'), findsOneWidget);
    });

    testWidgets('shows an error for invalid credentials and stays signed out',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository()
        ..addAccount('host@example.com', 'Bookin2026', AccountType.customer);
      await pumpApp(tester, repository);
      await openSignIn(tester);

      await tester.enterText(
        find.byKey(const Key('login_email')),
        'host@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('login_password')),
        'WrongPass1',
      );
      await tester.tap(find.byKey(const Key('login_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Incorrect email or password.'), findsOneWidget);
      expect(find.byKey(const Key('home_screen')), findsNothing);
    });

    testWidgets('shows validation feedback for empty fields',
        (WidgetTester tester) async {
      await pumpApp(tester, FakeAuthRepository());
      await openSignIn(tester);

      await tester.tap(find.byKey(const Key('login_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your email.'), findsOneWidget);
      expect(find.text('Please enter your password.'), findsOneWidget);
    });

    testWidgets('restores an existing session on start',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository(
        signedInUser: const AppUser(
          id: 'id-1',
          email: 'back@example.com',
          accountType: AccountType.customer,
        ),
      );
      await pumpApp(tester, repository);

      expect(find.byKey(const Key('home_screen')), findsOneWidget);
      expect(find.byKey(const Key('welcome_screen')), findsNothing);
    });
  });

  group('US-03 sign out', () {
    testWidgets('returns to the welcome screen and blocks protected content',
        (WidgetTester tester) async {
      final FakeAuthRepository repository = FakeAuthRepository(
        signedInUser: const AppUser(
          id: 'id-1',
          email: 'user@example.com',
          accountType: AccountType.customer,
        ),
      );
      await pumpApp(tester, repository);
      expect(find.byKey(const Key('home_screen')), findsOneWidget);

      await tester.tap(find.byKey(const Key('sign_out_button')));
      await tester.pumpAndSettle();

      expect(repository.currentUser, isNull);
      expect(find.byKey(const Key('welcome_screen')), findsOneWidget);
      expect(find.byKey(const Key('home_screen')), findsNothing);
    });
  });
}
