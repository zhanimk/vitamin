
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/welcome_screen.dart';

void main() {
  testWidgets('welcomes user and shows login button', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: WelcomeScreen()));
    await tester.pump(const Duration(seconds: 3)); // Wait for animations to finish

    expect(find.text('Vitamin+'), findsOneWidget);
    expect(find.text('Your daily dose of health, delivered.'), findsOneWidget);
    expect(find.text('I Already Have an Account'), findsOneWidget);
  });
}
