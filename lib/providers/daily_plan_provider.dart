import 'package:flutter/material.dart';
import 'package:myapp/models/vitamin.dart';

class DailyPlanProvider with ChangeNotifier {
  final List<Vitamin> _vitamins = [
    Vitamin(id: '1', name: 'Vitamin C', dosage: '1000mg', time: 'Morning', icon: 'wb_sunny_outlined', isTaken: true),
    Vitamin(id: '2', name: 'Omega-3', dosage: '2 softgels', time: 'Morning', icon: 'waves_outlined'),
    Vitamin(id: '3', name: 'Vitamin D3', dosage: '5000 IU', time: 'Afternoon', icon: 'light_mode_outlined'),
    Vitamin(id: '4', name: 'Magnesium', dosage: '400mg', time: 'Evening', icon: 'bedtime_outlined'),
  ];

  List<Vitamin> get vitamins => _vitamins;

  List<Vitamin> get morningVitamins => _vitamins.where((v) => v.time == 'Morning').toList();
  List<Vitamin> get afternoonVitamins => _vitamins.where((v) => v.time == 'Afternoon').toList();
  List<Vitamin> get eveningVitamins => _vitamins.where((v) => v.time == 'Evening').toList();

  void addVitamin(Vitamin vitamin) {
    _vitamins.add(vitamin);
    notifyListeners();
  }

  void updateVitamin(String id, Vitamin vitamin) {
    final index = _vitamins.indexWhere((v) => v.id == id);
    if (index != -1) {
      _vitamins[index] = vitamin;
      notifyListeners();
    }
  }

  void removeVitamin(String id) {
    _vitamins.removeWhere((v) => v.id == id);
    notifyListeners();
  }

  void toggleVitaminTaken(String id, bool isTaken) {
    final index = _vitamins.indexWhere((v) => v.id == id);
    if (index != -1) {
      _vitamins[index].isTaken = isTaken;
      notifyListeners();
    }
  }

  double get dailyProgress {
    if (_vitamins.isEmpty) return 0.0;
    final takenCount = _vitamins.where((v) => v.isTaken).length;
    return takenCount / _vitamins.length;
  }
}
