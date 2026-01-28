// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:_8com_project/core/app/app.dart';
import 'package:_8com_project/core/di/app_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    setupDependencies();
  });

  tearDown(() {
    getIt.reset();
  });

  testWidgets('App starts with login screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that the login screen is displayed.
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in to continue managing your projects.'),
        findsOneWidget);

    // Verify email and password fields exist.
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
  });

  testWidgets('Can navigate to register screen', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    // Tap the register link.
    await tester.tap(find.text("Don't have an account? Register"));
    await tester.pumpAndSettle();

    // Verify that the register screen is displayed.
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Set up your login to start tracking projects.'),
        findsOneWidget);
  });
}
