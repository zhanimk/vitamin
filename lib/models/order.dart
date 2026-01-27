import 'package:myapp/models/product.dart';

enum OrderStatus {
  processing,
  shipped,
  delivered,
}

class Order {
  final List<Product> products;
  final double total;
  final DateTime orderDate;
  final String? discount;
  final String? prizeWon;
  OrderStatus status;

  Order({
    required this.products,
    required this.total,
    required this.orderDate,
    this.discount,
    this.prizeWon,
    this.status = OrderStatus.processing,
  });
}
