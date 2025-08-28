import 'package:flutter/material.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.color,
    this.textColor,
    this.isLoading = false,
  });

  final String text;
  final void Function()? onTap;
  final Color? color;
  final Color? textColor;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    final isTablet = AppDeviceUtils.isTablet(context);
    final buttonHeight = MediaQuery.of(context).size.height * 0.06;
    final double fontScale = AppDeviceUtils.scaleForScreen(1.0, context);

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: buttonHeight,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: dark ? AppColors.darkerGrey : AppColors.grey,
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(-3, 3),
            ),
          ],
          color: color ?? AppColors.buttonPrimary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 14.0 : 8.0),
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: isTablet ? 32 : 20,
                    width: isTablet ? 32 : 20,
                    child: CircularProgressIndicator(
                      strokeWidth: isTablet ? 4 : 2.5,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(AppColors.textWhite),
                    ),
                  )
                : FittedBox(
                    child: Text(
                      text,
                      style:
                          Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: textColor ?? AppColors.textWhite,
                                fontSize: 22 * fontScale,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
