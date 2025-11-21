import 'package:appmate/Constants/app_text.dart';
import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String labelText;
  const MyTextfield({super.key,this.suffixIcon,
    this.prefixIcon,
    required this.labelText, this.controller,});

  @override
  Widget build(BuildContext context) {
   final style = AppTextStyle();
    return Container(
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(color: color.kPrimaryColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child:  Center(
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            label: Text(
              labelText,
              style: style.kTextLarge
            ),
            contentPadding: const EdgeInsets.only(left: 15, top: 5),
            border: InputBorder.none,
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            suffixIconColor: color.kPrimaryColor
          ),
          cursorColor: color.kPrimaryColor,

        ),
      ),
    );
  }
}
