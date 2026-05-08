import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/product.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import '../widgets/similar_products.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? selectedSize;
  int quantity = 1;
  int currentImageIndex = 0;

  final PageController _pageController = PageController();

  final formatRupiah =
      NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0);

  final Map<String, int> stockPerSize = {
    'S': 10,
    'M': 5,
    'L': 2,
  };

  int get currentStock =>
      selectedSize == null ? 0 : stockPerSize[selectedSize] ?? 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final images = widget.product.images.isNotEmpty
        ? widget.product.images
        : [widget.product.imageUrl];

    return Scaffold(
      backgroundColor: colors.surface,

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: colors.surface,
        centerTitle: true,
        title: SvgPicture.asset(
          'assets/icons/logo.svg',
          height: 100,
          colorFilter: ColorFilter.mode(colors.onSurface, BlendMode.srcIn),
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- IMAGE ----------
            AspectRatio(
              aspectRatio: 1,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => currentImageIndex = i),
                itemCount: images.length,
                itemBuilder: (_, index) {
                  return Hero(
                    tag: widget.product.id,
                    child: Image(
                      image: images[index].startsWith('http')
                          ? NetworkImage(images[index])
                          : AssetImage(images[index]) as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),

            // ---------- CONTENT ----------
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAME
                  Text(
                    widget.product.name,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // PRICE
                  Text(
                    formatRupiah.format(widget.product.price),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // SIZE
                  Text(
                    'Ukuran',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 10,
                    children: stockPerSize.keys.map((size) {
                      final selected = selectedSize == size;
                      final out = stockPerSize[size] == 0;

                      return ChoiceChip(
                        label: Text(size),
                        selected: selected,
                        onSelected: out
                            ? null
                            : (_) => setState(() {
                                  selectedSize = size;
                                  quantity = 1;
                                }),
                        selectedColor: colors.primary.withOpacity(0.12),
                        backgroundColor: colors.surfaceVariant,
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: selected
                                ? colors.primary
                                : colors.outline.withOpacity(0.3),
                          ),
                        ),
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: selected ? colors.primary : colors.onSurface,
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  // STOCK
                  if (selectedSize != null)
                    Text(
                      'Stok tersedia: $currentStock',
                      style: TextStyle(
                        color: currentStock > 0 ? Colors.green : Colors.red,
                      ),
                    ),

                  const SizedBox(height: 28),

                  // QUANTITY
                  Text(
                    'Jumlah',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      _QtyButton(
                        icon: Icons.remove,
                        enabled: quantity > 1,
                        onTap: () => setState(() => quantity--),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          quantity.toString(),
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      _QtyButton(
                        icon: Icons.add,
                        enabled:
                            selectedSize != null && quantity < currentStock,
                        onTap: () => setState(() => quantity++),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // DESCRIPTION
                  Text(
                    'Deskripsi',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product.description.isNotEmpty
                        ? widget.product.description
                        : 'Tidak ada deskripsi produk.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.onSurface.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            // SIMILAR PRODUCTS
            Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                return SimilarProducts(
                  currentProduct: widget.product,
                  allProducts: productProvider.products,
                  onProductTap: (product) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      // ================= BOTTOM CTA =================
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () {
                  if (selectedSize == null) return;
                  Provider.of<CartProvider>(context, listen: false)
                      .addItem(widget.product, selectedSize!, quantity);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: selectedSize == null
                      ? null
                      : () {
                          final item = CartItem(
                            product: widget.product,
                            selectedSize: selectedSize!,
                            quantity: quantity,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutScreen(
                                cartItems: [item],
                                totalAmount: item.totalPrice,
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Quantity Button =====
class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: enabled
              ? colors.surfaceVariant
              : colors.surfaceVariant.withOpacity(0.4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
