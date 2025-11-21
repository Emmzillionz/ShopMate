import 'package:flutter/material.dart';
import '../Constants/app_text.dart';

class MyProductContainer extends StatelessWidget {
  const MyProductContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color.kSecondaryColor,
      ),
      height: 100,
    );
  }
}
