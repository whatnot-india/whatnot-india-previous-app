// lib/screens/category_drawer_screen.dart

import 'package:flutter/material.dart';

import '../../controllers/category_controller.dart';
import '../../models/category_model.dart';

import 'CategoryBrandScreen.dart';
import '../../widgets/brand_widgets/brand_search_field.dart';

class CategoryDrawerScreen extends StatefulWidget {
  const CategoryDrawerScreen({super.key,  this.brand});
  final String? brand;

  @override
  State<CategoryDrawerScreen> createState() => _CategoryDrawerScreenState();
}

class _CategoryDrawerScreenState extends State<CategoryDrawerScreen> {
  List<CategoryModel> _allCategories = [];
  List<CategoryModel> _filteredCategories = [];
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
  try {
    final categories = widget.brand == null
    ? await CategoryService.fetchCategories()
    : await CategoryService.fetchCategoriesByBrand(widget.brand!);


    // ✅ Filter unique categories by name
    final Set<String> seenNames = {};
    final List<CategoryModel> uniqueCategories = [];

    for (var category in categories) {
      if (!seenNames.contains(category.name.toLowerCase())) {
        seenNames.add(category.name.toLowerCase());
        uniqueCategories.add(category);
      }
    }

    // ✅ Sort alphabetically
    uniqueCategories.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );

    setState(() {
      _allCategories = uniqueCategories;
      _filteredCategories = uniqueCategories;
      _isLoading = false;
    });
  } catch (e) {
    setState(() {
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Error fetching categories')),
    );
  }
}


  void _filterCategories(String query) {
    setState(() {
      _filteredCategories = _allCategories
          .where(
            (category) =>
                category.name.toLowerCase().contains(query.toLowerCase()),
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
                const Expanded(
                  child: Text(
                    "categories",
                    style: TextStyle(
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
            onChanged: _filterCategories,
            hintText: 'search categories',
          ),

          // Loading or List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredCategories.isEmpty
                ? const Center(
                    child: Text(
                      'No categories found',
                      style: TextStyle(color: Colors.black),
                    ),
                  )
                : ListView.separated(
                    itemCount: _filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = _filteredCategories[index];
                      return ListTile(
                        // leading: CircleAvatar(
                        //   backgroundImage: NetworkImage(category.image),
                        // ),
                        title: Text(
                          category.name,
                          style: TextStyle(color: Colors.black),
                        ),
                        // subtitle: Text(
                        //   category.brandName,
                        //   style: TextStyle(color: Colors.black),
                        // ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: Colors.black,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CategoryBrandScreen(
                                categoryId: category
                                    .id, // Make sure CategoryModel has `id`
                                category: category.name,
                              ),
                            ),
                          );
                        },
                      );
                    },
                    separatorBuilder: (context, index) => const Divider(
                      height: 0.5,
                      thickness: 1,
                      indent: 16,
                      endIndent: 16,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
