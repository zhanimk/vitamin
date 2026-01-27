import 'package:flutter/material.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final isFavorite = wishlistProvider.isFavorite(product);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                product.image,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
 color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
 child: Center(
 child: Icon(
 Icons.landscape_rounded,
 size: 40,
 color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
 ),
 ),
);
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '₸${product.price.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Theme.of(context).colorScheme.onSurfaceVariant,
                    size: 24,
                  ),
                  onPressed: () {
                    if (isFavorite) {
                      wishlistProvider.removeFromWishlist(product);
                    } else {
                      wishlistProvider.addToWishlist(product);
                    }
                  },
                ),
                IconButton(
                  icon: Icon(Icons.add_shopping_cart, color: Theme.of(context).colorScheme.secondary, size: 24),
                  onPressed: () => cartProvider.addToCart(product),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
