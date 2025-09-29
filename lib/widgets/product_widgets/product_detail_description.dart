import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/product_model.dart';

class ProductDetailDescription extends StatelessWidget {
  final Product product;

  const ProductDetailDescription({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 24),
        const SizedBox(height: 26),

        // 📝 Product Description (bold)
        if (product.description != null && product.description!.isNotEmpty)
          _section(product.description!, sectionType: "description"),

        // 📦 Product Content (normal)
        if (product.productContent != null &&
            product.productContent!.isNotEmpty)
          _section(product.productContent!, sectionType: "productContent"),

        // 📋 Product Details (collapsible)
        if (product.productDetails != null &&
            product.productDetails!.isNotEmpty)
          _ExpandableSection(
            title: "Product Details",
            content: product.productDetails!,
          ),
      ],
    );
  }

  Widget _section(String content, {String? sectionType, String? title}) {
    FontWeight fontWeight;

    if (sectionType == "productContent") {
      fontWeight = FontWeight.normal;
    } else if (sectionType == "description") {
      fontWeight = FontWeight.w700;
    } else {
      fontWeight = FontWeight.normal;
    }

    double fontSize = 15;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null && title.isNotEmpty)
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        if (title != null && title.isNotEmpty) const SizedBox(height: 4),
        Text(
          content,
          style: GoogleFonts.poppins(
            fontSize: fontSize,
            fontWeight: fontWeight,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _ExpandableSection extends StatefulWidget {
  final String title;
  final String content;

  const _ExpandableSection({required this.title, required this.content});

  @override
  State<_ExpandableSection> createState() => _ExpandableSectionState();
}

class _ExpandableSectionState extends State<_ExpandableSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                _isExpanded ? Icons.remove_outlined : Icons.add_outlined,
                size: 20,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        if (_isExpanded)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              widget.content,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.normal,
                height: 1.5,
              ),
            ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}
