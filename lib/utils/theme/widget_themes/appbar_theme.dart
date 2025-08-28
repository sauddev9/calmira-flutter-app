import 'package:flutter/material.dart';
import 'package:calmira/utils/device/device_utility.dart';
import '../../constants/colors.dart';

class TAppBarTheme {
  TAppBarTheme._();

  static AppBarTheme lightAppBarTheme(BuildContext context) {
    final screenWidth = AppDeviceUtils.getScreenWidth(context);
    final isTablet = AppDeviceUtils.isTablet(context);

    final iconSize = isTablet ? screenWidth * 0.04 : screenWidth * 0.05;
    final titleFontSize = isTablet ? screenWidth * 0.022 : screenWidth * 0.045;

    return AppBarTheme(
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.primary,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(
        color: AppColors.white,
        size: iconSize,
      ),
      actionsIconTheme: IconThemeData(
        color: AppColors.white,
        size: iconSize,
      ),
      titleTextStyle: TextStyle(
        fontSize: titleFontSize,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
        fontFamily: 'Poppins',
      ),
    );
  }

  static AppBarTheme darkAppBarTheme(BuildContext context) {
    final screenWidth = AppDeviceUtils.getScreenWidth(context);
    final isTablet = AppDeviceUtils.isTablet(context);

    final iconSize = isTablet ? screenWidth * 0.035 : screenWidth * 0.05;
    final titleFontSize = isTablet ? screenWidth * 0.032 : screenWidth * 0.045;

    return AppBarTheme(
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.primary,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(
        color: AppColors.lightGrey,
        size: iconSize,
      ),
      actionsIconTheme: IconThemeData(
        color: AppColors.lightGrey,
        size: iconSize,
      ),
      titleTextStyle: TextStyle(
        fontSize: titleFontSize,
        fontWeight: FontWeight.w600,
        color: AppColors.lightGrey,
        fontFamily: 'Poppins',
      ),
    );
  }
}
