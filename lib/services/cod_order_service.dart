import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cod_order_status.dart';

class CodOrderService {
  static const String _baseUrl =
      'http://localhost:3000'; // Replace with your actual API base URL

  static Future<CodOrderStatusModel> createCodOrder({
    required List<Map<String, dynamic>> items,
    required String address,
    required double total,
  }) async {
    try {
      // Simulate API call for demo purposes
      await Future.delayed(const Duration(seconds: 2));

      // Generate mock order ID
      final orderId = 'COD-${DateTime.now().millisecondsSinceEpoch}';

      // Return mock response
      return CodOrderStatusModel(
        orderId: orderId,
        status: CodOrderStatus.awaitingShipment,
      );
    } catch (e) {
      // Handle connection errors gracefully
      throw Exception('Connection failed: $e');
    }
  }

  static Future<CodOrderStatusModel> getCodOrderStatus(String orderId) async {
    try {
      // Simulate API call for demo purposes
      await Future.delayed(const Duration(seconds: 1));

      // Mock status progression based on time
      final now = DateTime.now();
      final orderTime = int.parse(orderId.split('-')[1]);
      final elapsedSeconds = (now.millisecondsSinceEpoch - orderTime) ~/ 1000;

      CodOrderStatus status;
      if (elapsedSeconds < 10) {
        status = CodOrderStatus.awaitingShipment;
      } else if (elapsedSeconds < 20) {
        status = CodOrderStatus.onDelivery;
      } else if (elapsedSeconds < 30) {
        status = CodOrderStatus.delivered;
      } else {
        status = CodOrderStatus.paidCod; // Success after 30 seconds
      }

      return CodOrderStatusModel(
        orderId: orderId,
        status: status,
      );
    } catch (e) {
      // Handle connection errors gracefully
      throw Exception('Connection failed: $e');
    }
  }
}
