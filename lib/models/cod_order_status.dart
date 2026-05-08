enum CodOrderStatus {
  awaitingShipment,
  onDelivery,
  delivered,
  paidCod,
  failedDelivery,
}

class CodOrderStatusModel {
  final String orderId;
  final CodOrderStatus status;

  const CodOrderStatusModel({
    required this.orderId,
    required this.status,
  });

  factory CodOrderStatusModel.fromJson(Map<String, dynamic> json) {
    return CodOrderStatusModel(
      orderId: json['order_id'] as String,
      status: CodOrderStatus.values.firstWhere(
        (e) => e.name.toUpperCase() == (json['status'] as String).toUpperCase(),
        orElse: () => CodOrderStatus.awaitingShipment,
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
