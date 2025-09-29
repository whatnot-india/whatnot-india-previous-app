import 'package:flutter/material.dart';
import '../../models/address_model.dart';
import '../../models/product_model.dart';

class PaymentBottomSheet extends StatefulWidget {
  final AddressModel address;
  final Product product;
  final int quantity;
  final double totalPrice;
  final VoidCallback onPay;

  const PaymentBottomSheet({
    super.key,
    required this.address,
    required this.product,
    required this.quantity,
    required this.totalPrice,
    required this.onPay,
  });

  @override
  State<PaymentBottomSheet> createState() => _PaymentBottomSheetState();
}

class _PaymentBottomSheetState extends State<PaymentBottomSheet> {
  bool _showFullAddress = false;

  @override
  Widget build(BuildContext context) {
    final address = widget.address;
    final product = widget.product;

    final originalPrice = product.originalPrice;
    final offerPrice = product.offerPrice ?? originalPrice;
    final savedAmount = originalPrice - offerPrice;

    final fullAddress =
        "${address.addressLine}, ${address.city}, ${address.state} - ${address.postalCode}";

    final shortAddress = fullAddress.split(' ').take(2).join(' ') + '...';

    return SafeArea(
      child: FractionallySizedBox(
        heightFactor: 0.7,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // Address Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _showFullAddress = !_showFullAddress;
                    });
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Delivering to",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              _showFullAddress ? fullAddress : shortAddress,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white70,
                            size: 12,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 2),

              // MRP Section
             Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(0),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Bag icon + MRP beside each other
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            size: 24,
            color: Colors.black54,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "MRP",
                style: TextStyle(color: Colors.black54, fontSize: 10),
              ),
              Text(
                "₹${originalPrice.toStringAsFixed(0)}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),

      const SizedBox(height: 8),

      // Line + percent icon + saved text on same line
     Row(
  crossAxisAlignment: CrossAxisAlignment.start, // start aligns the top edges
  children: [
    // Vertical line + percentage icon
    Column(
      children: [
        Container(
          width: 1,
          height: 16,
          color: Colors.grey.shade400,
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.green, width: 1.5),
          ),
          child: const Icon(
            Icons.percent,
            color: Colors.green,
            size: 12,
          ),
        ),
      ],
    ),
    const SizedBox(width: 8),
    // Saved content aligned slightly lower
    Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 22), // 👈 shift down slightly
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "saved ₹${savedAmount.toStringAsFixed(0)}",
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.arrow_forward_ios,
              size: 10,
              color: Colors.green,
            ),
            const SizedBox(width: 4),
            const Expanded(
              child: Text(
                "using CRED member privileges",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 10,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    ),
  ],
)

    ],
  ),
),


              const SizedBox(height: 10),

              // Recommended Methods Section
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 150),
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(2),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Recommended Methods",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(color: Colors.black),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Radio(
                              value: true,
                              groupValue: true,
                              onChanged: (value) {},
                            ),
                            const Text("Razorpay"),
                          ],
                        ),
                        const SizedBox(height: 50),
                        const Divider(color: Colors.grey, thickness: 1),
                        const SizedBox(height: 4),
                        // Total price area with MRP & saved
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "₹${originalPrice.toStringAsFixed(0)}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Row(
                                    children: [
                                      Text(
                                        "₹${widget.totalPrice.toStringAsFixed(0)}",
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.arrow_forward_ios,
                                        size: 12,
                                        color: Colors.black54,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: widget.onPay,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                              ),
                              child: const Text(
                                "Pay Instantly",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
