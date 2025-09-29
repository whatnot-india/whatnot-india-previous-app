import 'package:flutter/material.dart';
import '../../controllers/category_controller.dart';
import '../../models/category_model.dart';
import '../../models/product_model.dart';
import '../../controllers/product_service.dart';
import '../../widgets/buttons/sort_filter_button.dart';
import '../../widgets/product_widgets/product_card.dart';
import '../../widgets/sort_and_filter/sort_filter_bottom_sheet.dart';

class ProductScreen extends StatefulWidget {
  final String brandId;
  final String brandName;
  final String? categoryId; // ✅ Add this
  final String? categoryName;
  
  const ProductScreen({
    super.key,
    required this.brandId,
    required this.brandName,
    this.categoryId, // ✅ Add this
    this.categoryName,
  });

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> _products = [];
  List<CategoryModel> _categories = [];
  bool _isLoading = false;
  bool _isCategoryLoading = true;

  String? _selectedCategoryId;
  String? _selectedSortOption;


  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await CategoryService.fetchCategoriesByBrand(
        widget.brandId,
      );
      setState(() {
        _categories = categories;
        _isCategoryLoading = false;
      });

      // Auto-load first category’s products if you want
      if (categories.isNotEmpty) {
        _loadProductsByCategory(categories[0].id);
      }
    } catch (e) {
      debugPrint("Failed to load categories: $e");
      setState(() => _isCategoryLoading = false);
    }
  }

  Future<void> _loadProductsByCategory(String categoryId) async {
    setState(() {
      _isLoading = true;
      _selectedCategoryId = categoryId;
    });

    try {
      final products = await ProductService().fetchProductsByCategory(
        categoryId,
      );
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Failed to load products: $e");
      setState(() => _isLoading = false);
    }
  }

  void _onSortFilterPressed() {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => SortFilterBottomSheet(
      selectedSortOption: _selectedSortOption,
      onApply: (selectedSort) {
        setState(() {
          _selectedSortOption = selectedSort;
        });
        _applySorting(); // Apply sorting based on selection
      },
    ),
  );
}

void _applySorting() {
  if (_selectedSortOption == null || _products.isEmpty) return;

  setState(() {
    switch (_selectedSortOption) {
      case 'Price High to Low':
        _products.sort((a, b) {
          final aPrice = a.offerPrice ?? a.originalPrice;
          final bPrice = b.offerPrice ?? b.originalPrice;
          return bPrice.compareTo(aPrice);
        });
        break;
      case 'Price Low to High':
        _products.sort((a, b) {
          final aPrice = a.offerPrice ?? a.originalPrice;
          final bPrice = b.offerPrice ?? b.originalPrice;
          return aPrice.compareTo(bPrice);
        });
        break;
      case 'Relevance':
        // No sorting applied
        break;
    }
  });
}



  Widget _buildCategoryList() {
    return Column(
      children: [
        // 🔹 Brand Image
        if (_categories.isNotEmpty)
          Center(
            child: Image.network(
              _categories.first.brandImage,
              height: 60,
              errorBuilder: (_, __, ___) => const Icon(Icons.image),
            ),
          ),
        const SizedBox(height: 10),

        // 🔹 Category Chips
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = category.id == _selectedCategoryId;

              return GestureDetector(
                onTap: () => _loadProductsByCategory(category.id),
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.black : const Color(0xFFF4F8FA),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFF4F8FA)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.brandName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _isCategoryLoading
              ? const SizedBox(
                  height: 100,
                  child: Center(child: CircularProgressIndicator()),
                )
              : _buildCategoryList(),
          const SizedBox(height: 20),

          // 🔹 Product Grid
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _products.isEmpty
                ? const Center(child: Text('No products found.'))
                : GridView.builder(
                    padding: const EdgeInsets.only(
                      left: 30,
                      right: 15,
                      top: 12,
                      bottom: 80,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.55,
                        ),
                    itemCount: _products.length,
                    itemBuilder: (context, index) {
                      final product = _products[index];
                      return ProductCard(product: product);
                    },
                  ),
          ),

          // 🔹 Sort & Filter Button
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SortFilterButton(onPressed: _onSortFilterPressed),
          ),
        ],
      ),
    );
  }
}
