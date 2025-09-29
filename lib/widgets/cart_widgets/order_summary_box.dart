// lib/widgets/cart_widgets/order_summary_box.dart

import 'package:flutter/material.dart';
import '../../controllers/cart_controller.dart';

class OrderSummaryBox extends StatelessWidget {
  final CartController cartCtrl;

  const OrderSummaryBox({super.key, required this.cartCtrl});

  String formatPrice(double price) {
    if (price % 1 == 0) {
      return price.toStringAsFixed(0);
    } else {
      return price.toStringAsFixed(2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Summary',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total price'),
              Text(
                '₹${formatPrice(cartCtrl.getTotalSavings() + cartCtrl.getTotal())}',
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Discount on total price'),
              Text(
                '-₹${formatPrice(cartCtrl.getTotalSavings())}',
                style: const TextStyle(color: Colors.green),
              ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total payable amount',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '₹${formatPrice(cartCtrl.getTotal())}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
