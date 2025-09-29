import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/product_model.dart';
import '../../screens/products_screens/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  String formatPrice(double price) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0, // 🔹 Remove decimals
    );
    return formatter.format(price);
  }

  int _getDiscount(double original, double offer) {
    return ((1 - (offer / original)) * 100).round();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // ✅ Navigate to detail screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Flexible image area
            Expanded(
  child: ClipRRect(
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(12),
    ),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border( bottom: BorderSide(color: Colors.grey, width: 1),),
      ),
      width: double.infinity,
      child: product.images.isNotEmpty
        ? Image.network(
            product.images[0],
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
              const Icon(Icons.image_not_supported),
          )
        : const Center(child: Icon(Icons.image_not_supported)),
    ),
  ),
),


            // ✅ Product details
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand
                  Text(
                    product.brand?.name ?? "Unknown",
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Product title
                  Text(
                    product.productTitle ?? product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Price and discount
                  Row(
                    children: [
                      // Offer Price or Original Price
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            product.offerPrice != null
                                ? formatPrice(product.offerPrice!)
                                : formatPrice(product.originalPrice),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11, // 🔹 slightly smaller
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),

                      // Original Price (if offerPrice exists)
                      if (product.offerPrice != null)
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              formatPrice(product.originalPrice),
                              style: const TextStyle(
                                fontSize: 10, // 🔹 slightly smaller
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(width: 6),

                      // Discount % (if offerPrice exists)
                      if (product.offerPrice != null)
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '${_getDiscount(product.originalPrice, product.offerPrice!)}% off',
                              style: const TextStyle(
                                fontSize: 10, // 🔹 slightly smaller
                                color: Colors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
