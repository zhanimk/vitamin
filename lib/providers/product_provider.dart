import 'package:flutter/material.dart';
import 'package:myapp/models/product.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(id: 'vitamin-c', name: 'Vitamin C', image: 'https://images.unsplash.com/photo-1625246333195-78d9c38AD449?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 4500),
    Product(id: 'omega-3', name: 'Omega-3', image: 'https://images.unsplash.com/photo-1593808529457-42d5914619a8?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 8000),
    Product(id: 'vitamin-d3', name: 'Vitamin D3', image: 'https://images.unsplash.com/photo-1579119134756-591686f44ab8?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 6200),
    Product(id: 'collagen', name: 'Collagen', image: 'https://images.unsplash.com/photo-1612033441257-82f46b1c0375?q=80&w=1932&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 12500),
    Product(id: 'zinc', name: 'Zinc', image: 'https://images.unsplash.com/photo-1599201391859-0158a1a3e606?q=80&w=1964&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 3000),
    Product(id: 'magnesium', name: 'Magnesium', image: 'https://images.unsplash.com/photo-1592018200384-c53c0700c8a4?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 7100),
    Product(id: 'iron', name: 'Iron', image: 'https://images.unsplash.com/photo-1624555136932-b752531d681c?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 5300),
    Product(id: 'probiotics', name: 'Probiotics', image: 'https://images.unsplash.com/photo-1563717239335-4c53d1e13838?q=80&w=1974&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', price: 9800),
  ];

  List<Product> get products => _products;

  List<Product> get featuredProducts => _products.where((p) => p.price > 7000).toList();
}
