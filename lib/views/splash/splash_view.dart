import 'package:calmira/controllers/user/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/constants/sizes.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _checkAuthenticationAndNavigate();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();
  }

  Future<void> _checkAuthenticationAndNavigate() async {
    // Wait for animations to complete
    await Future.delayed(const Duration(seconds: 3));

    try {
      final userController = Get.put(UserController());

      if (userController.hasValidToken) {
        // Check if token is still valid by getting profile
        await userController.refreshProfile();

        if (userController.isLoggedIn) {
          // User is authenticated, navigate to home
          Get.offAllNamed(RouteNames.navbar);
        } else {
          // Token is invalid, navigate to login
          Get.offAllNamed(RouteNames.login);
        }
      } else {
        // No token, navigate to login
        Get.offAllNamed(RouteNames.login);
      }
    } catch (e) {
      // Error occurred, navigate to login
      print('Error during authentication check: $e');
      Get.offAllNamed(RouteNames.login);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    final sizeScale = AppDeviceUtils.scaleForScreen(1, context);

    return Scaffold(
      backgroundColor: dark ? Colors.black : Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // App logo or icon placeholder
                    Container(
                      width: 120 * sizeScale,
                      height: 120 * sizeScale,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 20 * sizeScale,
                            spreadRadius: 5 * sizeScale,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.psychology,
                        size: 60 * sizeScale,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: AppSizes.spaceBtwSections * sizeScale),

                    // App name
                    Text(
                      'Calmira',
                      style: TextStyle(
                        fontSize: 48 * sizeScale,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        letterSpacing: 2.0,
                        shadows: [
                          Shadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 10 * sizeScale,
                            offset: Offset(0, 5 * sizeScale),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: AppSizes.spaceBtwItems * sizeScale),

                    // Tagline
                    Text(
                      'Your Mental Wellness Companion',
                      style: TextStyle(
                        fontSize: 18 * sizeScale,
                        color: dark ? Colors.white70 : Colors.black54,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 1.0,
                      ),
                    ),

                    SizedBox(height: AppSizes.spaceBtwSections * 2 * sizeScale),

                    // Loading indicator
                    SizedBox(
                      width: 40 * sizeScale,
                      height: 40 * sizeScale,
                      child: CircularProgressIndicator(
                        strokeWidth: 3 * sizeScale,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
