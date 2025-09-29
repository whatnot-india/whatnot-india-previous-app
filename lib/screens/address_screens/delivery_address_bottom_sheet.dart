import 'package:flutter/material.dart';

class DeliveryAddressBottomSheet extends StatefulWidget {
  final String name;
  final String address;
  final String city;
  final String state;
  final String postalCode;
  final String mobile;
  final Function(String name, String address, String city, String state, String postalCode, String mobile) onSave;

  const DeliveryAddressBottomSheet({
    super.key,
    required this.name,
    required this.address,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.mobile,
    required this.onSave,
  });

  @override
  State<DeliveryAddressBottomSheet> createState() => _DeliveryAddressBottomSheetState();
}

class _DeliveryAddressBottomSheetState extends State<DeliveryAddressBottomSheet> {
  late TextEditingController nameCtrl;
  late TextEditingController addressCtrl;
  late TextEditingController cityCtrl;
  late TextEditingController stateCtrl;
  late TextEditingController postalCodeCtrl;
  late TextEditingController mobileCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.name);
    addressCtrl = TextEditingController(text: widget.address);
    cityCtrl = TextEditingController(text: widget.city);
    stateCtrl = TextEditingController(text: widget.state);
    postalCodeCtrl = TextEditingController(text: widget.postalCode);
    mobileCtrl = TextEditingController(text: widget.mobile);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    stateCtrl.dispose();
    postalCodeCtrl.dispose();
    mobileCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Address')),
            TextField(controller: cityCtrl, decoration: const InputDecoration(labelText: 'City')),
            TextField(controller: stateCtrl, decoration: const InputDecoration(labelText: 'State')),
            TextField(controller: postalCodeCtrl, decoration: const InputDecoration(labelText: 'Postal Code')),
            TextField(controller: mobileCtrl, decoration: const InputDecoration(labelText: 'Mobile')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                widget.onSave(
                  nameCtrl.text,
                  addressCtrl.text,
                  cityCtrl.text,
                  stateCtrl.text,
                  postalCodeCtrl.text,
                  mobileCtrl.text,
                );
                Navigator.of(context).pop();
              },
              child: const Text('Save Address'),
            ),
          ],
        ),
      ),
    );
  }
}
