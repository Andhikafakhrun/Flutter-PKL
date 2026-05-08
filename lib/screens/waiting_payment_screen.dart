import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/order_status.dart';
import '../services/order_service.dart';
import 'payment_success_screen.dart';
import 'payment_failed_screen.dart';

class WaitingPaymentScreen extends StatefulWidget {
  final String orderId;

  const WaitingPaymentScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<WaitingPaymentScreen> createState() => _WaitingPaymentScreenState();
}

class _WaitingPaymentScreenState extends State<WaitingPaymentScreen> {
  Timer? _pollingTimer;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _startPolling();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }

  void _startPolling() {
    _pollingTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      try {
        final orderStatus = await OrderService.getOrderStatus(widget.orderId);

        if (!mounted) return;

        switch (orderStatus.status) {
          case OrderStatus.paid:
            _pollingTimer?.cancel();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => PaymentSuccessScreen(orderId: widget.orderId),
              ),
            );
            break;
          case OrderStatus.failed:
          case OrderStatus.expired:
            _pollingTimer?.cancel();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => PaymentFailedScreen(orderId: widget.orderId),
              ),
            );
            break;
          case OrderStatus.pending:
            // Continue polling
            break;
        }
      } catch (e) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'Gagal memuat status pembayaran. Mencoba lagi...';
          _isLoading = false;
        });
        // Continue polling even on error for retry
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Menunggu Pembayaran',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, // Disable back button
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF333333)),
            ),
            const SizedBox(height: 24),
            Text(
              'Menunggu Pembayaran...',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Order ID: ${widget.orderId}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 32),
            Text(
              'Mohon selesaikan pembayaran dalam aplikasi pembayaran Anda',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
