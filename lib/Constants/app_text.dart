import 'package:appmate/Constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final color = AppColors();
class AppTextStyle {
  final TextStyle kTitleLarge = GoogleFonts.roboto(
    fontSize: 40,
    color: color.kPrimaryColor,
    fontWeight: FontWeight.bold,
  );

  final TextStyle kTitleMedium = GoogleFonts.roboto(
    fontSize: 30,
    color: color.kPrimaryColor,
    fontWeight: FontWeight.w800,
  );

  final TextStyle kTitleSmall = GoogleFonts.roboto(
    fontSize: 20,
    color: color.kPrimaryColor,
    fontWeight: FontWeight.w700,
  );

  final TextStyle kTextLarge = GoogleFonts.roboto(
    fontSize: 20,
    color: color.kPrimaryColor,
    fontWeight: FontWeight.w800,
  );

  final TextStyle kTextMedium = GoogleFonts.roboto(
    fontSize: 14,
    color: color.kPrimaryColor,
    fontWeight: FontWeight.w500,
  );

  final TextStyle kTextSmall = GoogleFonts.roboto(
    color: color.kPrimaryColor,
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );

  final TextStyle kTextGrey = GoogleFonts.roboto(
    color: Colors.grey,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

}