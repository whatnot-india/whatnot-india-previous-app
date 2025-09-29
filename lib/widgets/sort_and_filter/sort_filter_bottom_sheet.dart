import 'package:flutter/material.dart';

class SortFilterBottomSheet extends StatefulWidget {
  final String? selectedSortOption;
  final Function(String?) onApply;

  const SortFilterBottomSheet({
    super.key,
    this.selectedSortOption,
    required this.onApply,
  });

  @override
  State<SortFilterBottomSheet> createState() => _SortFilterBottomSheetState();
}

class _SortFilterBottomSheetState extends State<SortFilterBottomSheet> {
  String? _selectedSort;

  @override
  void initState() {
    super.initState();
    _selectedSort = widget.selectedSortOption;
  }

  void _selectSort(String sortOption) {
    setState(() {
      _selectedSort = sortOption;
    });
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      'Price High to Low',
      'Price Low to High',
      'Discount',
      'Popularity',
      'Relevance',
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Sort By',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...options.map(
            (option) => ListTile(
              title: Text(option),
              trailing: _selectedSort == option
                  ? const Icon(Icons.check, color: Colors.black)
                  : null,
              onTap: () => _selectSort(option),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() => _selectedSort = null);
                  },
                  child: const Text('Reset'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(_selectedSort);
                    Navigator.pop(context);
                  },
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
