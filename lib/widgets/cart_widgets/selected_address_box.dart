import 'package:flutter/material.dart';
import '../../models/address_model.dart';

class SelectedAddressBox extends StatelessWidget {
  final AddressModel? selectedAddress;
  final VoidCallback? onTap;

  const SelectedAddressBox({
    super.key,
    required this.selectedAddress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // Make tappable if provided
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                  color: selectedAddress != null ? Colors.black : Colors.blue,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14),
          ],
        ),
      ),
    );
  }
}
