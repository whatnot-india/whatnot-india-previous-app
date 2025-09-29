import 'package:flutter/material.dart';
import '../../models/bank_details_model.dart';
import '../../services/bank_service.dart';


class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({Key? key}) : super(key: key);

  @override
  _BankDetailsScreenState createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final BankService _bankService = BankService();

  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accountHolderNameController = TextEditingController();
  final TextEditingController _ifscCodeController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _branchController = TextEditingController();

  bool _isLoading = false;
  BankDetails? _myBank;

  @override
  void initState() {
    super.initState();
    _fetchBankDetails();
  }

  Future<void> _fetchBankDetails() async {
    setState(() => _isLoading = true);
    try {
      final bank = await _bankService.getMyBankDetails();
      if (bank != null) {
        setState(() {
          _myBank = bank;
          _bankNameController.text = bank.bankName;
          _accountHolderNameController.text = bank.accountHolderName;
          _ifscCodeController.text = bank.ifscCode;
          _accountNumberController.text = bank.accountNumber;
          _branchController.text = bank.branch ?? '';
        });
      }
    } catch (e) {
      debugPrint("Error fetching bank details: $e");
    }
    setState(() => _isLoading = false);
  }

  Future<void> _saveBankDetails() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final bank = BankDetails(
        bankName: _bankNameController.text.trim(),
        accountHolderName: _accountHolderNameController.text.trim(),
        ifscCode: _ifscCodeController.text.trim(),
        accountNumber: _accountNumberController.text.trim(),
        branch: _branchController.text.trim().isNotEmpty ? _branchController.text.trim() : null,
      );

      final savedBank = await _bankService.saveBankDetails(bank);

      setState(() => _myBank = savedBank);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Bank details saved successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bank Details"),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: _bankNameController,
                      decoration: const InputDecoration(labelText: "Bank Name"),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter bank name" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _accountHolderNameController,
                      decoration: const InputDecoration(labelText: "Account Holder Name"),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter account holder name" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _ifscCodeController,
                      decoration: const InputDecoration(labelText: "IFSC Code"),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter IFSC code" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _accountNumberController,
                      decoration: const InputDecoration(labelText: "Account Number"),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter account number" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _branchController,
                      decoration: const InputDecoration(labelText: "Branch (optional)"),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _saveBankDetails,
                      child: Text(_myBank == null ? "Save" : "Update"),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
