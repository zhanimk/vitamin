import 'package:flutter/material.dart';
import 'package:myapp/models/order.dart';
import 'package:myapp/models/product.dart';

class OrderHistoryProvider with ChangeNotifier {
  final List<Order> _orderHistory = [];

  List<Order> get orderHistory => _orderHistory;

  void addOrder({
    required List<Product> products,
    required double total,
    String? discount,
    String? prizeWon,
  }) {
    final newOrder = Order(
      products: List.from(products),
      total: total,
      orderDate: DateTime.now(),
      discount: discount,
      prizeWon: prizeWon,
    );
    _orderHistory.insert(0, newOrder);
    _startStatusUpdates(newOrder);
    notifyListeners();
  }

  void _startStatusUpdates(Order order) {
    Future.delayed(const Duration(seconds: 10), () {
      if (_orderHistory.contains(order)) {
        order.status = OrderStatus.shipped;
        notifyListeners();
      }
    });

    Future.delayed(const Duration(seconds: 20), () {
      if (_orderHistory.contains(order)) {
        order.status = OrderStatus.delivered;
        notifyListeners();
      }
    });
  }
}
