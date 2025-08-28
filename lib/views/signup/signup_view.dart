import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:calmira/controllers/signup/signup_controller.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/constants/image_strings.dart';
import 'package:calmira/utils/constants/sizes.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';
import 'package:calmira/utils/validators/validation.dart';

class SignupView extends StatelessWidget {
  SignupView({super.key});

  final GlobalKey<FormState> _signupFormKey = GlobalKey<FormState>();

  // Use Get.find() to get controller instance registered in binding
  final SignupController controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    final height = AppHelperFunctions.screenHeight();
    final width = AppHelperFunctions.screenWidth();

    final sizeScale = AppDeviceUtils.scaleForScreen(1, context);
    final isTablet = AppDeviceUtils.isTablet(context);

    return Scaffold(
      body: AutofillGroup(
        child: Form(
          key: _signupFormKey,
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: height,
                      width: width,
                      child: Padding(
                        padding: EdgeInsets.zero,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft:
                                        Radius.circular(250 * sizeScale),
                                    bottomRight:
                                        Radius.circular(250 * sizeScale),
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 26.0 * sizeScale),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Username field
                                      TextFormField(
                                        style: const TextStyle(
                                            color: Colors.white),
                                        controller:
                                            controller.usernameController,
                                        validator: TValidator.validateUsername,
                                        keyboardType: TextInputType.text,
                                        textCapitalization:
                                            TextCapitalization.none,
                                        decoration: InputDecoration(
                                          hintText: 'Username',
                                          hintStyle:
                                              TextStyle(color: Colors.white70),
                                          prefixIcon: Icon(Iconsax.user,
                                              size: isTablet
                                                  ? AppSizes.iconLg
                                                  : AppSizes.iconMd * sizeScale,
                                              color: Colors.white),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.white),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.white),
                                          ),
                                        ),
                                        autofillHints: [AutofillHints.username],
                                      ),
                                      const SizedBox(
                                          height: AppSizes.spaceBtwInputFields),

                                      // Email field
                                      TextFormField(
                                        style: const TextStyle(
                                            color: Colors.white),
                                        controller: controller.emailController,
                                        validator: TValidator.validateEmail,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        textCapitalization:
                                            TextCapitalization.none,
                                        decoration: InputDecoration(
                                          hintText: 'Email',
                                          hintStyle:
                                              TextStyle(color: Colors.white70),
                                          prefixIcon: Icon(Iconsax.sms,
                                              size: isTablet
                                                  ? AppSizes.iconLg
                                                  : AppSizes.iconMd * sizeScale,
                                              color: Colors.white),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.white),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.white),
                                          ),
                                        ),
                                        autofillHints: [AutofillHints.email],
                                      ),
                                      const SizedBox(
                                          height: AppSizes.spaceBtwInputFields),

                                      // Password field
                                      Obx(() => TextFormField(
                                            style: const TextStyle(
                                                color: Colors.white),
                                            controller:
                                                controller.passwordController,
                                            validator:
                                                TValidator.validatePassword,
                                            obscureText:
                                                controller.hidePassword.value,
                                            keyboardType:
                                                TextInputType.visiblePassword,
                                            decoration: InputDecoration(
                                              hintText: 'Password',
                                              hintStyle: const TextStyle(
                                                  color: Colors.white70),
                                              prefixIcon: Icon(Iconsax.lock,
                                                  size: isTablet
                                                      ? AppSizes.iconLg
                                                      : AppSizes.iconMd *
                                                          sizeScale,
                                                  color: Colors.white),
                                              suffixIcon: IconButton(
                                                icon: Icon(
                                                  size: isTablet
                                                      ? AppSizes.iconLg
                                                      : AppSizes.iconMd *
                                                          sizeScale,
                                                  controller.hidePassword.value
                                                      ? Iconsax.eye_slash
                                                      : Iconsax.eye,
                                                  color: Colors.white,
                                                ),
                                                onPressed: () => controller
                                                    .togglePasswordVisibility(),
                                              ),
                                              enabledBorder:
                                                  const UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Colors.white),
                                              ),
                                              focusedBorder:
                                                  const UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Colors.white),
                                              ),
                                            ),
                                            autofillHints: [
                                              AutofillHints.password
                                            ],
                                          )),
                                      SizedBox(
                                          height: AppSizes.spaceBtwInputFields *
                                              sizeScale),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: AppSizes.spaceBtwInputFields * sizeScale,
                            ),

                            // Signup button
                            Obx(() => SizedBox(
                                  width: 230 * sizeScale,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      foregroundColor: const Color(0xFF7B4EFF),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (_signupFormKey.currentState!
                                          .validate()) {
                                        controller.signup();
                                      }
                                    },
                                    child: controller.signuping.value
                                        ? FittedBox(
                                            child: SizedBox(
                                              width: 30 * sizeScale,
                                              height: 30 * sizeScale,
                                              child: CircularProgressIndicator(
                                                  color: AppColors.primary,
                                                  strokeWidth: 3 * sizeScale),
                                            ),
                                          )
                                        : Text(
                                            'Sign up',
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall!
                                                .copyWith(
                                                    fontSize: 22 * sizeScale,
                                                    color: AppColors.primary),
                                          ),
                                  ),
                                )),

                            SizedBox(
                                height:
                                    AppSizes.spaceBtwInputFields * sizeScale),

                            // Login link
                            GestureDetector(
                              onTap: () => Get.toNamed(RouteNames.login),
                              child: Text(
                                'Already have an account? Sign in',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .copyWith(
                                      color: AppColors.primary,
                                      fontSize: 18 * sizeScale,
                                    ),
                              ),
                            ),
                            SizedBox(
                                height: AppSizes.spaceBtwSections *
                                    1.2 *
                                    sizeScale),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Sticker image
                Positioned(
                  right: 0,
                  bottom: AppHelperFunctions.screenHeight() * 0.12,
                  child: IgnorePointer(
                    child: Container(
                      height: max(250 * sizeScale,
                          AppHelperFunctions.screenHeight() * 0.4),
                      width: max(250 * sizeScale,
                          AppHelperFunctions.screenWidth() * 0.5),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: AssetImage(TImages.loginSticker),
                        ),
                      ),
                    ),
                  ),
                ),

                // Logo
                Positioned(
                  top: 50,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: min(180 * sizeScale,
                        AppHelperFunctions.screenHeight() * 0.8),
                    width: min(200 * sizeScale,
                        AppHelperFunctions.screenWidth() * 0.4),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.contain,
                        image: AssetImage(
                          dark ? TImages.lightAppLogo : TImages.lightAppLogo,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
