// lib/widgets/brand_container.dart

import 'package:flutter/material.dart';

class BrandContainer extends StatelessWidget {
  final List<String> brands;
  final Function(String) onBrandTap;

  const BrandContainer({
    super.key,
    required this.brands,
    required this.onBrandTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Text("Brands", style: TextStyle(fontWeight: FontWeight.bold)),
            ...brands.map(
              (brand) =>
                  ListTile(title: Text(brand), onTap: () => onBrandTap(brand)),
            ),
          ],
        ),
      ),
    );
  }
}
