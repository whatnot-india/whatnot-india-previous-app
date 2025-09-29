import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../data/dummy_data1.dart';

class DealOfTheDayCarousel extends StatelessWidget {
  const DealOfTheDayCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: Text(
              'DEALS',
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        CarouselSlider.builder(
          itemCount: dealImages.length,
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            enlargeCenterPage: true,
            enlargeStrategy: CenterPageEnlargeStrategy.scale,
            enlargeFactor: 0.8, // Makes the center image pop slightly
            viewportFraction: 0.45,
            enableInfiniteScroll: true,
            padEnds: true, // 👈 important for centering effect
            autoPlayCurve: Curves.fastOutSlowIn,
            autoPlayAnimationDuration: const Duration(seconds: 2),
          ),
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  // decoration: BoxDecoration(color: Colors.grey[200]),
                  child: Image.network(
                    dealImages[index],
                    fit: BoxFit.contain, // 👈 Ensures no cropping
                    width: double.infinity,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
