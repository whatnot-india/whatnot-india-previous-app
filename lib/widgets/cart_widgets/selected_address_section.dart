// lib/widgets/cart_widgets/selected_address_section.dart

import 'package:flutter/material.dart';
import '../../models/address_model.dart';

class SelectedAddressSection extends StatelessWidget {
  final AddressModel? selectedAddress;
  final VoidCallback onTap;

  const SelectedAddressSection({
    super.key,
    required this.selectedAddress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  selectedAddress != null
                      ? '${selectedAddress!.addressLine}, ${selectedAddress!.city}, ${selectedAddress!.postalCode}'
                      : 'No delivery address selected. Tap to select.',
                  style: TextStyle(
                    fontSize: 14,
                    color: selectedAddress != null
                        ? Colors.black
                        : Colors.blue,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
