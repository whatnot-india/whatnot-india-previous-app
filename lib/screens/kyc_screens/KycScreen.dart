import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../models/kyc.dart';
import '../../services/kyc_service.dart';
import 'pending_kyc_screen.dart';


class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final KycService _kycService = KycService();

  String? selectedBusinessType;
  List<String> businessTypes = [];
  List<String> requiredDocs = [];

  final Map<String, File> selectedFiles = {};
  bool loading = false;

  @override
  void initState() {
    super.initState();
    _fetchBusinessTypes();
  }

  Future<void> _fetchBusinessTypes() async {
  try {
    final typesMap = await _kycService.getBusinessTypes();
    setState(() {
      businessTypes = typesMap.keys.toList();
    });
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error fetching business types: $e")),
    );
  }
}

Future<void> _fetchRequiredDocs(String businessType) async {
  setState(() {
    requiredDocs = [];
    selectedFiles.clear();
  });

  try {
    final typesMap = await _kycService.getBusinessTypes();
    setState(() {
      requiredDocs = typesMap[businessType] ?? [];
    });
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error fetching required docs: $e")),
    );
  }
}


  
  Future<void> _pickFile(String docName) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedFiles[docName] = File(result.files.single.path!);
      });
    }
  }

  Future<void> _submitKyc() async {
  if (selectedBusinessType == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please select a business type")),
    );
    return;
  }

  if (selectedFiles.length < requiredDocs.length) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please upload all required documents")),
    );
    return;
  }

  setState(() => loading = true);

  try {
    KycModel? kyc = await _kycService.submitKyc(
      businessType: selectedBusinessType!,
      documents: selectedFiles,
    );

    if (kyc != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("KYC submitted successfully")),
      );

      // ✅ Navigate to PendingKycScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PendingKycScreen()),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
  } finally {
    setState(() => loading = false);
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KYC Verification")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Business Type", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: selectedBusinessType,
                    items: businessTypes
                        .map((type) => DropdownMenuItem(
                              value: type,
                              child: Text(type),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedBusinessType = value;
                      });
                      if (value != null) _fetchRequiredDocs(value);
                    },
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 20),

                  if (requiredDocs.isNotEmpty)
                    Expanded(
                      child: ListView.builder(
                        itemCount: requiredDocs.length,
                        itemBuilder: (context, index) {
                          String docName = requiredDocs[index];
                          return Card(
                            child: ListTile(
                              title: Text(docName),
                              subtitle: selectedFiles[docName] != null
                                  ? Text(selectedFiles[docName]!.path.split("/").last)
                                  : const Text("No file selected"),
                              trailing: IconButton(
                                icon: const Icon(Icons.upload_file),
                                onPressed: () => _pickFile(docName),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.send),
                    label: const Text("Submit KYC"),
                    onPressed: _submitKyc,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
