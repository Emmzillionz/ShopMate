import 'package:appmate/Constants/app_text.dart';
import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController? controller;
  final Widget? suffixIcon;
  FocusNode? focus;
  void Function(String)? onSubmitted;
  final Widget? prefixIcon;
  final String labelText;
   final bool obscureText;
  final TextCapitalization textCapitalization;
  TextInputType? keyboardType;

  MyTextfield(  { this.obscureText = false,
    super.key,
    this.suffixIcon,
    this.prefixIcon,
    this.onSubmitted,
    this.focus,
    required this.labelText,
    this.controller,

    required this.textCapitalization,
  });

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    return Container(
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(color: color.kPrimaryColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: TextField(
          onTapOutside: (event){
            FocusScope.of(context).unfocus();
          },
          onSubmitted: onSubmitted,
          controller: controller,
          focusNode: focus,
          obscureText: obscureText,
          textCapitalization: textCapitalization,
          keyboardType: keyboardType,
          keyboardAppearance: Brightness.light,
          decoration: InputDecoration(
              label: Text(labelText, style: style.kTextMedium),
              contentPadding: const EdgeInsets.only(left: 15, top: 5),
              border: InputBorder.none,
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              suffixIconColor: color.kPrimaryColor),
          cursorColor: color.kPrimaryColor,
        ),
      ),
    );
  }
}
