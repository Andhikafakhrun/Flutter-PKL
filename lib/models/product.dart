import '../models/review.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> images;
  final List<String> categories;
  final int stock;
  final List<String> sizes;
  final String? modelPath; // For AR try-on
  final List<String> tags; // For recommendations

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.images,
    required this.categories,
    required this.stock,
    required this.sizes,
    this.modelPath,
    this.tags = const [],
  });
}
