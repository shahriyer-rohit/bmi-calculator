import 'package:bmi_calculator/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('calculates BMI from height and weight', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.widgetWithText(TextField, 'Height'), '170');
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '70');

    await tester.tap(find.text('Calculate BMI'));
    await tester.pump();

    expect(find.text('Your BMI is 24.2'), findsOneWidget);
    expect(find.text('Normal weight'), findsOneWidget);
  });
}
