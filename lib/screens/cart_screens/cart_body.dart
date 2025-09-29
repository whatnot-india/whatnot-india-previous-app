import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/cart_controller.dart';
import '../../widgets/cart_widgets/cart_item_list.dart';
import '../../widgets/cart_widgets/order_summary.dart';

class CartBody extends StatefulWidget {
  const CartBody({super.key});

  @override
  State<CartBody> createState() => _CartBodyState();
}

class _CartBodyState extends State<CartBody> {
  String formatPrice(double price) {
    if (price % 1 == 0) {
      return price.toStringAsFixed(0);
    } else {
      return price.toStringAsFixed(2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Provider.of<CartController>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop(true);
          },
        ),
        title: const Text("My Cart", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: cartCtrl.isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartCtrl.cart == null || cartCtrl.cart!.items.isEmpty
          ? const Center(child: Text('Cart is empty'))
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  color: Colors.green.shade100,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "🎉 You just saved ₹${formatPrice(cartCtrl.getTotalSavings())}!",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(child: CartItemList()),
                OrderSummary(),
              ],
            ),
    );
  }
}
