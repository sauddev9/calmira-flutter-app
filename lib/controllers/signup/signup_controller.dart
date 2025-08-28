import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calmira/res/repositories/authentication_repository.dart';
import 'package:calmira/res/routes/route_names.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  // Form controllers
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Observable variables
  final hidePassword = true.obs;
  final hideConfirmPassword = true.obs;
  final signuping = false.obs;

  // Repository
  final authRepo = Get.put(AuthenticationRepository());

  /// Toggle password visibility
  void togglePasswordVisibility() {
    hidePassword.value = !hidePassword.value;
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    hideConfirmPassword.value = !hideConfirmPassword.value;
  }

  /// Signup function
  Future<void> signup() async {
    try {
      signuping.value = true;

      final result = await authRepo.signup(
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result['success']) {
        // Show success message
        Get.snackbar(
          'Success',
          'Account created successfully! Please login.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate to login
        Get.offAllNamed(RouteNames.login);
      } else {
        // Show error message
        Get.snackbar(
          'Error',
          result['error'] ?? 'Signup failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      signuping.value = false;
    }
  }
}
