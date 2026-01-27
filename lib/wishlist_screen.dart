import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/wishlist_provider.dart';
import 'package:myapp/widgets/product_card.dart';
import 'package:provider/provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final wishlistItems = wishlistProvider.wishlist;

    return Scaffold(
      backgroundColor: Colors.transparent, // Set background to transparent
      body: SafeArea(
        child: wishlistItems.isEmpty
            ? _buildEmptyWishlist(context)
            : _buildWishlist(context, wishlistItems),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Wishlist',
          style: GoogleFonts.playfairDisplay(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.headlineLarge?.color,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, size: 28),
          onPressed: () => context.go('/cart'),
        ),
      ],
    );
  }

  Widget _buildEmptyWishlist(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildHeader(context),
        ),
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                const SizedBox(height: 20),
                Text(
                  'Your wishlist is empty',
                  style: GoogleFonts.lato(fontSize: 22, color: Colors.grey[700]),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => context.go('/catalog'),
                  child: const Text('Browse Products'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWishlist(BuildContext context, List<Product> wishlistItems) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildHeader(context),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.65, // Adjusted aspect ratio
            ),
            itemCount: wishlistItems.length,
            itemBuilder: (context, index) {
              final product = wishlistItems[index];
              return GestureDetector(
                onTap: () => context.go('/catalog/product-detail', extra: product),
                child: ProductCard(product: product),
              );
            },
          ),
        ),
      ],
    );
  }
}
