class Address {
  final String id;
  String? name;
  String street;
  String city;
  String state;
  String zipCode;
  String country;
  String? phoneNumber;

  Address({
    required this.id,
    this.name,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    this.phoneNumber,
  });
}
