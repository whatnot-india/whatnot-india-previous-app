import 'package:flutter/material.dart';

import '../../models/brand_model.dart';
import '../../controllers/brand_controller.dart';

import '../../widgets/brand_widgets/brand_search_field.dart';
import '../products_screens/product_screen.dart';

class BrandDrawerScreen extends StatefulWidget {
  const BrandDrawerScreen({super.key});

  @override
  State<BrandDrawerScreen> createState() => _BrandDrawerScreenState();
}

class _BrandDrawerScreenState extends State<BrandDrawerScreen> {
  final TextEditingController _searchController = TextEditingController();
  final BrandController _brandController = BrandController();
  List<BrandModel> _allBrands = [];
  List<BrandModel> _filteredBrands = [];

  @override
  void initState() {
    super.initState();
    _loadBrands();
  }

  void _loadBrands() async {
    try {
      final brands = await _brandController.fetchBrands();

      // ✅ Sort alphabetically by brand name
      brands.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );

      setState(() {
        _allBrands = brands;
        _filteredBrands = brands;
      });
    } catch (e) {
      // Handle error (optional: show snackbar or log)
      debugPrint("Error loading brands: $e");
    }
  }

  void _filterBrands(String query) {
    setState(() {
      _filteredBrands = _allBrands
          .where(
            (brand) => brand.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "brands",
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  color: Colors.black,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Search Field
          BrandSearchField(
            controller: _searchController,
            onChanged: _filterBrands,
            hintText: 'search for a brand here',
          ),

          // Brand List
          Expanded(
            child: _filteredBrands.isEmpty
                ? const Center(
                    child: Text(
                      'No brands found',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredBrands.length,
                    itemBuilder: (context, index) {
                      final brand = _filteredBrands[index];

                      return Column(
                        children: [
                          ListTile(
                            // leading: Image.network(
                            // brand.image,
                            // width: 40,
                            // height: 40,
                            // errorBuilder: (context, error, stackTrace) =>
                            // const Icon(Icons.image_not_supported),
                            // ),
                            title: Text(brand.name),
                            textColor: Colors.black,
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 12,
                              color: Colors.black,
                            ),
                            onTap: () {
                              // Navigate to brand product screen
                              print('Selected brand ID: ${brand.id}');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProductScreen(
                                    brandId: brand.id,
                                    brandName: brand.name,
                                  ),
                                  // or pass full brand model: brand: brand,
                                ),
                              );
                            },
                          ),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            indent: 16,
                            endIndent: 20,
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
