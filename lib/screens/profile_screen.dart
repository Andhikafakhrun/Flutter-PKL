import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import 'order_history_screen.dart';
import 'address_screen.dart';
import 'payment_methods_screen.dart';
import 'help_support_screen.dart';
import 'lookbook_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  File? _selectedImage;
  bool _isUploadingPhoto = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.loadUser();
    if (provider.user != null) {
      _nameController.text = provider.user!.name;
      _emailController.text = provider.user!.email;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _selectedImage = File(image.path));
    }
  }

  Future<void> _uploadPhoto() async {
    if (_selectedImage == null) return;
    setState(() => _isUploadingPhoto = true);

    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.updateProfilePhoto(_selectedImage!.path);

    if (mounted) {
      setState(() => _isUploadingPhoto = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo updated')),
      );
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = Provider.of<UserProvider>(context, listen: false);
    final user = provider.user;
    if (user == null) return;

    await provider.updateProfile(
      userId: user.id,
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      photoUrl: user.avatarUrl,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
    }
  }

  Future<void> _logout() async {
    await AuthService.logout();
    Provider.of<UserProvider>(context, listen: false).clearUser();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Consumer<UserProvider>(
      builder: (_, provider, __) {
        final user = provider.user;
        final isLoggedIn = user != null;

        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: colors.surface,
            title: Text(
              'Profile',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: [
              const SizedBox(height: 24),

              // ===== AVATAR =====
              Center(
                child: GestureDetector(
                  onTap: isLoggedIn ? _pickImage : null,
                  child: CircleAvatar(
                    radius: 44,
                    backgroundImage: _selectedImage != null
                        ? FileImage(_selectedImage!)
                        : (user?.avatarUrl != null
                            ? NetworkImage(user!.avatarUrl!)
                            : null) as ImageProvider?,
                    backgroundColor: colors.surfaceVariant,
                    child: user?.avatarUrl == null && _selectedImage == null
                        ? Icon(Icons.person,
                            size: 36, color: colors.onSurfaceVariant)
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ===== NAME =====
              Center(
                child: Text(
                  isLoggedIn ? user!.name : 'Guest User',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 4),

              // ===== EMAIL =====
              Center(
                child: Text(
                  isLoggedIn ? user!.email : 'Login to continue',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),

              if (_selectedImage != null) ...[
                const SizedBox(height: 16),
                TextButton(
                  onPressed: _isUploadingPhoto ? null : _uploadPhoto,
                  child: _isUploadingPhoto
                      ? const CircularProgressIndicator(strokeWidth: 2)
                      : const Text('Save Photo'),
                ),
              ],

              const SizedBox(height: 32),

              // ===== EDIT PROFILE =====
              if (isLoggedIn)
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _input(_nameController, 'Full Name', Icons.person),
                      const SizedBox(height: 16),
                      _input(_emailController, 'Email', Icons.email),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: provider.isLoading ? null : _updateProfile,
                          child: provider.isLoading
                              ? const CircularProgressIndicator()
                              : const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 40),

              // ===== MENU =====
              _menu(context, Icons.receipt_long, 'Pesanan Saya',
                  () => _nav(context, const OrderHistoryScreen())),
              _divider(),
              _menu(
                  context,
                  Icons.location_on,
                  'Addresses',
                  () =>
                      _nav(context, AddressScreen(initialData: user?.address))),
              _divider(),
              _menu(
                  context,
                  Icons.payment,
                  'Payment Methods',
                  () => _nav(context,
                      PaymentMethodsScreen(initialData: user?.paymentMethods))),
              _divider(),
              _menu(context, Icons.photo_library, 'Lookbook',
                  () => _nav(context, LookbookScreen())),
              _divider(),
              _menu(context, Icons.help_outline, 'Help & Support',
                  () => _nav(context, const HelpSupportScreen())),
              _divider(),
              _menu(context, Icons.info_outline, 'About', () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Shop App',
                  applicationVersion: '1.0.0',
                );
              }),
              if (isLoggedIn) ...[
                _divider(),
                _menu(context, Icons.logout, 'Log Out', _logout, danger: true),
              ],

              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  // ===== WIDGETS =====

  Widget _input(TextEditingController controller, String label, IconData icon) {
    return TextFormField(
      controller: controller,
      style: GoogleFonts.poppins(),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _menu(
      BuildContext context, IconData icon, String title, VoidCallback onTap,
      {bool danger = false}) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: danger ? Colors.red : colors.onSurface),
      title: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 14),
      ),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }

  Widget _divider() => const Divider(height: 1);

  void _nav(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}
