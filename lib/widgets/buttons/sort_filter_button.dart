import 'package:flutter/material.dart';

class SortFilterButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SortFilterButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Colors.black12),
          ),
        ),
        onPressed: onPressed,
        child: const Text(
          'Sort & Filter',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
