enum ShippingStatus {
  pending,
  confirmed,
  shipped,
  inTransit,
  delivered,
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final String status; // 'pending', 'confirmed', 'shipped', 'delivered'
  final ShippingStatus shippingStatus;
  final String? trackingNumber;
  final DateTime? estimatedDelivery;
  final String paymentMethod; // 'cod', 'online', etc.

  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    this.status = 'pending',
    this.shippingStatus = ShippingStatus.pending,
    this.trackingNumber,
    this.estimatedDelivery,
    this.paymentMethod = 'cod',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'orderDate': orderDate.toIso8601String(),
      'status': status,
      'shippingStatus': shippingStatus.name,
      'trackingNumber': trackingNumber,
      'estimatedDelivery': estimatedDelivery?.toIso8601String(),
      'paymentMethod': paymentMethod,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      items: (json['items'] as List<dynamic>)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
      totalAmount: json['totalAmount'],
      orderDate: DateTime.parse(json['orderDate']),
      status: json['status'] ?? 'pending',
      shippingStatus: ShippingStatus.values.firstWhere(
        (e) => e.name == json['shippingStatus'],
        orElse: () => ShippingStatus.pending,
      ),
      trackingNumber: json['trackingNumber'],
      estimatedDelivery: json['estimatedDelivery'] != null
          ? DateTime.parse(json['estimatedDelivery'])
          : null,
      paymentMethod: json['paymentMethod'] ?? 'cod',
    );
  }
}

class OrderItem {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'],
      productName: json['productName'],
      productImage: json['productImage'],
      price: json['price'],
      quantity: json['quantity'],
    );
  }
}
