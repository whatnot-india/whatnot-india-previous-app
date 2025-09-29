import 'package:flutter/material.dart';

class BrandSearchField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final String hintText; // <-- Add this

  const BrandSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.hintText, // <-- Required now
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.black),

          contentPadding: const EdgeInsets.only(
            top: 14,
          ), // 👈 shifts hintText downward

          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 1.5),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
