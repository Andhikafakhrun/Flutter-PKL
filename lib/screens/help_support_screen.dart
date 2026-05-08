import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Help & Support',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Frequently Asked Questions',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ExpansionTile(
            title: Text(
              'How do I place an order?',
              style: GoogleFonts.poppins(),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'To place an order, browse our products, add items to your cart, and proceed to checkout. Follow the steps to select payment and shipping options.',
                  style: GoogleFonts.poppins(),
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: Text(
              'How can I track my order?',
              style: GoogleFonts.poppins(),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'You can track your order from the "Pesanan Saya" section in your profile. It will show the current status of your order.',
                  style: GoogleFonts.poppins(),
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: Text(
              'What payment methods are accepted?',
              style: GoogleFonts.poppins(),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'We accept various payment methods including credit cards, debit cards, and cash on delivery (COD). You can manage your payment methods in the profile section.',
                  style: GoogleFonts.poppins(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Contact Us',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.email),
            title: Text(
              'Email Support',
              style: GoogleFonts.poppins(),
            ),
            subtitle: Text(
              'support@shopapp.com',
              style: GoogleFonts.poppins(),
            ),
            onTap: () async {
              final Uri emailUri = Uri(
                scheme: 'mailto',
                path: 'support@shopapp.com',
                queryParameters: {'subject': 'Support Request'},
              );
              if (await canLaunchUrl(emailUri)) {
                await launchUrl(emailUri);
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: Text(
              'Phone Support',
              style: GoogleFonts.poppins(),
            ),
            subtitle: Text(
              '+1 (123) 456-7890',
              style: GoogleFonts.poppins(),
            ),
            onTap: () async {
              final Uri phoneUri = Uri(scheme: 'tel', path: '+11234567890');
              if (await canLaunchUrl(phoneUri)) {
                await launchUrl(phoneUri);
              }
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Need more help?',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'If you couldn\'t find the answer to your question, please contact our support team using the options above.',
            style: GoogleFonts.poppins(),
          ),
        ],
      ),
    );
  }
}
