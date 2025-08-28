import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:calmira/controllers/login/login_controller.dart';
import 'package:calmira/controllers/user/user_controller.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/constants/image_strings.dart';
import 'package:calmira/utils/constants/sizes.dart';
import 'package:calmira/utils/constants/text_strings.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';
import 'package:calmira/utils/validators/validation.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();

  // Use Get.find() to get controller instance registered in binding
  final LoginController controller = Get.put(LoginController());
  final UserController userController = Get.find();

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
          key: _loginFormKey,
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
                                                    .hidePassword
                                                    .toggle(),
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
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Obx(() => GestureDetector(
                                                    onTap: () => controller
                                                        .rememberMe
                                                        .toggle(),
                                                    child: AnimatedContainer(
                                                      duration: Duration(
                                                          milliseconds: 300),
                                                      width: 24 * sizeScale,
                                                      height: 24 * sizeScale,
                                                      decoration: BoxDecoration(
                                                        color: controller
                                                                .rememberMe
                                                                .value
                                                            ? AppColors.primary
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6),
                                                        border: Border.all(
                                                          color: controller
                                                                  .rememberMe
                                                                  .value
                                                              ? Colors
                                                                  .white // or a contrasting shade
                                                              : Colors.white,
                                                          width: 2,
                                                        ),
                                                      ),
                                                      child: controller
                                                              .rememberMe.value
                                                          ? Icon(
                                                              Icons.check,
                                                              size: 16 *
                                                                  sizeScale,
                                                              color:
                                                                  Colors.white,
                                                            )
                                                          : null,
                                                    ),
                                                  )),
                                              SizedBox(
                                                  width: isTablet
                                                      ? AppSizes.spaceBtwItems
                                                      : AppSizes.spaceBtwItems /
                                                          2),
                                              Text(
                                                AppTexts.rememberMe,
                                                style: TextStyle(
                                                    fontSize: 16 * sizeScale,
                                                    color: AppColors.white),
                                              ),
                                            ],
                                          ),
                                          InkWell(
                                            onTap: () {
                                              debugPrint(
                                                  '▶️ Forgot‐password button tapped');
                                              controller.resetPassword(
                                                  controller
                                                      .emailController.text);
                                            },
                                            child: Text(
                                              AppTexts.forgetPassword,
                                              style: TextStyle(
                                                  fontSize: 16 * sizeScale,
                                                  color: AppColors.textWhite),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: AppSizes.spaceBtwInputFields * sizeScale,
                            ),
                            SizedBox(
                                height: AppSizes.spaceBtwSections * sizeScale),
                            Obx(() => SizedBox(
                                  // height: 56,
                                  width: 230 * sizeScale,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      foregroundColor: const Color(0xFF7B4EFF),
                                      // fixedSize: const Size(230, 66),
                                      // padding: const EdgeInsets.symmetric(
                                      //     vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (_loginFormKey.currentState!
                                          .validate()) {
                                        controller.login();
                                      }
                                    },
                                    child: controller.logingin.value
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
                                            'Sign in',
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
                            GestureDetector(
                              onTap: () => Get.toNamed(RouteNames.signUp),
                              child: Text(
                                'Create an Account',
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
