
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:myapp/models/vitamin.dart';

void main() {
  group('DailyPlanProvider', () {
    test('adds a vitamin to the plan', () {
      final provider = DailyPlanProvider();
      final vitamin = Vitamin(id: '1', name: 'Vitamin C', dosage: '500mg', time: '10:00', icon: 'icon');
      provider.addVitamin(vitamin);
      expect(provider.vitamins.contains(vitamin), isTrue);
    });

    test('removes a vitamin from the plan', () {
      final provider = DailyPlanProvider();
      final vitamin = Vitamin(id: '1', name: 'Vitamin C', dosage: '500mg', time: '10:00', icon: 'icon');
      provider.addVitamin(vitamin);
      provider.removeVitamin(vitamin.id);
      expect(provider.vitamins.contains(vitamin), isFalse);
    });

    test('toggles the taken status of a vitamin', () {
      final provider = DailyPlanProvider();
      final vitamin = Vitamin(id: '1', name: 'Vitamin C', dosage: '500mg', time: '10:00', icon: 'icon');
      provider.addVitamin(vitamin);
      provider.toggleVitaminTaken(vitamin.id, true);
      expect(provider.vitamins.first.isTaken, isTrue);
      provider.toggleVitaminTaken(vitamin.id, false);
      expect(provider.vitamins.first.isTaken, isFalse);
    });
  });
}
