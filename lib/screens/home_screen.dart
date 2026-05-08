import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/recommended_products.dart';
import 'product_detail_screen.dart';
import 'wishlist_screen.dart';
import 'profile_screen.dart';
import 'order_history_screen.dart';
import 'address_screen.dart';
import 'payment_methods_screen.dart';
import 'help_support_screen.dart';
import 'login_page.dart';
import 'search_screen.dart';
import 'lookbook_screen.dart';
import '../providers/user_provider.dart';
import '../providers/product_provider.dart';
import '../services/auth_service.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  final List<Product> _wishlist = [];

  static const List<Product> _popularProducts = [
    Product(
      id: '1',
      name: 'Heavyweight Classic Core T-Shirt | Fitted Tee – black',
      description: '''Kaos lengan pendek berbahan 100% heavyweight katun 16s
Eksklusif klasik fit khas Hasier

Kerah bulat rajut rib
Detail Hasier woven label

Model menggunakan ukuran : M
Tinggi : 171cm
Berat : 67kg
Size chart tertera pada halaman terakhir foto

Rekomendasi Ukuran
S : 155cm - 165cm or 50kg - 60kg
M : 160cm - 175cm or 55kg - 65kg
L : 170cm - 180cm or 65kg - 80kg
XL : 175cm - 185cm or 75kg - 95kg
angka diatas hanya rekomendasi yang tidak bersifat pasti, fit yang sesuai akan tergantung preferensi masing-masing pengguna

Jika terdapat kekeliruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
Chat admin untuk penanganan lebih lanjut
*syarat dan ketentuan berlaku

Catatan :
Kami berusaha semaksimal mungkin untuk memastikan foto kami senyata mungkin, namun harap dipahami bahwa warna sebenarnya mungkin sedikit berbeda. Hal ini disebabkan monitor menampilkan warna secara berbeda dan setiap orang dapat melihat warna tersebut secara berbeda.
.''',
      price: 150000,
      imageUrl: 'assets/images/fitted-tees1.jpg',
      images: [
        'assets/images/fitted-tees1.jpg',
        'assets/images/model1.jpg',
        'assets/images/ukuran.jpg',
      ],
      categories: ['Clothing', 'Apparel'],
      stock: 5,
      sizes: ['S', 'M', 'L', 'XL'],
    ),
    Product(
      id: '2',
      name: 'Heavyweight Classic Core T-Shirt | Fitted Tee – white',
      description: '''Kaos lengan pendek berbahan 100% heavyweight katun 16s
Eksklusif klasik fit khas Hasier

Kerah bulat rajut rib
Detail Hasier woven label

Model menggunakan ukuran : M
Tinggi : 171cm
Berat : 67kg
Size chart tertera pada halaman terakhir foto

Rekomendasi Ukuran
S : 155cm - 165cm or 50kg - 60kg
M : 160cm - 175cm or 55kg - 65kg
L : 170cm - 180cm or 65kg - 80kg
XL : 175cm - 185cm or 75kg - 95kg
angka diatas hanya rekomendasi yang tidak bersifat pasti, fit yang sesuai akan tergantung preferensi masing-masing pengguna

Jika terdapat kekeliruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
Chat admin untuk penanganan lebih lanjut
*syarat dan ketentuan berlaku

Catatan :
Kami berusaha semaksimal mungkin untuk memastikan foto kami senyata mungkin, namun harap dipahami bahwa warna sebenarnya mungkin sedikit berbeda. Hal ini disebabkan monitor menampilkan warna secara berbeda dan setiap orang dapat melihat warna tersebut secara berbeda.
.''',
      price: 150000,
      imageUrl: 'assets/images/fitted-tees2.jpg',
      images: [
        'assets/images/fitted-tees2.jpg',
        'assets/images/model2.jpg',
        'assets/images/ukuran.jpg',
      ],
      categories: ['Clothing', 'Apparel'],
      stock: 3,
      sizes: ['S', 'M', 'L', 'XL'],
    ),
    Product(
      id: '3',
      name: 'Heavyweight Classic Core T-Shirt | Fitted Tee – Navy',
      description: '''Kaos lengan pendek berbahan 100% heavyweight katun 16s
Eksklusif klasik fit khas Hasier

Kerah bulat rajut rib
Detail Hasier woven label

Model menggunakan ukuran : M
Tinggi : 171cm
Berat : 67kg
Size chart tertera pada halaman terakhir foto

Rekomendasi Ukuran
S : 155cm - 165cm or 50kg - 60kg
M : 160cm - 175cm or 55kg - 65kg
L : 170cm - 180cm or 65kg - 80kg
XL : 175cm - 185cm or 75kg - 95kg
angka diatas hanya rekomendasi yang tidak bersifat pasti, fit yang sesuai akan tergantung preferensi masing-masing pengguna

Jika terdapat kekeliruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
Chat admin untuk penanganan lebih lanjut
*syarat dan ketentuan berlaku

Catatan :
Kami berusaha semaksimal mungkin untuk memastikan foto kami senyata mungkin, namun harap dipahami bahwa warna sebenarnya mungkin sedikit berbeda. Hal ini disebabkan monitor menampilkan warna secara berbeda dan setiap orang dapat melihat warna tersebut secara berbeda.
.''',
      price: 150000,
      imageUrl: 'assets/images/fitted-tees3.jpg',
      images: [
        'assets/images/fitted-tees3.jpg',
        'assets/images/model3.jpg',
        'assets/images/ukuran.jpg',
      ],
      categories: ['Clothing', 'Apparel'],
      stock: 2,
      sizes: ['S', 'M', 'L', 'XL'],
    ),
    Product(
      id: '4',
      name: 'Heavyweight Classic Core T-Shirt | Fitted Tee – Khaki',
      description: '''Kaos lengan pendek berbahan 100% heavyweight katun 16s
Eksklusif klasik fit khas Hasier

Kerah bulat rajut rib
Detail Hasier woven label

Model menggunakan ukuran : M
Tinggi : 171cm
Berat : 67kg
Size chart tertera pada halaman terakhir foto

Rekomendasi Ukuran
S : 155cm - 165cm or 50kg - 60kg
M : 160cm - 175cm or 55kg - 65kg
L : 170cm - 180cm or 65kg - 80kg
XL : 175cm - 185cm or 75kg - 95kg
angka diatas hanya rekomendasi yang tidak bersifat pasti, fit yang sesuai akan tergantung preferensi masing-masing pengguna

Jika terdapat kekeliruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
Chat admin untuk penanganan lebih lanjut
*syarat dan ketentuan berlaku

Catatan :
Kami berusaha semaksimal mungkin untuk memastikan foto kami senyata mungkin, namun harap dipahami bahwa warna sebenarnya mungkin sedikit berbeda. Hal ini disebabkan monitor menampilkan warna secara berbeda dan setiap orang dapat melihat warna tersebut secara berbeda.
.''',
      price: 150000,
      imageUrl: 'assets/images/fitted-tees4.jpg',
      images: [
        'assets/images/fitted-tees4.jpg',
        'assets/images/model4.jpg',
        'assets/images/ukuran.jpg',
      ],
      categories: ['Clothing', 'Apparel'],
      stock: 6,
      sizes: ['S', 'M', 'L', 'XL'],
    ),
    Product(
      id: '5',
      name: 'trave necklace – silver',
      description: '''
Bahan Silver, tidak menimbulkan alergi, serta tidak mudah karat.
Warna : Silver
ukuran 
S : 30cm
M : 35cm
L : 40cm
XL : 45cm
Unisex
Fashion, Unique .''',
      price: 100000,
      imageUrl: 'assets/images/kalung.jpg',
      images: [
        'assets/images/kalung.jpg',
        'assets/images/model.jpg',
      ],
      categories: ['accessories'],
      stock: 6,
      sizes: [],
      tags: ['jewelry', 'necklace', 'silver', 'accessories'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _isScrolled = _scrollController.offset > 100;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleWishlist(Product product) {
    setState(() {
      if (_wishlist.contains(product)) {
        _wishlist.remove(product);
      } else {
        _wishlist.add(product);
      }
    });
  }

  // 🔧 Fungsi bantu untuk membuat ikon SVG dengan warna dinamis
  Widget _svgIcon(String path) {
    return SvgPicture.asset(
      path,
      width: 26,
      height: 26,
      colorFilter: ColorFilter.mode(
        _isScrolled ? Colors.black87 : Colors.white,
        BlendMode.srcIn,
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final user = userProvider.user;
        final isLoggedIn = user != null;
        final colorScheme = Theme.of(context).colorScheme;

        Widget drawerItem({
          required IconData icon,
          required String title,
          required VoidCallback onTap,
        }) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              leading: Icon(
                icon,
                size: 22,
                color: colorScheme.primary,
              ),
              title: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: onTap,
            ),
          );
        }

        return Drawer(
          backgroundColor: Colors.white,
          child: Column(
            children: [
              // ===== HEADER =====
              Container(
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: colorScheme.onPrimary,
                      backgroundImage: user?.avatarUrl != null
                          ? NetworkImage(user!.avatarUrl!)
                          : null,
                      child: user?.avatarUrl == null
                          ? Icon(
                              Icons.person,
                              size: 30,
                              color: colorScheme.primary,
                            )
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isLoggedIn ? user!.name : 'Guest User',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: colorScheme.onPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isLoggedIn ? user!.email : 'Please log in',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: colorScheme.onPrimary.withOpacity(0.8),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ===== MENU =====
              Expanded(
                child: ListView(
                  children: [
                    drawerItem(
                      icon: Icons.receipt_long_outlined,
                      title: 'Pesanan Saya',
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OrderHistoryScreen()),
                        );
                      },
                    ),
                    drawerItem(
                      icon: Icons.photo_library_outlined,
                      title: 'Lookbook',
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LookbookScreen()),
                        );
                      },
                    ),
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Divider(height: 1),
                    ),
                    drawerItem(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const HelpSupportScreen()),
                        );
                      },
                    ),
                    drawerItem(
                      icon: Icons.info_outline,
                      title: 'About',
                      onTap: () {
                        Navigator.pop(context);
                        showAboutDialog(
                          context: context,
                          applicationName: 'Shop App',
                          applicationVersion: '1.0.0',
                          applicationLegalese: '© 2023 Shop App',
                        );
                      },
                    ),
                    if (isLoggedIn) ...[
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        child: Divider(height: 1),
                      ),
                      drawerItem(
                        icon: Icons.logout,
                        title: 'Log Out',
                        onTap: () async {
                          Navigator.pop(context);
                          await AuthService.logout();
                          userProvider.clearUser();
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const LoginPage()),
                            (route) => false,
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      drawer: _buildDrawer(context),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: _isScrolled ? Colors.white : Colors.transparent,
        centerTitle: true,

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: _svgIcon('assets/icons/list.svg'),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),

        // 🏷️ Logo SVG
        title: SvgPicture.asset(
          'assets/icons/logo.svg',
          height: 100,
          colorFilter: ColorFilter.mode(
            _isScrolled ? Colors.black : Colors.white,
            BlendMode.srcIn,
          ),
        ),

        // ❤️ Wishlist + 🔍 Search
        actions: [
          // ❤️ Wishlist dengan badge
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: _svgIcon('assets/icons/heart.svg'),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => WishlistScreen(
                        wishlist: _wishlist,
                        onWishlistToggle: _toggleWishlist,
                      ),
                    ),
                  );
                },
              ),
              if (_wishlist.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      _wishlist.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // 🔍 Search
          IconButton(
            icon: _svgIcon('assets/icons/magnifying-glass.svg'),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
          ),
        ],
      ),

      // 📜 Konten utama
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Hero Banner
            Container(
              height: 500,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/banner.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 🛍️ Grid Produk
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 0.58,
              ),
              itemCount: _popularProducts.length,
              itemBuilder: (context, index) {
                final product = _popularProducts[index];
                final isWishlisted = _wishlist.contains(product);

                return ProductCard(
                  product: product,
                  isWishlisted: isWishlisted,
                  onWishlistToggle: () => _toggleWishlist(product),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 16),

            // Recommended Products Section
            RecommendedProducts(
              allProducts: _popularProducts,
              wishlist: _wishlist,
              onWishlistToggle: _toggleWishlist,
              onProductTap: (product) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(product: product),
                  ),
                );
              },
            ),

            Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300,
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: Text(
                  'See All',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
