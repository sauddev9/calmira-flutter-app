import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../theme/widget_themes/appbar_theme.dart';
import '../theme/widget_themes/bottom_sheet_theme.dart';
import '../theme/widget_themes/checkbox_theme.dart';
import '../theme/widget_themes/chip_theme.dart';
import '../theme/widget_themes/elevated_button_theme.dart';
import '../theme/widget_themes/outlined_button_theme.dart';
import '../theme/widget_themes/text_field_theme.dart';
import '../theme/widget_themes/text_theme.dart';

class AppAppTheme {
  AppAppTheme._();

  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      // fontFamily: 'Poppins',
      // fontFamily: GoogleFonts.notoSerif().fontFamily,
      disabledColor: AppColors.grey,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      textTheme: TTextTheme.lightTextTheme(context),
      chipTheme: TChipTheme.lightChipTheme,
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: TAppBarTheme.lightAppBarTheme(context),
      checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
      bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
      elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
      outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
      inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      // fontFamily: 'Poppins',
      // fontFamily: GoogleFonts.notoSerif().fontFamily,
      disabledColor: AppColors.grey,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      textTheme: TTextTheme.darkTextTheme(context),
      chipTheme: TChipTheme.darkChipTheme,
      scaffoldBackgroundColor: AppColors.secondary,
      appBarTheme: TAppBarTheme.darkAppBarTheme(context),
      checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
      bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
      elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
      outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
      inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
    );
  }
}
