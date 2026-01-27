import 'package:flutter/material.dart';
import 'package:myapp/models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<Product, int> _cart = {};
  String? _discount;

  Map<Product, int> get cart => _cart;
  String? get discount => _discount;

  List<Product> get cartItems => _cart.keys.toList();

  void addToCart(Product product) {
    if (_cart.containsKey(product)) {
      _cart[product] = _cart[product]! + 1;    
    } else {
      _cart[product] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    if (_cart.containsKey(product)) {
      if (_cart[product]! > 1) {
        _cart[product] = _cart[product]! - 1;
      } else {
        _cart.remove(product);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    _discount = null;
    notifyListeners();
  }

  void setDiscount(String? discount) {
    _discount = discount;
    notifyListeners();
  }

  double get totalPrice => _cart.entries.fold(0, (sum, item) => sum + item.key.price * item.value);
}
