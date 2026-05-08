import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import 'product_card.dart';

class SimilarProducts extends StatelessWidget {
  final Product currentProduct;
  final List<Product> allProducts;
  final Function(Product) onProductTap;

  const SimilarProducts({
    super.key,
    required this.currentProduct,
    required this.allProducts,
    required this.onProductTap,
  });

  List<Product> get _similarProducts {
    // Get products from same categories, excluding current product
    final similar = allProducts
        .where((product) =>
            product.id != currentProduct.id &&
            product.categories.any(
                (category) => currentProduct.categories.contains(category)))
        .toList();

    // If not enough similar products, add products with same tags
    if (similar.length < 4) {
      final tagSimilar = allProducts
          .where((product) =>
              product.id != currentProduct.id &&
              !similar.contains(product) &&
              product.tags.any((tag) => currentProduct.tags.contains(tag)))
          .take(4 - similar.length);
      similar.addAll(tagSimilar);
    }

    // If still not enough, add random products
    if (similar.length < 4) {
      final remaining = allProducts
          .where((product) =>
              product.id != currentProduct.id && !similar.contains(product))
          .take(4 - similar.length);
      similar.addAll(remaining);
    }

    return similar.take(4).toList();
  }

  @override
  Widget build(BuildContext context) {
    final similarProducts = _similarProducts;

    if (similarProducts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Produk Serupa',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Horizontal List of Similar Products
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: similarProducts.length,
              itemBuilder: (context, index) {
                final product = similarProducts[index];

                return Container(
                  width: 180,
                  margin: const EdgeInsets.only(right: 12),
                  child: ProductCard(
                    product: product,
                    isWishlisted:
                        false, // For simplicity, not handling wishlist here
                    onWishlistToggle: () {}, // No-op for now
                    onTap: () => onProductTap(product),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
