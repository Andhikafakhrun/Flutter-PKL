enum OrderStatus {
  pending,
  paid,
  failed,
  expired,
}

class OrderStatusModel {
  final String orderId;
  final OrderStatus status;

  const OrderStatusModel({
    required this.orderId,
    required this.status,
  });

  factory OrderStatusModel.fromJson(Map<String, dynamic> json) {
    return OrderStatusModel(
      orderId: json['order_id'] as String,
      status: OrderStatus.values.firstWhere(
        (e) => e.name.toUpperCase() == (json['status'] as String).toUpperCase(),
        orElse: () => OrderStatus.pending,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'status': status.name.toUpperCase(),
    };
  }
}
