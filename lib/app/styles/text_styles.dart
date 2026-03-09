import 'package:flutter/material.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/font_size.dart';

const FontWeight FontWeightMedium = FontWeight.w500;
const FontWeight FontWeightSemiBold = FontWeight.w600;
const FontWeight FontWeightRegular = FontWeight.w400;
const FontWeight FontWeightBold = FontWeight.w700;

class AppTextStyle {
  static String fontFamily = "Inter";

  static TextStyle displayLarge = TextStyle(
    fontSize: 64,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.125,
    letterSpacing: 0,
  );

  static TextStyle displayMedium = TextStyle(
    fontSize: 56,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.14,
  );

  static TextStyle displaySmall = TextStyle(
    fontSize: 40,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.20,
    letterSpacing: 0,
  );

  static TextStyle headlineLarge = TextStyle(
    fontSize: 32,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.25,
    letterSpacing: 0,
  );

  static TextStyle headlineMedium = TextStyle(
    fontSize: 28,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.13,
    letterSpacing: 0,
  );

  static TextStyle headlineSmall = TextStyle(
    fontSize: 24,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.33,
    letterSpacing: 0,
  );

  static TextStyle titleLarge = TextStyle(
    fontSize: 20,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.30,
    letterSpacing: 0,
  );

  static TextStyle titleMedium = TextStyle(
    fontSize: AppFontSize.dp16,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.50,
    letterSpacing: 0.15,
  );

  static TextStyle titleSmall = TextStyle(
    fontSize: AppFontSize.dp14,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.43,
    letterSpacing: 0.10,
  );

  static TextStyle labelMedium = TextStyle(
    fontSize: AppFontSize.dp14,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    color: AppColor.caption,
    fontWeight: FontWeightRegular,
    height: 1.43,
    letterSpacing: 0.10,
  );

  static TextStyle labelSmall = TextStyle(
    fontSize: AppFontSize.dp12,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightRegular,
    height: 1.33,
    letterSpacing: 0.50,
  );

  static TextStyle labelExtraSmall = TextStyle(
    fontSize: AppFontSize.dp10,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightSemiBold,
    height: 1.33,  
    letterSpacing: 0.50,
  );

  static TextStyle button = TextStyle(
    fontSize: AppFontSize.dp14,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.43,
    letterSpacing: 0.25,
    color: AppColor.buttonColor,
    
  );

  static TextStyle buttonExtraLarge = TextStyle(
    fontSize: AppFontSize.dp16,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightMedium,
    height: 1.50,
    letterSpacing: 0.25,
  );

  static TextStyle bodyExtraLarge = TextStyle(
    fontSize: AppFontSize.dp18,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightRegular,
    height: 1.44,
    letterSpacing: 0.50,
  );

  static TextStyle bodyLarge = TextStyle(
    fontSize: AppFontSize.dp16,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightRegular,
    height: 1.50,
    letterSpacing: 0.50,
  );

  static TextStyle bodyMedium = TextStyle(
    fontSize: AppFontSize.dp14,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightRegular,
    height: 1.43,
    letterSpacing: 0.25,
  );

  static TextStyle bodySmall = TextStyle(
    fontSize: AppFontSize.dp12,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: FontWeightRegular,
    height: 1.50,
    letterSpacing: 0.50,
  );
}


