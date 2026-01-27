import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/providers/address_provider.dart';
import 'package:provider/provider.dart';

class MyAddressesScreen extends StatelessWidget {
  const MyAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addressProvider = Provider.of<AddressProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('My Addresses', style: GoogleFonts.playfairDisplay(textStyle: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_location_alt_outlined, size: 28),
            onPressed: () => context.go('/profile/addresses/add'),
            tooltip: 'Add Address',
          ),
        ],
      ),
      body: addressProvider.addresses.isEmpty
          ? _buildEmptyState(context)
          : _buildAddressList(addressProvider, theme, context),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_city_outlined, size: 100, color: Theme.of(context).colorScheme.primary.withOpacity(0.5)),
          const SizedBox(height: 20),
          Text(
            'No addresses found.',
            style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.w600),
          ),
           const SizedBox(height: 10),
          Text(
            'Add your shipping address to get started.',
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Add New Address'),
            onPressed: () => context.go('/profile/addresses/add'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            )
          ),
        ],
      ),
    );
  }

  Widget _buildAddressList(AddressProvider addressProvider, ThemeData theme, BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: addressProvider.addresses.length,
      itemBuilder: (context, index) {
        final address = addressProvider.addresses[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 10.0),
          elevation: 6.0,
          shadowColor: Colors.black.withOpacity(0.15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: theme.colorScheme.surface.withOpacity(0.8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.name ?? 'Address ${index + 1}',
                    style: GoogleFonts.lato(textStyle: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${address.street}, ${address.city}, ${address.state} ${address.zipCode}',
                    style: GoogleFonts.lato(textStyle: theme.textTheme.bodyMedium),
                  ),
                  const Divider(height: 24, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        icon: const Icon(Icons.edit_outlined, size: 20),
                        label: const Text('Edit'),
                        onPressed: () => context.go('/profile/addresses/edit', extra: address),
                        style: TextButton.styleFrom(foregroundColor: theme.colorScheme.primary),
                      ),
                      const SizedBox(width: 8),
                      TextButton.icon(
                        icon: const Icon(Icons.delete_outline, size: 20),
                        label: const Text('Delete'),
                        onPressed: () => addressProvider.deleteAddress(address.id),
                         style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
