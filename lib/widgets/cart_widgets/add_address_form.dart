import 'package:flutter/material.dart';
import '../../models/address_model.dart';

class AddAddressForm extends StatefulWidget {
  final String userId;
  final AddressModel? existingAddress; // Optional for edit
  final Function(AddressModel) onSave;

  const AddAddressForm({
    super.key,
    required this.onSave,
    required this.userId,
    this.existingAddress,
  });

  @override
  State<AddAddressForm> createState() => _AddAddressFormState();
}

class _AddAddressFormState extends State<AddAddressForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController addressController;
  late TextEditingController cityController;
  late TextEditingController stateController;
  late TextEditingController postalCodeController;
  late TextEditingController mobileController;

  @override
  void initState() {
    super.initState();
    final addr = widget.existingAddress;

    nameController = TextEditingController(text: addr?.name ?? '');
    addressController = TextEditingController(text: addr?.addressLine ?? '');
    cityController = TextEditingController(text: addr?.city ?? '');
    stateController = TextEditingController(text: addr?.state ?? '');
    postalCodeController = TextEditingController(text: addr?.postalCode ?? '');
    mobileController = TextEditingController(text: addr?.mobile ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    postalCodeController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final address = AddressModel(
        id: widget.existingAddress?.id, // ✅ Keep ID if editing
        user: widget.userId,
        name: nameController.text.trim(),
        addressLine: addressController.text.trim(),
        city: cityController.text.trim(),
        state: stateController.text.trim(),
        postalCode: postalCodeController.text.trim(),
        mobile: mobileController.text.trim(),
      );

      widget.onSave(address);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingAddress != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Form(
          key: _formKey,
          child: Wrap(
            children: [
              Text(
                isEditing ? 'Edit Address' : 'Add New Address',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter name' : null,
              ),
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter address' : null,
              ),
              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(labelText: 'City'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter city' : null,
              ),
              TextFormField(
                controller: stateController,
                decoration: const InputDecoration(labelText: 'State'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter state' : null,
              ),
              TextFormField(
                controller: postalCodeController,
                decoration: const InputDecoration(labelText: 'Postal Code'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter postal code' : null,
              ),
              TextFormField(
                controller: mobileController,
                decoration: const InputDecoration(labelText: 'Mobile Number'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter mobile number' : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveAddress,
                  child: Text(isEditing ? 'Update Address' : 'Save Address'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
