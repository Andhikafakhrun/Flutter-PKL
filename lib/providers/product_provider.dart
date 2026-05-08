import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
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

Jika terdapat kekeliriruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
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
      tags: ['t-shirt', 'black', 'classic', 'heavyweight'],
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

Jika terdapat kekeliriruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
Chat admin untuk penanganan lebih lanjut
*syarat dan ketentuan berlaku

Catatan :
Kami berusaha semaksimal mungkin untuk memastikan foto kami senyata mungkin, namun harap dipahami bahwa warna sebenarnya mungkin sedikit berbeda. Hal ini disebabkan monitor menampilkan warna secara berbeda dan setiap orang dapat melihat warna tersebut secara berbeda.
.''',
      price: 160000,
      imageUrl: 'assets/images/fitted-tees2.jpg',
      images: [
        'assets/images/fitted-tees2.jpg',
        'assets/images/model2.jpg',
        'assets/images/ukuran.jpg',
      ],
      categories: ['Clothing', 'Apparel'],
      stock: 3,
      sizes: ['S', 'M', 'L', 'XL'],
      tags: ['t-shirt', 'white', 'classic', 'heavyweight'],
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

Jika terdapat kekeliriruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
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
      tags: ['jersey', 'navy', 'leather', 'concept'],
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

Jika terdapat kekeliriruan dalam pemilihan size, pembeli diperkenankan untuk tukar size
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
      tags: ['shirt', 'plaid', 'long-sleeve', 'concept'],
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

  List<Product> get products => _products;

  Product? getProductById(String id) {
    return _products.where((product) => product.id == id).firstOrNull;
  }

  List<Product> getProductsByCategory(String category) {
    return _products
        .where((product) => product.categories.contains(category))
        .toList();
  }

  List<Product> getSimilarProducts(Product product, {int limit = 4}) {
    // Get products from same categories, excluding current product
    final similar = _products
        .where((p) =>
            p.id != product.id &&
            p.categories
                .any((category) => product.categories.contains(category)))
        .toList();

    // If not enough similar products, add products with same tags
    if (similar.length < limit) {
      final tagSimilar = _products
          .where((p) =>
              p.id != product.id &&
              !similar.contains(p) &&
              p.tags.any((tag) => product.tags.contains(tag)))
          .take(limit - similar.length);
      similar.addAll(tagSimilar);
    }

    // If still not enough, add random products
    if (similar.length < limit) {
      final remaining = _products
          .where((p) => p.id != product.id && !similar.contains(p))
          .take(limit - similar.length);
      similar.addAll(remaining);
    }

    return similar.take(limit).toList();
  }
}
