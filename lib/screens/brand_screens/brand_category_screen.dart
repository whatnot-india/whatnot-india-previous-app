import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import '../../utils/constants.dart';
import '../../widgets/category_widgets/category_selector.dart';
import '../../widgets/product_widgets/product_grid.dart';
import '../../models/category_model.dart';
// import '../data/dummy_data1.dart'; // still used for products
import '../../data/dummy_data.dart'; // still used for fallback

class BrandCategoryScreen extends StatefulWidget {
  final String brand;
  final String brandId;

  const BrandCategoryScreen({
    super.key,
    required this.brand,
    required this.brandId,
  });

  @override
  State<BrandCategoryScreen> createState() => _BrandCategoryScreenState();
}

class _BrandCategoryScreenState extends State<BrandCategoryScreen> {
  List<CategoryModel> categories = [];
  String? selectedCategory;
  String selectedSort = 'None';
  String brandImageUrl = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategoriesFromBackend();
  }

  Future<void> loadCategoriesFromBackend() async {
    try {
      final uri = Uri.parse('$baseApiUrl/categories/${widget.brandId}');

      print('🔍 Fetching categories from $uri');

      final resp = await http.get(uri);
      print('👉 Status: ${resp.statusCode}');
      print('👉 Body: ${resp.body}');

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as List;
        final fetched = data.map((e) => CategoryModel.fromJson(e)).toList();

        setState(() {
          categories = fetched;
          selectedCategory = fetched.isNotEmpty ? fetched.first.name : null;
          brandImageUrl = fetched.isNotEmpty ? fetched.first.brandImage : '';
          _isLoading = false;
        });
      } else {
        throw Exception('Server responded ${resp.statusCode}');
      }
    } catch (e, st) {
      print('❌ Error loading categories: $e');
      print(st);
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to load categories")));
    }
  }

  int extractPrice(String? priceStr) {
    if (priceStr == null) return 0;
    final cleaned = priceStr.replaceAll(RegExp(r'[^\d]'), '');
    return int.tryParse(cleaned) ?? 0;
  }

  List<Map<String, String>> getSortedProducts() {
    final List<Map<String, String>> products = selectedCategory != null
        ? List<Map<String, String>>.from(
            categoryProducts['${widget.brand}|$selectedCategory'] ?? [],
          )
        : [];

    if (selectedSort == 'Low to High') {
      products.sort(
        (a, b) => extractPrice(a['price']).compareTo(extractPrice(b['price'])),
      );
    } else if (selectedSort == 'High to Low') {
      products.sort(
        (a, b) => extractPrice(b['price']).compareTo(extractPrice(a['price'])),
      );
    }

    return products;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.brand),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 12),
          if (brandImageUrl.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Image.network(
                brandImageUrl,
                height: 80,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported),
              ),
            ),
          const SizedBox(height: 12),
          CategorySelector(
            categories: categories
                .map((cat) => {'name': cat.name})
                .toList(), // required for CategorySelector
            selectedCategory: selectedCategory,
            onCategorySelected: (category) {
              setState(() {
                selectedCategory = category;
              });
            },
          ),
          const Divider(height: 0),

          // Sort Dropdown
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.filter_list, color: Colors.black),
                    const SizedBox(width: 8),
                    DropdownButton<String>(
                      dropdownColor: Colors.white,
                      value: selectedSort,
                      underline: const SizedBox(),
                      iconEnabledColor: Colors.black,
                      items: const [
                        DropdownMenuItem(
                          value: 'None',
                          child: Text(
                            'None',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'Low to High',
                          child: Text(
                            'Price: Low to High',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'High to Low',
                          child: Text(
                            'Price: High to Low',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedSort = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Product Grid
          Expanded(child: ProductGrid(products: getSortedProducts())),
        ],
      ),
    );
  }
}
