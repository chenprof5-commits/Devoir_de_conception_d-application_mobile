import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:formation/main.dart';

void main() {
  testWidgets('Calculator addition test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalculatorApp());

    // Verify initial state
    // The display is inside a SingleChildScrollView
    final displayFinder = find.descendant(
      of: find.byType(SingleChildScrollView),
      matching: find.byType(Text),
    );
    
    expect(displayFinder, findsOneWidget);
    expect((tester.widget(displayFinder) as Text).data, '0');

    // Helper to tap buttons safely
    Future<void> tapButton(String label) async {
      await tester.tap(find.widgetWithText(ElevatedButton, label));
      await tester.pump();
    }

    // Tap '1'
    await tapButton('1');
    expect((tester.widget(displayFinder) as Text).data, '1');

    // Tap '+'
    await tapButton('+');

    // Tap '2'
    await tapButton('2');
    expect((tester.widget(displayFinder) as Text).data, '2');

    // Tap '='
    await tapButton('=');

    // Verify result is '3'
    expect((tester.widget(displayFinder) as Text).data, '3');
  });
}
