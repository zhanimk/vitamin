import 'package:flutter/material.dart';
import 'package:myapp/models/address.dart';

class AddressProvider with ChangeNotifier {
  final List<Address> _addresses = [
    Address(
        id: '1',
        name: 'Home',
        street: '123 Main St',
        city: 'Anytown',
        state: 'CA',
        zipCode: '12345',
        country: 'USA'),
    Address(
        id: '2',
        name: 'Work',
        street: '456 Office Ave',
        city: 'Workville',
        state: 'CA',
        zipCode: '67890',
        country: 'USA'),
  ];

  List<Address> get addresses => _addresses;

  void addAddress(Address address) {
    _addresses.add(address);
    notifyListeners();
  }

  void editAddress(Address updatedAddress) {
    final index = _addresses.indexWhere((addr) => addr.id == updatedAddress.id);
    if (index != -1) {
      _addresses[index] = updatedAddress;
      notifyListeners();
    }
  }

  void deleteAddress(String id) {
    _addresses.removeWhere((addr) => addr.id == id);
    notifyListeners();
  }
}
