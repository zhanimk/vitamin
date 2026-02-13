
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/models/address.dart';
import 'package:myapp/providers/address_provider.dart';

void main() {
  group('AddressProvider', () {
    test('adds and removes address', () {
      final addressProvider = AddressProvider();
      final address = Address(
        id: '3',
        name: 'Test Address',
        street: '123 Test St',
        city: 'Testville',
        state: 'TS',
        zipCode: '12345',
        country: 'Testland',
      );

      addressProvider.addAddress(address);
      expect(addressProvider.addresses.contains(address), true);

      addressProvider.deleteAddress(address.id);
      expect(addressProvider.addresses.contains(address), false);
    });
  });
}
