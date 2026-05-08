import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddressScreen extends StatefulWidget {
  final Map<String, String>? initialData;

  const AddressScreen({super.key, this.initialData});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _provinceController = TextEditingController();
  final _postalController = TextEditingController();

  Map<String, String>? savedAddress;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _fillForm(widget.initialData!);
    }
  }

  void _fillForm(Map<String, String> data) {
    _nameController.text = data['name'] ?? '';
    _phoneController.text = data['phone'] ?? '';
    _addressController.text = data['address'] ?? '';
    _cityController.text = data['city'] ?? '';
    _provinceController.text = data['province'] ?? '';
    _postalController.text = data['postalCode'] ?? '';
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final data = {
      'name': _nameController.text,
      'phone': _phoneController.text,
      'address': _addressController.text,
      'city': _cityController.text,
      'province': _provinceController.text,
      'postalCode': _postalController.text,
    };

    setState(() {
      savedAddress = data;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Alamat berhasil disimpan')),
    );

    Navigator.pop(context, data);
  }

  Widget _field(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      Widget? suffixIcon}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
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
        title: Text("Alamat Pengiriman",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (savedAddress != null)
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.grey.shade700),
                        const SizedBox(width: 8),
                        Text("Alamat Tersimpan",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(savedAddress!['name']!,
                        style:
                            GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    Text(savedAddress!['address']!,
                        style: GoogleFonts.poppins(fontSize: 13)),
                    Text(
                        "${savedAddress!['city']} • ${savedAddress!['province']} • ${savedAddress!['postalCode']}"),
                    const SizedBox(height: 4),
                    Text(savedAddress!['phone']!,
                        style: GoogleFonts.poppins(fontSize: 13)),
                  ],
                ),
              ),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  _field(_nameController, "Nama Penerima"),
                  const SizedBox(height: 12),
                  _field(_phoneController, "Nomor Telepon"),
                  const SizedBox(height: 12),
                  _field(_addressController, "Alamat Lengkap", maxLines: 2),
                  const SizedBox(height: 12),
                  _field(_cityController, "Kota"),
                  const SizedBox(height: 12),
                  _field(_provinceController, "Provinsi"),
                  const SizedBox(height: 12),
                  _field(_postalController, "Kode Pos"),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text("Simpan Alamat",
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
