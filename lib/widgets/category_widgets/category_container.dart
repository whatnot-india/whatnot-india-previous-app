// lib/widgets/category_container.dart

import 'package:flutter/material.dart';

class CategoryContainer extends StatelessWidget {
  final List<String> categories;

  const CategoryContainer({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Text(
              "Categories",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...categories.map((cat) => ListTile(title: Text(cat))).toList(),
          ],
        ),
      ),
    );
  }
}
