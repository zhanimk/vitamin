import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/models/order.dart';
import 'package:myapp/models/product.dart';

class OrderHistoryProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<Order> _orders = [];

  List<Order> get orderHistory => _orders;

  Future<void> fetchOrders() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final snapshot = await _firestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .orderBy('orderDate', descending: true)
        .get();

    _orders = snapshot.docs.map((doc) => Order.fromMap(doc.data(), doc.id)).toList();
    notifyListeners();
  }

  Future<void> addOrder({
    required List<Product> products,
    required double total,
    String? discount,
    String? prizeWon,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final newOrder = Order(
      id: '', // Firestore will generate the ID
      userId: user.uid,
      products: List.from(products),
      total: total,
      orderDate: DateTime.now(),
      discount: discount,
      prizeWon: prizeWon,
    );

    final docRef = await _firestore.collection('orders').add(newOrder.toMap());
    
    // Update the local list and notify listeners
    _orders.insert(0, Order.fromMap(newOrder.toMap(), docRef.id));
    _startStatusUpdates(_orders.first);
    notifyListeners();
  }

  void _startStatusUpdates(Order order) {
    Future.delayed(const Duration(seconds: 10), () {
      if (_orders.any((o) => o.id == order.id)) {
        order.status = OrderStatus.shipped;
        _updateOrderStatusInFirestore(order.id, OrderStatus.shipped);
        notifyListeners();
      }
    });

    Future.delayed(const Duration(seconds: 20), () {
      if (_orders.any((o) => o.id == order.id)) {
        order.status = OrderStatus.delivered;
        _updateOrderStatusInFirestore(order.id, OrderStatus.delivered);
        notifyListeners();
      }
    });
  }

  Future<void> _updateOrderStatusInFirestore(String orderId, OrderStatus status) async {
    await _firestore.collection('orders').doc(orderId).update({
      'status': status.toString().split('.').last,
    });
  }
}
