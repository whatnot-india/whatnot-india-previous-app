// widgets/delivery_address_bottom_sheet.dart

import 'package:flutter/material.dart';
import '../../models/address_model.dart';
import '../dotted_widgets.dart';

class DeliveryAddressBottomSheet extends StatefulWidget {
  final List<AddressModel> addresses;
  final AddressModel? selectedAddress;
  final Function(AddressModel?) onConfirm;
  final VoidCallback onAddNew;
  final Function(AddressModel) onEdit;

  const DeliveryAddressBottomSheet({
    super.key,
    required this.addresses,
    required this.selectedAddress,
    required this.onConfirm,
    required this.onAddNew,
    required this.onEdit,
  });

  @override
  State<DeliveryAddressBottomSheet> createState() =>
      _DeliveryAddressBottomSheetState();
}

class _DeliveryAddressBottomSheetState
    extends State<DeliveryAddressBottomSheet> {
  AddressModel? selectedAddress;

  @override
  void initState() {
    super.initState();
    selectedAddress =
        widget.selectedAddress ??
        (widget.addresses.isNotEmpty ? widget.addresses.first : null);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height * 0.85, // Increased height
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    'Where should we deliver\nyour order?',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 16,
                ), // 👈 spacing between text and "+Add new"
                GestureDetector(
                  onTap: widget.onAddNew,
                  child: Column(
                    children: [
                      const Text(
                        '+Add new',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const SizedBox(
                        width: 60, // adjust to match text width
                        child: DottedLine(color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8), // optional extra spacing before divider
            const Divider(thickness: 1), // 👈 add a divider line
            const SizedBox(height: 16), // spacing before list starts

            Expanded(
              child: widget.addresses.isEmpty
                  ? const Center(
                      child: Text(
                        'No addresses found. Please add a new address.',
                      ),
                    )
                  : ListView.builder(
                      itemCount: widget.addresses.length,
                      itemBuilder: (context, index) {
                        final address = widget.addresses[index];
                        final isSelected = selectedAddress == address;

                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedAddress = address;
                            });
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isSelected
                                    ? Colors.black
                                    : Colors.grey.shade400,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Radio<AddressModel>(
                                  value: address,
                                  groupValue: selectedAddress,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedAddress = value;
                                    });
                                  },
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        address.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${address.addressLine}, ${address.city}, ${address.state} - ${address.postalCode}',
                                      ),
                                      const SizedBox(height: 4),
                                      Text('Mobile: ${address.mobile}'),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => widget.onEdit(address),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            if (widget.addresses.isNotEmpty)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,

                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: () {
                    widget.onConfirm(selectedAddress);
                  },
                  child: const Text(
                    'Confirm',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}