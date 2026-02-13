import 'package:myapp/models/product.dart';

enum OrderStatus {
  processing,
  shipped,
  delivered,
}

class Order {
  final String id;
  final String userId;
  final List<Product> products;
  final double total;
  final DateTime orderDate;
  final String? discount;
  final String? prizeWon;
  OrderStatus status;

  Order({
    required this.id,
    required this.userId,
    required this.products,
    required this.total,
    required this.orderDate,
    this.discount,
    this.prizeWon,
    this.status = OrderStatus.processing,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'products': products.map((p) => p.toMap()).toList(),
      'total': total,
      'orderDate': orderDate.toIso8601String(),
      'discount': discount,
      'prizeWon': prizeWon,
      'status': status.toString().split('.').last,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map, String documentId) {
    return Order(
      id: documentId,
      userId: map['userId'] ?? '',
      products: (map['products'] as List<dynamic>)
          .map((item) => Product.fromMap(item as Map<String, dynamic>, item['id'] ?? ''))
          .toList(),
      total: (map['total'] ?? 0).toDouble(),
      orderDate: DateTime.parse(map['orderDate'] as String),
      discount: map['discount'] as String?,
      prizeWon: map['prizeWon'] as String?,
      status: OrderStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => OrderStatus.processing,
      ),
    );
  }
}
