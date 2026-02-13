
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:myapp/add_edit_vitamin_screen.dart';

void main() {
  testWidgets('adds a vitamin through the UI and pops', (WidgetTester tester) async {
    final dailyPlanProvider = DailyPlanProvider();

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => context.push('/add'),
                child: const Text('Go to Add'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/add',
          builder: (context, state) => const AddEditVitaminScreen(),
        ),
      ],
    );

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: dailyPlanProvider,
        child: MaterialApp.router(
          routerConfig: router,
        ),
      ),
    );

    // Start on the home screen
    expect(find.text('Go to Add'), findsOneWidget);

    // Navigate to the add vitamin screen
    await tester.tap(find.text('Go to Add'));
    await tester.pumpAndSettle();

    // Verify we are on the add screen
    expect(find.byType(AddEditVitaminScreen), findsOneWidget);

    // Fill the form
    await tester.enterText(find.byType(TextField).at(0), 'Vitamin D');
    await tester.enterText(find.byType(TextField).at(1), '2000 IU');
    
    // Tap the add button
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // Verify the vitamin was added
    expect(dailyPlanProvider.vitamins.length, 5);
    expect(dailyPlanProvider.vitamins.last.name, 'Vitamin D');
    expect(dailyPlanProvider.vitamins.last.dosage, '2000 IU');

    // Verify that we have popped back to the home screen
    expect(find.text('Go to Add'), findsOneWidget);
  });
}
