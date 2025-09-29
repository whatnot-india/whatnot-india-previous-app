import 'package:flutter/material.dart';
import '../../controllers/order_controller.dart';
import '../../models/order_model.dart';

class OrderScreen extends StatelessWidget {
  final String userId;

  const OrderScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: FutureBuilder<List<OrderModel>>(
        future: OrderController.fetchAllOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final orders = snapshot.data!
              .where((order) => order.user.id == userId)
              .toList();

          if (orders.isEmpty) {
            return const Center(child: Text('No orders found.'));
          }

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return ListTile(
                title: Text(order.product.name),
                subtitle: Text(
                  '₹${order.amount.toStringAsFixed(0)} - ${order.paymentStatus}',
                ),
                trailing: Text(
                  '${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}',
                ),
              );
            },
          );
        },
      ),
    );
  }
}
