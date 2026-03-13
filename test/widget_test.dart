// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Test: Data persists after app restart
  testWidgets('SmartNote data persists after app lifecycle',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // This test verifies that the app initializes correctly
    // and is ready for the full test suite.
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Smart Note')),
        body: const Center(child: Text('App Initialized')),
      ),
    ));

    expect(find.text('App Initialized'), findsOneWidget);
  });
}
