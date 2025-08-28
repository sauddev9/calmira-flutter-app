import 'package:flutter/material.dart';
import '../../constants/colors.dart';

/// Custom Class for Light & Dark Text Themes
class TTextTheme {
  TTextTheme._(); // To avoid creating instances

  /// Customizable Light Text Theme
  static TextTheme lightTextTheme(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return TextTheme(
      headlineLarge: TextStyle(
          fontSize: screenWidth * 0.08,
          fontWeight: FontWeight.bold,
          color: AppColors.dark),
      headlineMedium: TextStyle(
          fontSize: screenWidth * 0.06,
          fontWeight: FontWeight.w600,
          color: AppColors.dark),
      headlineSmall: TextStyle(
          fontSize: screenWidth * 0.05,
          fontWeight: FontWeight.w600,
          color: AppColors.dark),
      titleLarge: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w600,
          color: AppColors.dark),
      titleMedium: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w500,
          color: AppColors.dark),
      titleSmall: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w400,
          color: AppColors.dark),
      bodyLarge: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.w500,
          color: AppColors.dark),
      bodyMedium: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.normal,
          color: AppColors.dark),
      bodySmall: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.w500,
          color: AppColors.dark.withOpacity(0.5)),
      labelLarge: TextStyle(
          fontSize: screenWidth * 0.03,
          fontWeight: FontWeight.normal,
          color: AppColors.dark),
      labelMedium: TextStyle(
          fontSize: screenWidth * 0.03,
          fontWeight: FontWeight.normal,
          color: AppColors.dark.withOpacity(0.5)),
    );
  }

  /// Customizable Dark Text Theme
  static TextTheme darkTextTheme(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return TextTheme(
      headlineLarge: TextStyle(
          fontSize: screenWidth * 0.08,
          fontWeight: FontWeight.bold,
          color: AppColors.light),
      headlineMedium: TextStyle(
          fontSize: screenWidth * 0.06,
          fontWeight: FontWeight.w600,
          color: AppColors.light),
      headlineSmall: TextStyle(
          fontSize: screenWidth * 0.05,
          fontWeight: FontWeight.w600,
          color: AppColors.light),
      titleLarge: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w600,
          color: AppColors.light),
      titleMedium: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w500,
          color: AppColors.light),
      titleSmall: TextStyle(
          fontSize: screenWidth * 0.04,
          fontWeight: FontWeight.w400,
          color: AppColors.light),
      bodyLarge: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.w500,
          color: AppColors.light),
      bodyMedium: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.normal,
          color: AppColors.light),
      bodySmall: TextStyle(
          fontSize: screenWidth * 0.035,
          fontWeight: FontWeight.w500,
          color: AppColors.light.withOpacity(0.5)),
      labelLarge: TextStyle(
          fontSize: screenWidth * 0.03,
          fontWeight: FontWeight.normal,
          color: AppColors.light),
      labelMedium: TextStyle(
          fontSize: screenWidth * 0.03,
          fontWeight: FontWeight.normal,
          color: AppColors.light.withOpacity(0.5)),
    );
  }
}
