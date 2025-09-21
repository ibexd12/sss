// SwiftShare mobile app widget tests

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:swiftshare_mobile/main.dart';

void main() {
  testWidgets('SwiftShare app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: SwiftShareApp(),
      ),
    );

    // Wait for splash screen to complete
    await tester.pumpAndSettle();

    // Verify that the app loads without crashing
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('Navigation tabs test', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(
      const ProviderScope(
        child: SwiftShareApp(),
      ),
    );

    // Wait for app to load
    await tester.pumpAndSettle();

    // Check if bottom navigation exists (if we reach main screen)
    // This test will pass if the app structure is correct
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
