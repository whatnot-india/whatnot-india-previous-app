import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/product_model.dart';
import '../../widgets/product_widgets/product_detail_description.dart';
import '../../widgets/product_widgets/product_image_carousel.dart';
import '../../widgets/product_widgets/product_quantity_selector.dart';

class ProductDetailContent extends StatefulWidget {
  final Product product;
  final Function(int) onQuantityChanged;

  const ProductDetailContent({
    super.key,
    required this.product,
    required this.onQuantityChanged,
  });

  @override
  State<ProductDetailContent> createState() => _ProductDetailContentState();
}

class _ProductDetailContentState extends State<ProductDetailContent> {
  int _quantity = 1;

  int _calculateDiscount(num originalPrice, num offerPrice) {
    final discount = ((originalPrice - offerPrice) / originalPrice) * 100;
    return discount.round();
  }

  void _updateQuantity(int newQuantity) {
    if (newQuantity > 0 && newQuantity <= (widget.product.quantity ?? 1)) {
      setState(() {
        _quantity = newQuantity;
      });
      widget.onQuantityChanged(_quantity); // Notify parent!
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final maxQuantity = product.quantity ?? 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductImageCarousel(images: product.images),
        const SizedBox(height: 16),
        Text(
          product.brand?.name.toUpperCase() ?? "UNKNOWN",
          style: TextStyle(fontFamily: 'Gilroy'),
        ),
        const SizedBox(height: 16),
        Text(
          product.productTitle ?? product.name,
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              '₹${product.offerPrice?.toStringAsFixed(0) ?? product.originalPrice.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 10),
            if (product.offerPrice != null)
              Text(
                '₹${product.originalPrice.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            const SizedBox(width: 10),
            if (product.offerPrice != null)
              Text(
                '${_calculateDiscount(product.originalPrice, product.offerPrice!)}% OFF',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        ProductQuantitySelector(
          quantity: _quantity,
          maxQuantity: maxQuantity,
          onAdd: () => _updateQuantity(_quantity + 1),
          onRemove: () => _updateQuantity(_quantity - 1),
        ),
        const SizedBox(height: 26),
        ProductDetailDescription(product: product),
      ],
    );
  }
}
