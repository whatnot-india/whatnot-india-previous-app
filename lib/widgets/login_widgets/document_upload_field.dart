// lib/widgets/document_upload_field.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;

import 'package:permission_handler/permission_handler.dart';

class DocumentUploadField extends StatelessWidget {
  final String label;
  final File? file;
  final Function(File file) onPicked;

  const DocumentUploadField({
    super.key,
    required this.label,
    required this.file,
    required this.onPicked,
  });

Future<void> _pickImage(BuildContext context, ImageSource source) async {
  // Ask for permission before picking
  final permission = source == ImageSource.camera
      ? Permission.camera
      : Permission.photos;

  final status = await permission.request();
  if (status.isGranted) {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) onPicked(File(picked.path));
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Permission denied")),
    );
  }
}

 @override
Widget build(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      const SizedBox(height: 6),
      Row(
        children: [
          ElevatedButton.icon(
            onPressed: () => _pickImage(context, ImageSource.gallery),
            icon: const Icon(Icons.upload_file),
            label: const Text("Upload"),
          ),
          const SizedBox(width: 10),
          ElevatedButton.icon(
            onPressed: () => _pickImage(context, ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Camera"),
          ),
          const SizedBox(width: 10),
          if (file != null)
            Expanded(
              child: Text(
                path.basename(file!.path),

                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
      const SizedBox(height: 12),
    ],
  );
}

}
