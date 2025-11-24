import 'package:appmate/Constants/app_text.dart';
import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final String text;
  VoidCallback? onTap;
  final Colors = color.kSecondaryColor;

  MyElevatedButton({super.key, required this.text,required this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors,
            gradient: LinearGradient(
                colors: [color.kSecondaryColor, color.kPrimaryColor],
                end: Alignment.bottomRight,begin: Alignment.topLeft)),
        height: 50,
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Text(
            text,
            style: style.kTextLarge,
          ),
        ),
      ),
    );
  }
}
