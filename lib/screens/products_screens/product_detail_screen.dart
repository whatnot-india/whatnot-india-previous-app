import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product_model.dart';
import '../../widgets/cart_widgets/selected_address_box.dart';
import '../../widgets/product_widgets/product_action_buttons.dart';

import '../../controllers/cart_controller.dart';
import 'product_detail_content.dart';
import 'product_detail_logic.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with ProductDetailLogic<ProductDetailScreen> {
  @override
  Product get product => widget.product;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        surfaceTintColor: Colors.white,
        actions: [
          GestureDetector(
            onTap: () {
              debugPrint("Share pressed");
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color.fromRGBO(229, 228, 228, 1),
                ),
                color: Colors.white,
              ),
              child: const Icon(Icons.share, size: 20),
            ),
          ),
          Consumer<CartController>(
            builder: (context, cartController, _) {
              final itemCount = cartController.cart?.items.length ?? 0;

              return GestureDetector(
                onTap: openCartScreen,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color.fromRGBO(229, 228, 228, 1),
                        ),
                        color: Colors.white,
                      ),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        size: 20,
                        color: Colors.black,
                      ),
                    ),
                    if (itemCount > 0)
                      Positioned(
                        right: 0,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$itemCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ProductDetailContent(
          product: product,
          onQuantityChanged: updateQuantity,
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectedAddressBox(
              selectedAddress: selectedAddress,
              onTap: () => selectAddressFlow(context),
            ),
            SizedBox(
              height: 56,
              child: ProductActionButtons(
                onAddToCart: addToCartAndOpenCart,
                onBuyNow: buyNow,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
