import 'package:bookin/screens/new_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('recovery validates passwords, retries and signs out',
      (tester) async {
    int saves = 0;
    bool exited = false;
    await tester.pumpWidget(MaterialApp(
        home: NewPasswordScreen(onSave: (value) async {
      saves++;
      if (saves == 1) throw StateError('failed');
    }, onExit: () async {
      exited = true;
    })));
    final fields = find.byType(TextFormField);
    Future<void> save() async {
      await tester.tap(find.text('Update password'));
      await tester.pumpAndSettle();
    }

    await tester.enterText(fields.first, 'short');
    await save();
    expect(find.textContaining('at least 8 characters.'), findsOneWidget);
    await tester.enterText(fields.first, 'TestOnly42');
    await tester.enterText(fields.last, 'TestOnly43');
    await save();
    expect(find.text('Passwords do not match.'), findsOneWidget);
    expect(saves, 0);
    await tester.enterText(fields.last, 'TestOnly42');
    await save();
    expect(find.textContaining('Could not update'), findsOneWidget);
    await save();
    expect(saves, 2);
    expect(fields, findsNothing);
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(exited, isTrue);
  });
}
