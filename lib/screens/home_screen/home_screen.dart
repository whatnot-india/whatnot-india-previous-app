import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Optional if you use Provider for data fetching
import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/cart_controller.dart';
import '../../widgets/banner_widgets/banner_carousel.dart';
import '../../widgets/cusotm_app_bar/custom_app_bar.dart';
import '../../widgets/banner_widgets/deal_of_the_day_carousel.dart';
import '../../widgets/homescreen_widgets/home_top_buttons.dart';
import '../../widgets/homescreen_widgets/most_loved_screen_widget.dart';
import '../../widgets/product_widgets/shopping_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _loadCartOnStart();
  }

  Future<void> _loadCartOnStart() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    if (userId != null) {
      Provider.of<CartController>(context, listen: false).fetchCart(userId);
    }
  }

  Future<void> _refreshHome() async {
    await _loadCartOnStart();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const CustomAppBar(),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshHome, // 👈 Hook your pull-to-refresh callback
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // 👈 Required!
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const HomeTopButtons(),
                const SizedBox(height: 20),
                const BannerCarousel(),
                const SizedBox(height: 20),
                const DealOfTheDayCarousel(),
                const SizedBox(height: 20),
                const ShoppingSection(),
                MostLovedScreenWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
