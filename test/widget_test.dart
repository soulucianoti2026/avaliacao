// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:avaliacao/main.dart';

void main() {
  testWidgets('altera quantidade e subtotal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Subtotal: R\$ 129,90'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('Subtotal: R\$ 259,80'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Subtotal: R\$ 129,90'), findsOneWidget);
  });
}
