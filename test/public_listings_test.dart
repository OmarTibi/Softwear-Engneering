import 'dart:async';

import 'package:bookin/public_listings.dart';
import 'package:bookin/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';

void main() {
  testWidgets('categories filter the list and survive a details visit',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: WelcomeScreen(
      authRepository: FakeAuthRepository(),
      loadListings: () async => [
        PublicListing.fromRow(
            {'title': 'Old City', 'description': 'Walk', 'category': 'Tours'}),
        const PublicListing('Museum', '', category: 'Tours'),
        const PublicListing('Studio', '', category: 'Photography'),
        const PublicListing('Other', ''),
      ],
    )));
    await tester.tap(find.text('Browse services'));
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNWidgets(3));
    await tester.tap(find.text('Tours'));
    await tester.pumpAndSettle();
    expect(find.text('Museum'), findsOneWidget);
    expect(find.text('Studio'), findsNothing);
    expect(find.text('Other'), findsNothing);
    await tester.tap(find.text('Old City'));
    await tester.pumpAndSettle();
    expect(find.text('Service details'), findsOneWidget);
    expect(find.text('Walk'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Studio'), findsNothing);
    await tester.tap(find.text('Photography'));
    await tester.pumpAndSettle();
    expect(find.text('Studio'), findsOneWidget);
    expect(find.text('Museum'), findsNothing);
    await tester.tap(find.text('All services'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.text('Other'), findsOneWidget);
  });

  testWidgets('details match the selected service and omit missing fields',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: WelcomeScreen(
      authRepository: FakeAuthRepository(),
      loadListings: () async => [
        PublicListing.fromRow({'title': 'Tour', 'description': ''}),
        PublicListing.fromRow({
          'title': 'Studio',
          'description': 'Full session',
          'price': 25,
          'currency': 'USD',
          'rating': 4.5
        }),
      ],
    )));
    await tester.tap(find.text('Browse services'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Studio'));
    await tester.pumpAndSettle();
    expect(find.text('Service details'), findsOneWidget);
    expect(find.text('Full session'), findsOneWidget);
    expect(find.text('USD 25.00'), findsOneWidget);
    expect(find.text('4.5 / 5'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tour'));
    await tester.pumpAndSettle();
    expect(find.text('Service details'), findsOneWidget);
    expect(find.text('Tour'), findsOneWidget);
    expect(find.text('USD 25.00'), findsNothing);
    expect(find.byIcon(Icons.star_rounded), findsNothing);
    expect(find.byType(Image), findsNothing);
    expect(find.text('About this service'), findsNothing);
  });

  testWidgets('gallery skips invalid URLs and navigates even on image failure',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: WelcomeScreen(
      authRepository: FakeAuthRepository(),
      loadListings: () async => [
        PublicListing.fromRow({
          'title': 'Studio',
          'description': '',
          'photo_urls': [
            'invalid',
            'https://example.org/a',
            'https://example.org/b'
          ]
        })
      ],
    )));
    await tester.tap(find.text('Browse services'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Studio'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text('Photo unavailable'), findsOneWidget);
    await tester.tap(find.byTooltip('Next photo'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
    await tester.tap(find.byTooltip('Previous photo'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);
  });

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
    expect(find.byType(ChoiceChip), findsNothing);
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
