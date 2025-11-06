import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flame/screens/login_page.dart';
import 'package:flame/screens/user_home.dart';

void main() {
  group('LoginPage Widget Tests', () {
    testWidgets('validates empty email field', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      // Find and tap the login button
      final loginButton = find.text('Login');
      await tester.tap(loginButton);
      await tester.pump();

      // Verify error message
      expect(find.text('Please enter your email'), findsOneWidget);
    });

    testWidgets('validates invalid email format', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      // Enter invalid email
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter your email'),
        'invalid-email',
      );

      // Find and tap the login button
      final loginButton = find.text('Login');
      await tester.tap(loginButton);
      await tester.pump();

      // Verify error message
      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('validates empty password field', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      // Enter valid email
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter your email'),
        'test@example.com',
      );

      // Find and tap the login button
      final loginButton = find.text('Login');
      await tester.tap(loginButton);
      await tester.pump();

      // Verify error message
      expect(find.text('Please enter your password'), findsOneWidget);
    });
  });

  group('UserHome Widget Tests', () {
    testWidgets('displays all feature buttons', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: UserHome()));

      // Verify all feature buttons are present
      expect(find.text('Buy Parali'), findsOneWidget);
      expect(find.text('Sell Parali'), findsOneWidget);
      expect(find.text('Machine Rentals'), findsOneWidget);
      expect(find.text('Report Burning'), findsOneWidget);
    });

    testWidgets('shows profile icon', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: UserHome()));

      // Verify profile icon is present
      expect(find.byIcon(Icons.person), findsOneWidget);
    });
  });
}
