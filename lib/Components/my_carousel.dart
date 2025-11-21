import 'package:flutter/material.dart';
import '../Constants/app_text.dart';

class MyCarousel extends StatelessWidget {
  final String? imagePath;

  const MyCarousel({
    super.key,
    required this.style,
    this.imagePath,
  });

  final AppTextStyle style;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      margin: const EdgeInsets.symmetric(horizontal: 22, vertical: 0),
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(imagePath as String), fit: BoxFit.fill),
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(15)),
    );
  }
}
