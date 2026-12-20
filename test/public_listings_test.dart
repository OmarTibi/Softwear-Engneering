import 'dart:async';

import 'package:bookin/public_listings.dart';
import 'package:bookin/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';

void main() {
  testWidgets('guest can browse services and return without signing in',
      (tester) async {
    final auth = FakeAuthRepository();
    final request = Completer<List<PublicListing>>();
    await tester.pumpWidget(MaterialApp(
      home: WelcomeScreen(
          authRepository: auth, loadListings: () => request.future),
    ));
    await tester.tap(find.text('Browse services'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    request.complete(const [
      PublicListing('Studio', 'Photography sessions'),
      PublicListing('City tour', ''),
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Photography sessions'), findsOneWidget);
    expect(find.text('City tour'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);
    expect(auth.currentUser, isNull);
  });

  testWidgets('guest can retry failures and refresh an empty list',
      (tester) async {
    var attempts = 0;
    await tester.pumpWidget(MaterialApp(
      home: WelcomeScreen(
        authRepository: FakeAuthRepository(),
        loadListings: () async {
          attempts++;
          if (attempts == 1) throw Exception('offline');
          if (attempts == 2) return [];
          return const [PublicListing('New service', '')];
        },
      ),
    ));
    await tester.tap(find.text('Browse services'));
    await tester.pumpAndSettle();
    expect(find.text('Could not load services.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('No services are available yet.'), findsOneWidget);
    await tester.tap(find.text('Refresh'));
    await tester.pumpAndSettle();
    expect(find.text('New service'), findsOneWidget);
  });
}
