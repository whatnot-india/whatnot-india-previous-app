import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/cart_controller.dart';

class CartItemList extends StatelessWidget {
  const CartItemList({super.key});

  String formatPrice(double price) {
    return price % 1 == 0 ? price.toStringAsFixed(0) : price.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Provider.of<CartController>(context);

    return ListView.builder(
      itemCount: cartCtrl.cart!.items.length,
      itemBuilder: (context, index) {
        final item = cartCtrl.cart!.items[index];
        final userId = cartCtrl.cart!.userId;

        final discountPercent =
            ((item.originalPrice - item.offerPrice) / item.originalPrice * 100)
                .round();

        return Dismissible(
          key: Key(item.productId.toString()),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          confirmDismiss: (direction) async {
            // Show confirmation dialog
            return await showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text("Confirm Delete"),
                content: const Text(
                  "Are you sure you want to remove this item from your cart?",
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text(
                      "Delete",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            );
          },
          onDismissed: (direction) {
            cartCtrl.removeFromCart(userId, item.productId);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Item removed from cart')),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  item.image,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.brandName.isNotEmpty)
                        Text(
                          item.brandName.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '₹${formatPrice(item.offerPrice)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '₹${formatPrice(item.originalPrice)}',
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Color.fromARGB(255, 137, 137, 137),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '$discountPercent% off',
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'QUANTITY',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 2.1,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 1,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDEDED),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: item.quantity > 1
                                  ? () {
                                      cartCtrl.updateQuantity(
                                        userId,
                                        item.productId,
                                        item.quantity - 1,
                                      );
                                    }
                                  : () {
                                      cartCtrl.removeFromCart(
                                        userId,
                                        item.productId,
                                      );
                                    },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Icon(
                                  Icons.remove,
                                  size: 24,
                                  color: item.quantity > 1
                                      ? Colors.black
                                      : Colors.grey,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Text(
                                '${item.quantity}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                cartCtrl.updateQuantity(
                                  userId,
                                  item.productId,
                                  item.quantity + 1,
                                );
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Icon(
                                  Icons.add,
                                  size: 24,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
