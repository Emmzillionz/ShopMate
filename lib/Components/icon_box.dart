import 'package:appmate/Constants/app_colors.dart';
import 'package:flutter/material.dart';

import '../Constants/app_text.dart';


const Color backColor = Color(0xFFE0E0E0);

class IconBox extends StatelessWidget {
  final IconData? icon;

   const IconBox({
     Key? key, this.icon,
  }):  super(key: key);

  @override
  Widget build(BuildContext context) {
    final color =AppColors();
    return Container(
      margin: const EdgeInsets.only(right: 8),
      width: 45,
      height: 45,
      decoration: ShapeDecoration(
        color: color.kAshColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Icon(color: color.kPrimaryColor,icon),

    );
  }
}