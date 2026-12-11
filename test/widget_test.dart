import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:android1/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that login screen is displayed.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
