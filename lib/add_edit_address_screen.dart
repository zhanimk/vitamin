import 'package:flutter/material.dart';
import 'package:myapp/models/address.dart';
import 'package:myapp/providers/address_provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class AddEditAddressScreen extends StatefulWidget {
  final Address? address;

  const AddEditAddressScreen({super.key, this.address});

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _id;
  String? _name;
  late String _street;
  late String _city;
  late String _state;
  late String _zipCode;
  late String _country;
  String? _phoneNumber;

  @override
  void initState() {
    super.initState();
    _id = widget.address?.id ?? const Uuid().v4();
    _name = widget.address?.name;
    _street = widget.address?.street ?? '';
    _city = widget.address?.city ?? '';
    _state = widget.address?.state ?? '';
    _zipCode = widget.address?.zipCode ?? '';
    _country = widget.address?.country ?? '';
    _phoneNumber = widget.address?.phoneNumber;
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newAddress = Address(
        id: _id,
        name: _name,
        street: _street,
        city: _city,
        state: _state,
        zipCode: _zipCode,
        country: _country,
        phoneNumber: _phoneNumber,
      );
      if (widget.address == null) {
        Provider.of<AddressProvider>(context, listen: false).addAddress(newAddress);
      } else {
        Provider.of<AddressProvider>(context, listen: false).editAddress(newAddress);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.address == null ? 'Add Address' : 'Edit Address'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Address Name (e.g., Home, Work)'),
                onSaved: (value) => _name = value,
              ),
              TextFormField(
                initialValue: _street,
                decoration: const InputDecoration(labelText: 'Street'),
                validator: (value) => value!.isEmpty ? 'Please enter a street.' : null,
                onSaved: (value) => _street = value!,
              ),
              TextFormField(
                initialValue: _city,
                decoration: const InputDecoration(labelText: 'City'),
                validator: (value) => value!.isEmpty ? 'Please enter a city.' : null,
                onSaved: (value) => _city = value!,
              ),
              TextFormField(
                initialValue: _state,
                decoration: const InputDecoration(labelText: 'State'),
                validator: (value) => value!.isEmpty ? 'Please enter a state.' : null,
                onSaved: (value) => _state = value!,
              ),
              TextFormField(
                initialValue: _zipCode,
                decoration: const InputDecoration(labelText: 'Zip Code'),
                validator: (value) => value!.isEmpty ? 'Please enter a zip code.' : null,
                onSaved: (value) => _zipCode = value!,
              ),
              TextFormField(
                initialValue: _country,
                decoration: const InputDecoration(labelText: 'Country'),
                validator: (value) => value!.isEmpty ? 'Please enter a country.' : null,
                onSaved: (value) => _country = value!,
              ),
              TextFormField(
                initialValue: _phoneNumber,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                onSaved: (value) => _phoneNumber = value,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('Save Address'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
