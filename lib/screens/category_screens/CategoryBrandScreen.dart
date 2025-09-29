import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/brand_model.dart';
import '../../utils/constants.dart';
import '../products_screens/product_screen.dart';

class CategoryBrandScreen extends StatefulWidget {
  final String category;
  final String categoryId;

  const CategoryBrandScreen({
    super.key,
    required this.category,
    required this.categoryId,
  });

  @override
  State<CategoryBrandScreen> createState() => _CategoryBrandScreenState();
}

class _CategoryBrandScreenState extends State<CategoryBrandScreen> {
  List<BrandModel> _brands = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBrandsByCategory();
  }

  Future<void> fetchBrandsByCategory() async {
    try {
      final url = '$baseApiUrl/categories/${widget.categoryId}/brands-with-products';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        final brands = data.map((e) => BrandModel.fromJson(e)).toList();

        setState(() {
          _brands = brands.cast<BrandModel>();
          _isLoading = false;
        });
      } else {
        throw Exception('Error fetching brands: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ $e');
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load brands')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _brands.isEmpty
              ? const Center(child: Text('No brands found in this category'))
              : ListView.builder(
                  itemCount: _brands.length,
                  itemBuilder: (context, index) {
                    final brand = _brands[index];
                    return ListTile(
                      title: Text(brand.name, style: const TextStyle(color: Colors.black)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductScreen(
                              brandId: brand.id,
                              brandName: brand.name,
                              categoryId: widget.categoryId,
                              categoryName: widget.category,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
