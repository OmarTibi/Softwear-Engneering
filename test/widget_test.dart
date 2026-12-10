// Smoke tests for the app shell. Detailed flows live in auth_flow_test.dart.
import 'package:bookin/app.dart';
import 'package:bookin/screens/config_error_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';

void main() {
  testWidgets('app starts on the welcome screen when signed out',
      (WidgetTester tester) async {
    await tester.pumpWidget(BookinApp(authRepository: FakeAuthRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Bookin'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('config screen explains how to provide Supabase settings',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ConfigErrorApp());

    expect(find.text('Supabase is not configured'), findsOneWidget);
    expect(
      find.text('flutter run --dart-define-from-file=env.json'),
      findsOneWidget,
    );
  });
}
