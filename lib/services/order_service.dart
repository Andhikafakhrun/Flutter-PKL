import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_status.dart';
import '../models/order.dart';

class OrderService {
  static const String _baseUrl =
      'http://localhost:3000'; // Replace with your actual API base URL

  static Future<OrderStatusModel> getOrderStatus(String orderId) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/order-status/$orderId'),
        headers: {
          'Content-Type': 'application/json',
          // Add authentication headers if needed
          // 'Authorization': 'Bearer ${your_token}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return OrderStatusModel.fromJson(data);
      } else {
        throw Exception('Failed to load order status: ${response.statusCode}');
      }
    } catch (e) {
      // Handle connection errors gracefully
      throw Exception('Connection failed: $e');
    }
  }

  static Future<List<Order>> getUserOrders(String userId) async {
    try {
      // Simulate API call for demo purposes
      await Future.delayed(const Duration(seconds: 1));

      // Mock data for demonstration
      final mockOrders = [
        Order(
          id: 'ORD-001',
          items: [
            OrderItem(
              productId: '1',
              productName: 'Fitted T-Shirt',
              productImage: 'assets/images/fitted-tees1.jpg',
              price: 150000,
              quantity: 2,
            ),
            OrderItem(
              productId: '2',
              productName: 'Casual Shirt',
              productImage: 'assets/images/fitted-tees2.jpg',
              price: 200000,
              quantity: 1,
            ),
          ],
          totalAmount: 500000,
          orderDate: DateTime.now().subtract(const Duration(days: 2)),
          status: 'delivered',
          shippingStatus: ShippingStatus.delivered,
          trackingNumber: 'TRK-123456789',
          estimatedDelivery: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Order(
          id: 'ORD-002',
          items: [
            OrderItem(
              productId: '3',
              productName: 'Denim Jacket',
              productImage: 'assets/images/fitted-tees3.jpg',
              price: 350000,
              quantity: 1,
            ),
          ],
          totalAmount: 350000,
          orderDate: DateTime.now().subtract(const Duration(days: 5)),
          status: 'shipped',
          shippingStatus: ShippingStatus.shipped,
          trackingNumber: 'TRK-987654321',
          estimatedDelivery: DateTime.now().add(const Duration(days: 2)),
        ),
        Order(
          id: 'ORD-003',
          items: [
            OrderItem(
              productId: '4',
              productName: 'Summer Dress',
              productImage: 'assets/images/fitted-tees4.jpg',
              price: 250000,
              quantity: 3,
            ),
          ],
          totalAmount: 750000,
          orderDate: DateTime.now().subtract(const Duration(days: 7)),
          status: 'confirmed',
          shippingStatus: ShippingStatus.confirmed,
          estimatedDelivery: DateTime.now().add(const Duration(days: 5)),
        ),
      ];

      return mockOrders;
    } catch (e) {
      // Handle connection errors gracefully
      throw Exception('Connection failed: $e');
    }
  }

  static Future<Order> getOrderDetail(String orderId) async {
    try {
      // Simulate API call for demo purposes
      await Future.delayed(const Duration(seconds: 1));

      // Mock detailed order data
      final mockOrder = Order(
        id: orderId,
        items: [
          OrderItem(
            productId: '1',
            productName: 'Fitted T-Shirt',
            productImage: 'assets/images/fitted-tees1.jpg',
            price: 150000,
            quantity: 2,
          ),
          OrderItem(
            productId: '2',
            productName: 'Casual Shirt',
            productImage: 'assets/images/fitted-tees2.jpg',
            price: 200000,
            quantity: 1,
          ),
        ],
        totalAmount: 500000,
        orderDate: DateTime.now().subtract(const Duration(days: 2)),
        status: 'delivered',
        shippingStatus: ShippingStatus.delivered,
        trackingNumber: 'TRK-123456789',
        estimatedDelivery: DateTime.now().subtract(const Duration(days: 1)),
      );

      return mockOrder;
    } catch (e) {
      // Handle connection errors gracefully
      throw Exception('Connection failed: $e');
    }
  }
}
