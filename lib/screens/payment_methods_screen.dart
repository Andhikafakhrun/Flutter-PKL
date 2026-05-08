import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentMethodsScreen extends StatefulWidget {
  final List<Map<String, String>>? initialData;

  const PaymentMethodsScreen({super.key, this.initialData});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _cardholderController = TextEditingController();

  List<Map<String, String>> savedMethods = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      savedMethods = List.from(widget.initialData!);
    }
  }

  void _addPaymentMethod() {
    if (!_formKey.currentState!.validate()) return;

    final method = {
      'cardNumber': _cardNumberController.text,
      'expiry': _expiryController.text,
      'cvv': _cvvController.text,
      'cardholder': _cardholderController.text,
    };

    setState(() {
      savedMethods.add(method);
    });

    // Clear form
    _cardNumberController.clear();
    _expiryController.clear();
    _cvvController.clear();
    _cardholderController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment method added successfully')),
    );
  }

  void _removePaymentMethod(int index) {
    setState(() {
      savedMethods.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment method removed')),
    );
  }

  void _save() {
    Navigator.pop(context, savedMethods);
  }

  Widget _field(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      Widget? suffixIcon,
      bool obscureText = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      obscureText: obscureText,
      validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF9F9F9),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Metode Pembayaran",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _save,
            child:
                Text('Simpan', style: GoogleFonts.poppins(color: Colors.black)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (savedMethods.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Metode Tersimpan",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 12),
                  ...savedMethods.asMap().entries.map((entry) {
                    final index = entry.key;
                    final method = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.credit_card, color: Colors.grey),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    "**** **** **** ${method['cardNumber']?.substring(method['cardNumber']!.length - 4)}",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600)),
                                Text("${method['cardholder']}",
                                    style: GoogleFonts.poppins(fontSize: 13)),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removePaymentMethod(index),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                ],
              ),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Tambah Metode Pembayaran Baru",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 12),
                  _field(_cardNumberController, "Nomor Kartu",
                      keyboardType: TextInputType.number),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _field(_expiryController, "MM/YY",
                            keyboardType: TextInputType.datetime),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _field(_cvvController, "CVV",
                            keyboardType: TextInputType.number,
                            obscureText: true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _field(_cardholderController, "Nama Pemegang Kartu"),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _addPaymentMethod,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text("Tambah Kartu",
                          style: GoogleFonts.poppins(color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
