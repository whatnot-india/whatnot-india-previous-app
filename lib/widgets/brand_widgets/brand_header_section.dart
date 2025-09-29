import 'package:flutter/material.dart';

import '../../controllers/category_controller.dart';
import '../../models/category_model.dart';

class BrandHeaderSection extends StatelessWidget {
  final String brandId;
  final Function(String categoryId) onCategoryTap; // 👈 Add this callback

  const BrandHeaderSection({
    super.key,
    required this.brandId,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
      future: CategoryService.fetchCategoriesByBrand(brandId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError ||
            !snapshot.hasData ||
            snapshot.data!.isEmpty) {
          return const SizedBox(
            height: 100,
            child: Center(child: Text('No categories found')),
          );
        }

        final brandImage = snapshot.data!.first.brandImage;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Brand Image
            Center(
              child: Image.network(
                brandImage,
                height: 60,
                errorBuilder: (_, __, ___) => const Icon(Icons.image),
              ),
            ),
            const SizedBox(height: 10),

            // 🔹 Category Name List in Rectangle Boxes
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final category = snapshot.data![index];
                  return GestureDetector(
                    onTap: () => onCategoryTap(category.id), // 👈 Handle tap
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F8FA),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFF4F8FA)),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        category.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
