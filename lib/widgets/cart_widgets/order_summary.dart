import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/address_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../models/address_model.dart';
import 'delivery_address_bottom_sheet.dart';
import 'add_address_form.dart';
import 'payment_method_bottom_sheet.dart';

// ✅ Import your new widgets
import 'order_summary_box.dart';
import 'selected_address_section.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  AddressModel? selectedAddress;

  @override
  void initState() {
    super.initState();
    _loadSelectedAddress();
  }

  Future<String?> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userId');
  }

  Future<void> _saveSelectedAddressId(String addressId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedAddressId', addressId);
  }

  Future<void> _loadSelectedAddress() async {
    final userId = await _getUserId();
    if (userId == null) return;

    final addressCtrl = Provider.of<AddressController>(context, listen: false);
    await addressCtrl.fetchAddresses(userId);

    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getString('selectedAddressId');

    if (savedId != null && addressCtrl.addresses.isNotEmpty) {
      final found = addressCtrl.addresses.firstWhere(
        (addr) => addr.id == savedId,
        orElse: () => addressCtrl.addresses.first,
      );
      setState(() {
        selectedAddress = found;
      });
    } else if (addressCtrl.addresses.isNotEmpty) {
      setState(() {
        selectedAddress = addressCtrl.addresses.first;
      });
    }
  }

  Future<void> _selectAddressFlow(BuildContext context) async {
    final addressCtrl = Provider.of<AddressController>(context, listen: false);
    final userId = await _getUserId();

    if (userId == null || userId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to continue')),
      );
      return;
    }

    await addressCtrl.fetchAddresses(userId);

   showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) => DeliveryAddressBottomSheet(
    addresses: addressCtrl.addresses,
    selectedAddress: selectedAddress,
    onConfirm: (selected) {
      if (selected != null) {
        setState(() {
          selectedAddress = selected;
        });
        _saveSelectedAddressId(selected.id!);
      }
      Navigator.pop(context);
    },
    onAddNew: () {
      Navigator.pop(context);
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => AddAddressForm(
          userId: userId,
          onSave: (newAddress) async {
            await addressCtrl.addAddress(newAddress);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Address added!')),
            );
            await _loadSelectedAddress();
            Navigator.pop(context);
          },
        ),
      );
    },
    onEdit: (address) {
      Navigator.pop(context);
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => AddAddressForm(
          userId: userId,
          existingAddress: address, // pass existing address to edit
          onSave: (updatedAddress) async {
            await addressCtrl.updateAddress(updatedAddress);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Address updated!')),
            );
            await _loadSelectedAddress();
            Navigator.pop(context);
          },
        ),
      );
    },
  ),
);
  }

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Provider.of<CartController>(context);

    return Column(
      children: [
        OrderSummaryBox(cartCtrl: cartCtrl), // ✅ Reused
        SelectedAddressSection(
          selectedAddress: selectedAddress,
          onTap: () => _selectAddressFlow(context),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () {
              if (selectedAddress == null) {
                _selectAddressFlow(context);
              } else {
                final savings = cartCtrl.getTotalSavings();
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => PaymentMethodBottomSheet(
                    amount: cartCtrl.getTotal(),
                    savings: savings,
                    selectedAddress: selectedAddress!,
                  ),
                );
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'Pay ₹${cartCtrl.getTotal().toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
