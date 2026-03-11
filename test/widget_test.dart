// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('FraganceApp UI Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FraganceApp());

    // Verify that the AppBar title is correct.
    expect(find.text('FRAGANCE UK'), findsOneWidget);

    // Verify that the main title of the screen is present.
    expect(find.text('CARRITO DE COMPRAS'), findsOneWidget);

    // Verify that the shopping cart icon is present.
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);

    // Verify that the list of products is displayed by looking for the first product.
    expect(find.text('Armani Code'), findsOneWidget);
    
    // Verify that the list of products is displayed by looking for the second product.
    expect(find.text('Stronger With You'), findsOneWidget);

    // Verify that the list of products is displayed by looking for the third product.
    expect(find.text('YSL Myself'), findsOneWidget);
  });
}
