
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/wishlist_provider.dart';

void main() {
  group('WishlistProvider', () {
    test('adds and removes product from wishlist', () {
      final wishlistProvider = WishlistProvider();
      final product = Product(id: '1', name: 'Test Product', image: '', price: 10.0);

      wishlistProvider.addToWishlist(product);
      expect(wishlistProvider.wishlist.contains(product), true);

      wishlistProvider.removeFromWishlist(product);
      expect(wishlistProvider.wishlist.contains(product), false);
    });
  });
}
