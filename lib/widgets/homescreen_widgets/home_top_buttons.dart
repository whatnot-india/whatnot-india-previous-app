// lib/widgets/homescree_widgets/home_top_buttons.dart

import 'package:flutter/material.dart';
import '../../../screens/brand_screens/brand_drawer_screen.dart';
import '../../../screens/category_screens/category_drawer_screen.dart';

class HomeTopButtons extends StatelessWidget {
  const HomeTopButtons({super.key});

  void _showBottomSheet(BuildContext context, Widget child) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.9,
        maxChildSize: 0.95,
        minChildSize: 0.4,
        builder: (_, controller) =>
            Padding(padding: const EdgeInsets.all(8.0), child: child),
      ),
    );
  }

  void _openBrandBottomSheet(BuildContext context) {
    _showBottomSheet(context, const BrandDrawerScreen());
  }

  void _openCategoryBottomSheet(BuildContext context) {
  

  _showBottomSheet(context, const CategoryDrawerScreen());

}


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Categories Button
        Expanded(
          child: GestureDetector(
            onTap: () => _openCategoryBottomSheet(context),
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/categories.png',
                    height: 20,
                    width: 20,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "categories",
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        // Brands Button
        Expanded(
          child: GestureDetector(
            onTap: () => _openBrandBottomSheet(context),
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/diamond.png',
                    height: 20,
                    width: 20,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "brands",
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
