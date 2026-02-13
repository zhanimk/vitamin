
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';

void main() {
  group('CartProvider', () {
    test('adds and removes product from cart', () {
      final cartProvider = CartProvider();
      final product = Product(id: '1', name: 'Test Product', image: '', price: 10.0);

      cartProvider.addToCart(product);
      expect(cartProvider.cart.containsKey(product), true);
      expect(cartProvider.cart[product], 1);

      cartProvider.removeFromCart(product);
      expect(cartProvider.cart.containsKey(product), false);
    });
  });
}
