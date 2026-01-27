
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildSliverAppBar(context),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₸${product.price.toStringAsFixed(0)}',
                      style: GoogleFonts.lato(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.name,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: textTheme.titleLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Description'),
                    const SizedBox(height: 8),
                    _buildSectionContent(
                      context,
                      'Discover the incredible benefits of our high-quality ${product.name}. Sourced from the finest ingredients, this product is designed to support your overall wellness, boost your energy levels, and provide essential nutrients for a healthy lifestyle. Perfect for daily use.',
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Benefits'),
                    const SizedBox(height: 8),
                    _buildBenefitItem(context, Icons.health_and_safety_outlined, 'Boosts immune system'),
                    _buildBenefitItem(context, Icons.energy_savings_leaf_outlined, 'Enhances energy levels'),
                    _buildBenefitItem(context, Icons.spa_outlined, 'Promotes overall wellness'),

                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Reviews (87)'),
                    _buildRatingSummary(context),
                    const SizedBox(height: 16),
                    _buildReviewItem(context, 'Alex R.', 5, 'Absolutely fantastic! I\'ve been using this for two weeks and I feel a noticeable difference in my energy levels. Highly recommend!'),
                    const Divider(height: 32),
                     _buildReviewItem(context, 'Samantha B.', 4, 'Great product, it works as described. The only reason for 4 stars is the packaging, which could be better. But the product itself is top-notch.'),
                    const SizedBox(height: 80), // Space for bottom bar
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAppBar(context, cartProvider, colorScheme),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context, listen: true);
    final isFavorite = wishlistProvider.isFavorite(product);
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 350.0,
      pinned: true,
      floating: false,
      elevation: 4.0,
      backgroundColor: colorScheme.surface,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: colorScheme.onSurface),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red.shade400 : colorScheme.onSurface,
            size: 28,
          ),
          onPressed: () {
            if (isFavorite) {
              wishlistProvider.removeFromWishlist(product);
            } else {
              wishlistProvider.addToWishlist(product);
            }
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'product_${product.name}',
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(product.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(153),
                    Colors.transparent,
                    Colors.black.withAlpha(204)
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.titleMedium?.color,
      ),
    );
  }

  Widget _buildSectionContent(BuildContext context, String content) {
    return Text(
      content,
      style: GoogleFonts.lato(
        fontSize: 16,
        height: 1.6,
        color: Theme.of(context).textTheme.bodyMedium?.color,
      ),
    );
  }

    Widget _buildBenefitItem(BuildContext context, IconData icon, String text) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lato(fontSize: 16, color: Theme.of(context).textTheme.bodyLarge?.color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSummary(BuildContext context) {
    return Row(
      children: [
        Text(
          '4.8',
          style: GoogleFonts.lato(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
        const SizedBox(width: 8),
        ...List.generate(5, (index) => Icon(
          index < 4 ? Icons.star_rate_rounded : Icons.star_half_rounded,
          color: Colors.amber.shade700,
          size: 24,
        )),
      ],
    );
  }

  Widget _buildReviewItem(BuildContext context, String name, int rating, String comment) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
              child: Text(name[0]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: List.generate(5, (index) => Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: Colors.amber.shade700,
                      size: 16,
                    )),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(comment, style: GoogleFonts.lato(fontSize: 15, height: 1.5)),
      ],
    );
  }
  
  Widget _buildBottomAppBar(BuildContext context, CartProvider cartProvider, ColorScheme colorScheme) {
    return BottomAppBar(
      elevation: 10,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.shopping_cart_checkout_rounded, size: 24),
          label: const Text('Add to Cart'),
          onPressed: () {
            cartProvider.addToCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${product.name} added to cart!'),
                duration: const Duration(seconds: 2),
                action: SnackBarAction(label: 'UNDO', onPressed: () => cartProvider.removeFromCart(product)),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
    );
  }
}
