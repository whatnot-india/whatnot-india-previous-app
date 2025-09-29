import 'package:flutter/material.dart';
import '../../models/address_model.dart';

class PaymentMethodBottomSheet extends StatefulWidget {
  final double amount; // This is the offer price
  final double savings; // ✅ new
  final AddressModel selectedAddress;

  const PaymentMethodBottomSheet({
    super.key,
    required this.amount,
    required this.savings, // ✅ new
    required this.selectedAddress,
  });

  @override
  State<PaymentMethodBottomSheet> createState() =>
      _PaymentMethodBottomSheetState();
}

class _PaymentMethodBottomSheetState extends State<PaymentMethodBottomSheet> {
  String selectedMethod = 'PhonePe';

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'title': 'PhonePe',
      'subtitle': 'UPI',
      'icon': Icons.account_balance_wallet_outlined,
      'color': Colors.deepPurple,
    },
    {
      'title': 'Google Pay',
      'subtitle': 'UPI',
      'icon': Icons.account_balance_wallet_outlined,
      'color': Colors.blue,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double mrp = widget.amount + widget.savings; // ✅ correct MRP
    final double payable = widget.amount;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Wrap(
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Delivering to
            ListTile(
              leading: const Icon(Icons.local_shipping_outlined),
              title: const Text(
                'DELIVERING TO',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              subtitle: Text(
                '${widget.selectedAddress.postalCode}, ${widget.selectedAddress.city}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Divider(),

            // MRP & Savings section ✅
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('MRP'),
                      Text('₹${mrp.toStringAsFixed(0)}'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.check_circle,
                          color: Colors.green, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        'saved ₹${widget.savings.toStringAsFixed(0)}',
                        style: const TextStyle(color: Colors.green),
                      ),
                      const Spacer(),
                      const Text(
                        'using member privileges',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            const Divider(),

            // Recommended Methods
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    'RECOMMENDED METHODS',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text('View all'),
                  ),
                ],
              ),
            ),

            ...paymentMethods.map(
              (method) => RadioListTile<String>(
                value: method['title'],
                groupValue: selectedMethod,
                onChanged: (value) {
                  setState(() {
                    selectedMethod = value!;
                  });
                },
                title: Text(method['title']),
                subtitle: Text(method['subtitle']),
                secondary: Icon(
                  method['icon'],
                  size: 32,
                  color: method['color'],
                ),
              ),
            ),

            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '₹${mrp.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₹${payable.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Paying ₹${payable.toStringAsFixed(0)} via $selectedMethod',
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Pay instantly →',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
