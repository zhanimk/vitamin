
import 'package:flutter/material.dart';

// Data model for FAQ items
class FaqItem {
  FaqItem({
    required this.headerValue,
    required this.expandedValue,
    this.isExpanded = false,
  });

  String headerValue;
  String expandedValue;
  bool isExpanded;
}

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  // List of FAQ items
  final List<FaqItem> _faqItems = <FaqItem>[
    FaqItem(
      headerValue: 'How do I track my order?',
      expandedValue: 'You can track your order from the "Order History" section on your profile page. Each order has a status (Processing, Shipped, Delivered).',
    ),
    FaqItem(
      headerValue: 'How do I change my password?',
      expandedValue: 'Currently, password change functionality is not available within the app. Please use the "Forgot Password" feature on the login screen.',
    ),
    FaqItem(
      headerValue: 'What is the return policy?',
      expandedValue: 'We accept returns within 30 days of purchase. Please contact our support team to initiate a return.',
    ),
     FaqItem(
      headerValue: 'How does the Spin Wheel work?',
      expandedValue: 'After a successful purchase, you get a chance to spin the wheel for a discount on your next order. The discount is automatically applied to your cart.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                'Frequently Asked Questions',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            ),
            // ExpansionPanelList for FAQ
            ExpansionPanelList(
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  _faqItems[index].isExpanded = !isExpanded;
                });
              },
              animationDuration: const Duration(milliseconds: 300),
              elevation: 1,
              dividerColor: colorScheme.outline.withOpacity(0.5),
              children: _faqItems.map<ExpansionPanel>((FaqItem item) {
                return ExpansionPanel(
                  headerBuilder: (BuildContext context, bool isExpanded) {
                    return ListTile(
                      title: Text(item.headerValue, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    );
                  },
                  body: ListTile(
                    title: Text(
                      item.expandedValue,
                      style: textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ),
                  isExpanded: item.isExpanded,
                  canTapOnHeader: true,
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
            // Contact Us Section
            Text(
              'Contact Us',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            _buildContactCard(
              context,
              icon: Icons.email_outlined,
              title: 'Email Support',
              subtitle: 'support@vitaminplus.app',
              colorScheme: colorScheme,
            ),
            _buildContactCard(
              context,
              icon: Icons.phone_outlined,
              title: 'Phone Support',
              subtitle: '+1 (555) 123-4567',
              colorScheme: colorScheme,
            ),
             const SizedBox(height: 20),
            Center(
              child: Text(
                '© 2024 Vitamin+ App. All rights reserved.',
                style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, {required IconData icon, required String title, required String subtitle, required ColorScheme colorScheme}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Icon(icon, color: colorScheme.secondary, size: 30),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // TODO: Implement contact action (e.g., open email client or dialer)
        },
      ),
    );
  }
}
