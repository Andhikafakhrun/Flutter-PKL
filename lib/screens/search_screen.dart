import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../providers/product_provider.dart';
import 'product_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  String _selectedCategory = 'All';
  double? _minPrice;
  double? _maxPrice;
  List<String> _selectedSizes = [];
  String _sortBy = 'name';
  bool _ascending = true;

  final List<Product> _wishlist = [];

  List<Product> _allProducts = [];

  List<String> get _categories {
    final categories = {'All'};
    for (final product in _allProducts) {
      categories.addAll(product.categories);
    }
    return categories.toList();
  }

  List<Product> get _filteredProducts {
    final filtered = _allProducts.where((product) {
      final matchesQuery =
          product.name.toLowerCase().contains(_query.toLowerCase()) ||
              product.description.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' ||
          product.categories.contains(_selectedCategory);
      final matchesPrice = (_minPrice == null || product.price >= _minPrice!) &&
          (_maxPrice == null || product.price <= _maxPrice!);
      final matchesSize = _selectedSizes.isEmpty ||
          _selectedSizes.any((size) => product.sizes.contains(size));
      return matchesQuery && matchesCategory && matchesPrice && matchesSize;
    }).toList();

    filtered.sort((a, b) {
      int comparison;
      if (_sortBy == 'name') {
        comparison = a.name.compareTo(b.name);
      } else if (_sortBy == 'price') {
        comparison = a.price.compareTo(b.price);
      } else {
        comparison = 0;
      }
      return _ascending ? comparison : -comparison;
    });

    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();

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

  void _showFilterBottomSheet() {
    double? tempMinPrice = _minPrice;
    double? tempMaxPrice = _maxPrice;
    List<String> tempSelectedSizes = List.from(_selectedSizes);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Filter Products',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Price Range'),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            labelText: 'Min Price',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            tempMinPrice = double.tryParse(value);
                          },
                          controller: TextEditingController(
                            text: tempMinPrice?.toString() ?? '',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            labelText: 'Max Price',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            tempMaxPrice = double.tryParse(value);
                          },
                          controller: TextEditingController(
                            text: tempMaxPrice?.toString() ?? '',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Sizes'),
                  Wrap(
                    spacing: 8,
                    children: ['S', 'M', 'L', 'XL'].map((size) {
                      return FilterChip(
                        label: Text(size),
                        selected: tempSelectedSizes.contains(size),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              tempSelectedSizes.add(size);
                            } else {
                              tempSelectedSizes.remove(size);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              tempMinPrice = null;
                              tempMaxPrice = null;
                              tempSelectedSizes.clear();
                            });
                          },
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            this.setState(() {
                              _minPrice = tempMinPrice;
                              _maxPrice = tempMaxPrice;
                              _selectedSizes = tempSelectedSizes;
                            });
                            Navigator.of(context).pop();
                          },
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showSortBottomSheet() {
    String tempSortBy = _sortBy;
    bool tempAscending = _ascending;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  left: 16,
                  right: 16,
                  top: 16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sort Products',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Sort by'),
                    Column(
                      children: [
                        RadioListTile<String>(
                          title: const Text('Name'),
                          value: 'name',
                          groupValue: tempSortBy,
                          onChanged: (value) {
                            setState(() {
                              tempSortBy = value!;
                            });
                          },
                        ),
                        RadioListTile<String>(
                          title: const Text('Price'),
                          value: 'price',
                          groupValue: tempSortBy,
                          onChanged: (value) {
                            setState(() {
                              tempSortBy = value!;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Order'),
                    Column(
                      children: [
                        RadioListTile<bool>(
                          title: const Text('Ascending'),
                          value: true,
                          groupValue: tempAscending,
                          onChanged: (value) {
                            setState(() {
                              tempAscending = value!;
                            });
                          },
                        ),
                        RadioListTile<bool>(
                          title: const Text('Descending'),
                          value: false,
                          groupValue: tempAscending,
                          onChanged: (value) {
                            setState(() {
                              tempAscending = value!;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                tempSortBy = 'name';
                                tempAscending = true;
                              });
                            },
                            child: const Text('Reset'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              this.setState(() {
                                _sortBy = tempSortBy;
                                _ascending = tempAscending;
                              });
                              Navigator.of(context).pop();
                            },
                            child: const Text('Apply'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productProvider, child) {
        _allProducts = productProvider.products;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            centerTitle: true,

            // 🏷️ Logo SVG
            title: SvgPicture.asset(
              'assets/icons/logo.svg',
              height: 100,
              colorFilter: const ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
          ),

          // 📜 Konten utama

          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🖼️ Hero Banner (placeholder for search screen, maybe remove or adjust)

                // Container(

                //   height: 500,

                //   width: double.infinity,

                //   decoration: const BoxDecoration(

                //     image: DecorationImage(

                //       image: AssetImage('assets/images/banner.png'),

                //       fit: BoxFit.cover,

                //     ),

                //   ),

                // ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: _searchController,
                        style: const TextStyle(
                          color: Colors.black, // teks input abu muda
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search products...',

                          hintStyle: const TextStyle(
                            color: Colors.grey, // warna hint abu muda
                          ),

                          prefixIcon: const Icon(Icons.search),

                          prefixIconColor: Colors.grey, // warna ikon search abu

                          suffixIconColor: Colors.grey, // warna ikon clear abu

                          suffixIcon: _query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    setState(() {
                                      _searchController.clear();

                                      _query = '';
                                    });
                                  },
                                )
                              : null,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(22),
                            borderSide: const BorderSide(
                              color: Colors.grey, // border abu default
                            ),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(22),
                            borderSide: const BorderSide(
                              color: Colors.grey, // border abu saat tidak fokus
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(22),
                            borderSide: const BorderSide(
                              color: Colors.grey, // border abu saat fokus

                              width: 1.5,
                            ),
                          ),

                          filled: true,

                          fillColor: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest
                              .withOpacity(0.3),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _query = value;
                          });
                        },
                      ),

                      const SizedBox(height: 16),

                      // 📂 Category Tabs
                      Container(
                        height: 50,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          itemCount: _categories.length,
                          itemBuilder: (context, index) {
                            final category = _categories[index];
                            final isSelected = category == _selectedCategory;
                            return Container(
                              margin: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(category),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedCategory = category;
                                  });
                                },
                                backgroundColor: Colors.grey.shade200,
                                selectedColor: Colors.black87,
                                checkmarkColor: Colors.white,
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _showFilterBottomSheet,
                              icon: const Icon(Icons.tune, color: Colors.grey),
                              label: const Text('Filter',
                                  style: TextStyle(color: Colors.grey)),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.grey),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _showSortBottomSheet,
                              icon: const Icon(Icons.sort, color: Colors.grey),
                              label: const Text('Urutan',
                                  style: TextStyle(color: Colors.grey)),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.grey),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // 🛍️ Grid Produk

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.58,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];

                    final isWishlisted = _wishlist.contains(product);

                    return ProductCard(
                      product: product,
                      isWishlisted: isWishlisted,
                      onWishlistToggle: () => _toggleWishlist(product),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 16),

                if (_filteredProducts.isEmpty)
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No products found',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try adjusting your search or filters',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
