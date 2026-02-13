import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String image;
  final double price;

  const Product({
    required this.id,
    required this.name, 
    required this.image, 
    required this.price
  });

  @override
  List<Object> get props => [id, name, image, price];

  // Convert a Product object into a Map object
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
    };
  }

  // Create a Product object from a Map object
  factory Product.fromMap(Map<String, dynamic> map, String documentId) {
    return Product(
      id: documentId,
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
    );
  }
}
