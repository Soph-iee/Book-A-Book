import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class ListBookColors {
  static const canvas = Color(0xFFF6FBF1);
  static const softGreen = Color(0xFFF1F5EB);
  static const border = Color(0xFFC0C9BF);
  static const muted = Color(0xFF414941);
  static const ink = Color(0xFF181D17);
  static const forest = Color(0xFF14502C);
  static const green = Color(0xFF2F6842);
}

TextStyle listBookSerif(
  double size,
  FontWeight weight, {
  required Color color,
  double? height,
  double? letterSpacing,
}) => GoogleFonts.getFont(
  'Literata',
  fontSize: size.sp,
  fontWeight: weight,
  height: height,
  letterSpacing: letterSpacing,
  color: color,
);

TextStyle listBookSans(
  double size,
  FontWeight weight, {
  required Color color,
  double? height,
  double? letterSpacing,
}) => GoogleFonts.getFont(
  'Atkinson Hyperlegible Next',
  fontSize: size.sp,
  fontWeight: weight,
  height: height,
  letterSpacing: letterSpacing,
  color: color,
);

String formatListBookAmount(int amount) => amount.toString().replaceAllMapped(
  RegExp(r'\B(?=(\d{3})+(?!\d))'),
  (match) => ',',
);
