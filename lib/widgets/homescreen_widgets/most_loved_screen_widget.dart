import 'package:flutter/material.dart';

import '../../models/brand_model.dart';

class MostLovedScreenWidget extends StatelessWidget {
  MostLovedScreenWidget({super.key});

  final List<BrandModel> _brands = [
    BrandModel(id: '1', name: 'boAt', image: 'boat.png'),
    BrandModel(id: '2', name: 'Sony', image: 'sony.png'),
    BrandModel(id: '3', name: 'firebolt', image: 'firebolt.png'),
    BrandModel(id: '4', name: 'noise', image: 'noise.png'),
    BrandModel(id: '5', name: 'oraimo', image: 'oraimo.png'),
    BrandModel(id: '6', name: 'boult', image: 'boult.png'),
  ];

  @override
  Widget build(BuildContext context) {
    // Create rows of 3 brands each
    List<TableRow> tableRows = [];

    for (int i = 0; i < _brands.length; i += 3) {
      final end = (i + 3 <= _brands.length) ? i + 3 : _brands.length;
      final sublist = _brands.sublist(i, end);

      tableRows.add(
        TableRow(
          children: List.generate(3, (index) {
            if (index >= sublist.length) {
              // Fill empty cell
              return const SizedBox(height: 80);
            }

            final brand = sublist[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 80,
                child: Image.asset(
                  'assets/brands/${brand.image}',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image),
                ),
              ),
            );
          }),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Most Loved Brands',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Table(
            border: TableBorder.symmetric(
              inside: BorderSide(color: Colors.grey.shade400, width: 1),
            ),
            children: tableRows,
          ),
        ),
      ],
    );
  }
}
