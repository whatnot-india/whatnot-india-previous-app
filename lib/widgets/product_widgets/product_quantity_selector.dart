import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductQuantitySelector extends StatelessWidget {
  final int quantity;
  final int maxQuantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const ProductQuantitySelector({
    super.key,
    required this.quantity,
    required this.maxQuantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'QUANTITY',
          style: GoogleFonts.poppins(
            fontSize: 12,
            letterSpacing: 2.1,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFFEDEDED),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // "-" button
              GestureDetector(
                onTap: quantity > 1 ? onRemove : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Icons.remove,
                    size: 24,
                    color: quantity > 1 ? Colors.black : Colors.grey,
                  ),
                ),
              ),

              // Quantity Text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  '$quantity',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // "+" button
              GestureDetector(
                onTap: quantity < maxQuantity ? onAdd : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  child: Icon(
                    Icons.add,
                    size: 24,
                    color: quantity < maxQuantity ? Colors.black : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
