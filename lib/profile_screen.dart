import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/models/order.dart';
import 'package:myapp/providers/order_history_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch order history safely after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<OrderHistoryProvider>(context, listen: false).fetchOrders();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final orderHistoryProvider = Provider.of<OrderHistoryProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileHeader(user, theme),
            const SizedBox(height: 30),
            _buildProfileMenuList(context),
            const SizedBox(height: 20),
            const Divider(indent: 8, endIndent: 8, thickness: 1),
             Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                'Recent Orders',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)
              ),
            ),
            _buildOrderHistory(orderHistoryProvider, context),
            const SizedBox(height: 30),
            _buildLogoutButton(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(User? user, ThemeData theme) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            user?.displayName?.substring(0, 1).toUpperCase() ?? 'U',
            style: theme.textTheme.headlineLarge?.copyWith(color: theme.colorScheme.onPrimaryContainer, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          user?.displayName ?? 'Healthy User',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          user?.email ?? '',
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7)),
        ),
      ],
    );
  }

  Widget _buildProfileMenuList(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {'icon': Icons.person_outline, 'title': 'Edit Profile', 'onTap': () => context.go('/profile/edit')},
      {'icon': Icons.location_on_outlined, 'title': 'My Addresses', 'onTap': () => context.go('/profile/addresses')},
      {'icon': Icons.settings_outlined, 'title': 'Settings', 'onTap': () => context.go('/profile/settings')},
      {'icon': Icons.help_outline, 'title': 'Help & Support', 'onTap': () => context.go('/profile/help')},
    ];

    return Column(
      children: menuItems.map((item) => _buildMenuItem(context, item)).toList(),
    );
  }
  
  Widget _buildMenuItem(BuildContext context, Map<String, dynamic> item) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: item['onTap'],
        leading: Icon(item['icon'], color: theme.colorScheme.primary, size: 26),
        title: Text(item['title'], style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
      ),
    );
  }

  Widget _buildOrderHistory(OrderHistoryProvider orderHistoryProvider, BuildContext context) {
    final theme = Theme.of(context);
    if (orderHistoryProvider.orderHistory.isEmpty) {
      return Padding(
         padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
        child: Center(
            child: Column(
          children: [
             Icon(Icons.receipt_long, size: 60, color: Colors.grey.shade400),
             const SizedBox(height: 16),
            Text('No order history yet', style: theme.textTheme.titleLarge?.copyWith(color: Colors.grey.shade600)),
             const SizedBox(height: 8),
            Text('Your past orders will appear here.', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade500)),
          ],
        )),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orderHistoryProvider.orderHistory.length,
      itemBuilder: (context, index) {
        final order = orderHistoryProvider.orderHistory[index];
        return _buildOrderCard(order, index, context, orderHistoryProvider);
      },
    );
  }

  Widget _buildOrderCard(Order order, int index, BuildContext context, OrderHistoryProvider orderHistoryProvider) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMMM, yyyy, hh:mm a');
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      elevation: 4,
      shadowColor: Colors.black.withAlpha(40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        title: Text('Order #${orderHistoryProvider.orderHistory.length - index}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(dateFormat.format(order.orderDate), style: theme.textTheme.bodySmall),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('₸${order.total.toStringAsFixed(0)}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
            const SizedBox(height: 4),
            Text(
              order.status.name.toUpperCase(),
              style: theme.textTheme.bodySmall?.copyWith(color: _getStatusColor(order.status), fontWeight: FontWeight.bold),
            ),
          ],
        ),
        children: [
          const Divider(height: 1, indent: 20, endIndent: 20),
          ...order.products.map((product) => ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(product.image, width: 55, height: 55, fit: BoxFit.cover),
                ),
                title: Text(product.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                trailing: Text('₸${product.price.toStringAsFixed(0)}', style: theme.textTheme.bodyMedium),
              )),
          if (order.discount != null)
            _buildSpecialRow('Discount', order.discount!, Colors.green, Icons.local_offer_outlined, theme),
          if (order.prizeWon != null)
             _buildSpecialRow('🎉 Prize Won', order.prizeWon!, Colors.purple, Icons.emoji_events_outlined, theme),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildSpecialRow(String title, String value, Color color, IconData icon, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: color)),
          const Spacer(),
          Text(value, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.processing:
        return Colors.orange.shade700;
      case OrderStatus.shipped:
        return Colors.blue.shade700;
      case OrderStatus.delivered:
        return Colors.green.shade700;
    }
  }

  Widget _buildLogoutButton(BuildContext context) {
     final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: OutlinedButton.icon(
        icon: const Icon(Icons.logout),
        label: Text('Logout', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.red.shade400,
          side: BorderSide(color: Colors.red.shade200, width: 2),
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
          if (context.mounted) {
            context.go('/login');
          }
        },
      ),
    );
  }
}
