import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/cod_order_service.dart';
import '../models/cod_order_status.dart';
import 'cod_success_screen.dart';
import 'cod_failed_screen.dart';

class CodWaitingDeliveryScreen extends StatefulWidget {
  final String orderId;

  const CodWaitingDeliveryScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<CodWaitingDeliveryScreen> createState() =>
      _CodWaitingDeliveryScreenState();
}

class _CodWaitingDeliveryScreenState extends State<CodWaitingDeliveryScreen> {
  Timer? _pollingTimer;
  CodOrderStatus? _currentStatus;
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
    // Initial status check
    _checkOrderStatus();

    // Poll every 5 seconds for COD orders (slower than payment polling)
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkOrderStatus();
    });
  }

  Future<void> _checkOrderStatus() async {
    try {
      final statusModel =
          await CodOrderService.getCodOrderStatus(widget.orderId);
      setState(() {
        _currentStatus = statusModel.status;
        _isLoading = false;
        _errorMessage = null;
      });

      // Navigate based on status
      if (_currentStatus == CodOrderStatus.paidCod) {
        _pollingTimer?.cancel();
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => CodSuccessScreen(orderId: widget.orderId),
            ),
          );
        }
      } else if (_currentStatus == CodOrderStatus.failedDelivery) {
        _pollingTimer?.cancel();
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => CodFailedScreen(orderId: widget.orderId),
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Gagal memuat status pesanan. Mencoba lagi...';
        _isLoading = false;
      });
      // Continue polling even on error
    }
  }

  String _getStatusText(CodOrderStatus status) {
    switch (status) {
      case CodOrderStatus.awaitingShipment:
        return 'Menunggu pengiriman';
      case CodOrderStatus.onDelivery:
        return 'Sedang dalam pengiriman';
      case CodOrderStatus.delivered:
        return 'Sudah diterima';
      case CodOrderStatus.paidCod:
        return 'Pembayaran COD berhasil';
      case CodOrderStatus.failedDelivery:
        return 'Pengiriman gagal';
    }
  }

  IconData _getStatusIcon(CodOrderStatus status) {
    switch (status) {
      case CodOrderStatus.awaitingShipment:
        return Icons.inventory_2_outlined;
      case CodOrderStatus.onDelivery:
        return Icons.local_shipping_outlined;
      case CodOrderStatus.delivered:
        return Icons.check_circle_outline;
      case CodOrderStatus.paidCod:
        return Icons.payment_outlined;
      case CodOrderStatus.failedDelivery:
        return Icons.error_outline;
    }
  }

  Color _getStatusColor(CodOrderStatus status) {
    switch (status) {
      case CodOrderStatus.awaitingShipment:
        return Colors.orange;
      case CodOrderStatus.onDelivery:
        return Colors.blue;
      case CodOrderStatus.delivered:
        return Colors.green;
      case CodOrderStatus.paidCod:
        return Colors.green;
      case CodOrderStatus.failedDelivery:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Status Pengiriman',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: _currentStatus != null
                    ? _getStatusColor(_currentStatus!).withOpacity(0.1)
                    : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : Icon(
                      _currentStatus != null
                          ? _getStatusIcon(_currentStatus!)
                          : Icons.help_outline,
                      size: 60,
                      color: _currentStatus != null
                          ? _getStatusColor(_currentStatus!)
                          : Colors.grey,
                    ),
            ),
            const SizedBox(height: 32),
            Text(
              'Status Pesanan COD',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Nomor Pesanan',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                widget.orderId,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_currentStatus != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Icon(
                      _getStatusIcon(_currentStatus!),
                      color: _getStatusColor(_currentStatus!),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _getStatusText(_currentStatus!),
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Colors.red.shade600,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 32),
            Text(
              'Memeriksa status setiap 5 detik...',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Navigate to order history
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF333333)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.history, color: Color(0xFF333333)),
                label: Text(
                  'Lihat Riwayat Order',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF333333),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
