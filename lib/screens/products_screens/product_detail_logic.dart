import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/address_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../models/address_model.dart';
import '../../models/product_model.dart';
import '../../screens/cart_screens/cart_screen.dart';
import '../../utils/constants.dart';
import '../../widgets/cart_widgets/add_address_form.dart';
import '../../widgets/cart_widgets/delivery_address_bottom_sheet.dart';
import '../../widgets/payments/payment_bottom_sheet.dart';
import '../../widgets/payments/payment_failed_screen.dart';
import '../../widgets/payments/payment_success_screen.dart';

mixin ProductDetailLogic<T extends StatefulWidget> on State<T> {
  AddressModel? selectedAddress;
  int selectedQuantity = 1;

  late Razorpay razorpay;

  Product get product;

  @override
  void initState() {
    super.initState();
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    _loadSelectedAddress();
  }

  @override
  void dispose() {
    razorpay.clear();
    super.dispose();
  }

  double calculateTotalPrice() {
    final itemPrice = product.offerPrice ?? product.originalPrice;
    return itemPrice * selectedQuantity;
  }

  Future<void> createRazorpayOrderAndPay(BuildContext context) async {
    final amount = calculateTotalPrice();

    final response = await http.post(
      Uri.parse('$baseHostUrl/api/orders/create-razorpay-order'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'amount': amount}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final orderId = data['orderId'];

      final options = {
        'key': 'rzp_test_al5RfK3OZWPzeA',
        'amount': (amount * 100).toInt(),
        'name': product.name,
        'description': 'Buy Now Payment',
        'order_id': orderId,
        'prefill': {
          'contact': selectedAddress?.mobile ?? '',
          'email': 'customer@example.com',
        },
      };

      try {
        razorpay.open(options);
      } catch (e) {
        debugPrint(e.toString());
      }
    } else {
      debugPrint("Failed to create Razorpay order");
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
  debugPrint("Payment Success: ${response.paymentId}");

  final verifyResponse = await http.post(
    Uri.parse('$baseHostUrl/api/orders/verify-and-create-order'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'razorpay_order_id': response.orderId,
      'razorpay_payment_id': response.paymentId,
      'razorpay_signature': response.signature,
      'productId': product.id,
      'quantity': selectedQuantity,
      'userId': await _getUserId(),
      'address': selectedAddress?.toJson(),
      'amount': calculateTotalPrice(),
    }),
  );

  if (verifyResponse.statusCode == 200) {
    debugPrint("Order placed successfully!");
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PaymentSuccessScreen()),
      );
    }
  } else {
    debugPrint("Failed to verify payment and place order");
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PaymentFailedScreen()),
      );
    }
  }
}


 void _handlePaymentError(PaymentFailureResponse response) {
  debugPrint("Payment failed: ${response.code} | ${response.message}");

  if (context.mounted) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PaymentFailedScreen()),
    );
  }
}


  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External wallet selected: ${response.walletName}');
  }

  Future<String?> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userId');
  }

  Future<void> _loadSelectedAddress() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    if (userId == null) return;

    final addressCtrl = Provider.of<AddressController>(context, listen: false);
    await addressCtrl.fetchAddresses(userId);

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

  Future<void> saveSelectedAddressId(String addressId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedAddressId', addressId);
  }

  Future<void> selectAddressFlow(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to continue')),
      );
      return;
    }

    final addressCtrl = Provider.of<AddressController>(context, listen: false);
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
        saveSelectedAddressId(selected.id!);
      }
      Navigator.pop(context);
    },
   onAddNew: () async {
  Navigator.pop(context); // ✅ Close the DeliveryAddressBottomSheet first

  await showModalBottomSheet(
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
        Navigator.pop(context); // ✅ Close the AddAddressForm sheet
      },
    ),
  );

  // ✅ Reopen the DeliveryAddressBottomSheet after adding
  await selectAddressFlow(context);
},

    onEdit: (address) async {
  Navigator.pop(context); // ✅ close the DeliveryAddressBottomSheet

  // ✅ open the AddAddressForm as a new modal from root context
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => AddAddressForm(
      userId: userId,
      existingAddress: address,
      onSave: (updatedAddress) async {
        await addressCtrl.updateAddress(updatedAddress);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Address updated!')),
        );
        await _loadSelectedAddress();
        Navigator.pop(context); // ✅ close AddAddressForm after saving
      },
    ),
  );

  // ✅ Optionally reopen the DeliveryAddressBottomSheet after editing, if needed
  await selectAddressFlow(context);
},

  ),
);

  }

  void updateQuantity(int quantity) {
    setState(() {
      selectedQuantity = quantity;
    });
  }

  void showPaymentBottomSheet(BuildContext context) {
    if (selectedAddress == null) {
      selectAddressFlow(context);
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return PaymentBottomSheet(
          address: selectedAddress!,
          product: product,
          quantity: selectedQuantity,
          totalPrice: calculateTotalPrice(),
          onPay: () => createRazorpayOrderAndPay(context),
        );
      },
    );
  }

  void buyNow() {
    if (selectedAddress == null) {
      selectAddressFlow(context);
    } else {
      showPaymentBottomSheet(context);
    }
  }

  Future<void> openCartScreen() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not logged in')),
      );
      return;
    }

    final cartController = Provider.of<CartController>(context, listen: false);
    await cartController.fetchCart(userId);

    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartScreen(userId: userId)),
    );

    if (result == true) {
      setState(() {
        selectedQuantity = 1;
      });
    }
  }

  Future<void> addToCartAndOpenCart() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not logged in')),
      );
      return;
    }

    final cartController = Provider.of<CartController>(context, listen: false);
    await cartController.addToCart(
      userId: userId,
      productId: product.id,
      quantity: selectedQuantity,
    );

    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartScreen(userId: userId)),
    );

    if (result == true) {
      setState(() {
        selectedQuantity = 1;
      });
    }
  }
}
