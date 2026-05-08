import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import 'product_card.dart';

class RecommendedProducts extends StatelessWidget {
  final List<Product> allProducts;
  final List<Product> wishlist;
  final Function(Product) onWishlistToggle;
  final Function(Product) onProductTap;

  const RecommendedProducts({
    super.key,
    required this.allProducts,
    required this.wishlist,
    required this.onWishlistToggle,
    required this.onProductTap,
  });

  List<Product> get _recommendedProducts {
    if (wishlist.isEmpty) {
      // If no wishlist, show first 4 products
      return allProducts.take(4).toList();
    }

    // Get categories from wishlist items
    final wishlistCategories = <String>{};
    for (final product in wishlist) {
      wishlistCategories.addAll(product.categories);
    }

    // Recommend products from same categories, excluding already wishlisted items
    final recommended = allProducts
        .where((product) =>
            !wishlist.contains(product) &&
            product.categories
                .any((category) => wishlistCategories.contains(category)))
        .toList();

    // If not enough recommendations, add some popular products
    if (recommended.length < 4) {
      final remaining = allProducts
          .where((product) =>
              !wishlist.contains(product) && !recommended.contains(product))
          .take(4 - recommended.length);
      recommended.addAll(remaining);
    }

    return recommended.take(4).toList();
  }

  @override
  Widget build(BuildContext context) {
    final recommendations = _recommendedProducts;

    if (recommendations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Recommended for You',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Horizontal List of Recommended Products
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: recommendations.length,
              itemBuilder: (context, index) {
                final product = recommendations[index];
                final isWishlisted = wishlist.contains(product);

                return Container(
                  width: 180,
                  margin: const EdgeInsets.only(right: 12),
                  child: ProductCard(
                    product: product,
                    isWishlisted: isWishlisted,
                    onWishlistToggle: () => onWishlistToggle(product),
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
