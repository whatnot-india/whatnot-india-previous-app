import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/cart_controller.dart';
import '../../controllers/order_controller.dart';
import '../../controllers/user_controller.dart';
import '../../screens/cart_screens/cart_screen.dart';
import '../../screens/order_screens/order_screen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Future<void> _openCartScreen(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User not logged in')));
      return;
    }

    // ✅ Only re-fetch if needed; or keep the fetch logic in HomeScreen init
    final cartController = Provider.of<CartController>(context, listen: false);
    await cartController.fetchCart(userId);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartScreen(userId: userId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/images/logo.ico', fit: BoxFit.contain),
          ),
          title: const Text(
            "Whatnot",
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
              letterSpacing: 1.7,
            ),
          ),
          centerTitle: true,
          actions: [
            // Box Icon
            // Box Icon (show orders)
GestureDetector(
  onTap: () async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not logged in')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderScreen(userId: userId)),
    );
  },
  child: Container(
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Color.fromRGBO(229, 228, 228, 1)),
      color: Colors.white,
    ),
    child: Image.asset(
      'assets/images/box.png',
      height: 20,
      width: 20,
    ),
  ),
),



            // Cart Icon with Badge
            Consumer<CartController>(
              builder: (context, cartController, _) {
                final itemCount = cartController.cart?.items.length ?? 0;
                return GestureDetector(
                  onTap: () => _openCartScreen(context),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 5,
                        ),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color.fromRGBO(229, 228, 228, 1),
                          ),
                          color: Colors.white,
                        ),
                        child: Image.asset(
                          'assets/images/cart.png',
                          height: 18,
                          width: 20,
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

            // 🚪 Logout Icon
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.black),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to log out?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  await UserController.logout();
                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, '/login');
                  }
                }
              },
            ),

            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
