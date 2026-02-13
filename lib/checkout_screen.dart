import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/providers/order_history_provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/product.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  int _shippingMethod = 1;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final orderHistoryProvider = Provider.of<OrderHistoryProvider>(context, listen: false);
    
    final subtotal = cartProvider.totalPrice;
    final discountAmount = _getDiscountAmount(cartProvider, subtotal);
    final totalAfterDiscount = subtotal - discountAmount;
    final shippingCost = _shippingMethod == 1 ? 500 : 1500;
    final finalTotal = totalAfterDiscount + shippingCost;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text('Checkout', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, fontSize: 28)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 24),
          onPressed: () => context.go('/cart'),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildSectionCard(
              title: 'Shipping Address',
              icon: Icons.local_shipping,
              children: [
                _buildTextFormField('Full Name', Icons.person_outline),
                _buildTextFormField('Address', Icons.home_outlined),
                _buildTextFormField('City', Icons.location_city_outlined),
                _buildTextFormField('Postal Code', Icons.markunread_mailbox_outlined),
              ],
            ),
            _buildSectionCard(
              title: 'Shipping Method',
              icon: Icons.delivery_dining,
              children: [_buildShippingMethodSelector()],
            ),
            _buildSectionCard(
              title: 'Payment Information',
              icon: Icons.payment,
              children: [
                _buildTextFormField('Card Number', Icons.credit_card, keyboardType: TextInputType.number),
                _buildTextFormField('Expiry Date (MM/YY)', Icons.calendar_today, keyboardType: TextInputType.datetime),
                _buildTextFormField('CVV', Icons.lock_outline, keyboardType: TextInputType.number),
              ],
            ),
            _buildOrderSummary(cartProvider, subtotal, discountAmount, shippingCost, finalTotal),
            const SizedBox(height: 24),
            _buildPlaceOrderButton(context, cartProvider, orderHistoryProvider, subtotal, finalTotal),
          ],
        ),
      ),
    );
  }

  double _getDiscountAmount(CartProvider cartProvider, double subtotal) {
    if (cartProvider.discount == null) return 0.0;
    if (cartProvider.discount!.contains('%')) {
      final percentage = double.tryParse(cartProvider.discount!.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
      return subtotal * (percentage / 100);
    } else if (cartProvider.discount!.contains('₸')) {
      return double.tryParse(cartProvider.discount!.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
    }
    return 0.0;
  }

  Widget _buildSectionCard({required String title, required IconData icon, required List<Widget> children}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 12),
                Text(title, style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField(String label, IconData icon, {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Theme.of(context).colorScheme.primary.withOpacity(0.7)),
          labelText: label,
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Theme.of(context).colorScheme.outline.withOpacity(0.5))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Theme.of(context).colorScheme.outline.withOpacity(0.5))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2)),
        ),
        validator: (value) => value == null || value.isEmpty ? 'Please enter $label' : null,
      ),
    );
  }

  Widget _buildShippingMethodSelector() {
    return Column(
      children: [
        RadioListTile<int>(
          title: const Text('Standard Shipping (5-7 days)'),
          value: 1,
          groupValue: _shippingMethod,
          onChanged: (value) => setState(() => _shippingMethod = value!),
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        RadioListTile<int>(
          title: const Text('Express Shipping (1-2 days)'),
          value: 2,
          groupValue: _shippingMethod,
          onChanged: (value) => setState(() => _shippingMethod = value!),
          activeColor: Theme.of(context).colorScheme.primary,
        ),
      ],
    );
  }

  Widget _buildOrderSummary(CartProvider cartProvider, double subtotal, double discountAmount, int shippingCost, double finalTotal) {
    return Card(
       elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order Summary', style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildSummaryRow('Subtotal:', subtotal),
            if (cartProvider.discount != null) _buildSummaryRow('Discount:', -discountAmount, isDiscount: true),
            _buildSummaryRow('Shipping:', shippingCost.toDouble()),
            const Divider(thickness: 1, height: 24),
            _buildSummaryRow('Total:', finalTotal, isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false, bool isDiscount = false}) {
    final textStyle = GoogleFonts.lato(
      fontSize: isTotal ? 22 : 18,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );
    final amountStyle = GoogleFonts.lato(
      fontSize: isTotal ? 22 : 18,
      fontWeight: FontWeight.bold,
      color: isDiscount ? Colors.green.shade600 : (isTotal ? Theme.of(context).colorScheme.primary : null),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textStyle),
          Text(isDiscount ? '-₸${amount.abs().toStringAsFixed(0)}' : '₸${amount.toStringAsFixed(0)}', style: amountStyle),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton(BuildContext context, CartProvider cartProvider, OrderHistoryProvider orderHistoryProvider, double subtotal, double finalTotal) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            if (subtotal > 10000) {
              final orderData = {
                'products': List<Product>.from(cartProvider.cartItems),
                'total': finalTotal,
                'discount': cartProvider.discount,
              };
              cartProvider.clearCart();
              context.go('/spin-wheel', extra: orderData);
            } else {
              orderHistoryProvider.addOrder(
                products: cartProvider.cartItems,
                total: finalTotal,
                discount: cartProvider.discount,
              );
              cartProvider.clearCart();
              context.go('/order-success', extra: finalTotal);
            }
          }
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 8,
          shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.4),
        ),
        child: const Text('Place Order', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
