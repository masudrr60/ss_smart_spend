import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_spend/main.dart';

void main() {
  testWidgets('Smart Spend app test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('Smart Spend'), findsOneWidget);
    expect(find.text('Total Spend'), findsOneWidget);
    expect(find.text('Monthly Budget'), findsOneWidget);
    expect(find.text('Left to Spend'), findsOneWidget);
  });
}
