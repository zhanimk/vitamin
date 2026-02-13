import 'package:myapp/models/product.dart';

const String placeholderImage = 'https://i.ibb.co/684G1p6/pexels-polina-tankilevitch-4720464.jpg';

final List<Product> products = [
  Product(id: 'vitamin-c', name: 'Vitamin C', image: placeholderImage, price: 8500),
  Product(id: 'vitamin-d3', name: 'Vitamin D3', image: placeholderImage, price: 9200),
  Product(id: 'omega-3', name: 'Omega-3 Fish Oil', image: placeholderImage, price: 14500),
  Product(id: 'multivitamin', name: 'Multivitamin', image: placeholderImage, price: 11000),
  Product(id: 'probiotics', name: 'Probiotics', image: placeholderImage, price: 13000),
  Product(id: 'magnesium', name: 'Magnesium', image: placeholderImage, price: 8900),
];
