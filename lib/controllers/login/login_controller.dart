import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:calmira/res/repositories/authentication_repository.dart';
import 'package:calmira/res/repositories/user_repository.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/Models/user model/user_model.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Observable variables
  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final logingin = false.obs;

  // Repositories
  final authRepo = Get.put(AuthenticationRepository());
  final userRepo = Get.put(UserRepository());

  // Storage
  final storage = GetStorage();
  @override
  void onInit() {
    super.onInit();
    _loadSavedCredentials();
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    hidePassword.value = !hidePassword.value;
  }

  /// Toggle remember me
  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void _loadSavedCredentials() {
    final savedEmail = storage.read('saved_email');
    final savedPassword = storage.read('saved_password');
    final savedRememberMe = storage.read('remember_me') ?? false;

    if (savedEmail != null && savedPassword != null) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
      rememberMe.value = savedRememberMe;
      print('=== PRELOADED SAVED CREDENTIALS ===');
    }
  }

  /// Login function
  Future<void> login() async {
    try {
      logingin.value = true;
      print('=== LOGIN PROCESS STARTED ===');
      print('Email: ${emailController.text.trim()}');
      print('Password: ${passwordController.text.trim()}');
      print('Remember me: ${rememberMe.value}');

      final result = await authRepo.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      print('=== LOGIN RESULT ===');
      print('Login result: $result');

      if (result['success']) {
        print('=== LOGIN SUCCESSFUL ===');
        print('Data received: ${result['data']}');

        // Save tokens
        await _saveTokens(result['data']);
        print('=== TOKENS SAVED ===');

        // Get user profile
        print('=== FETCHING USER PROFILE ===');
        final profileResult =
            await _getUserProfile(result['data']['access_token']);

        print('=== PROFILE FETCH RESULT ===');
        print('Profile fetch successful: $profileResult');

        if (profileResult) {
          print('=== NAVIGATING TO NAVBAR ===');
          // Navigate to home only if user profile was fetched successfully
          Get.offAllNamed(RouteNames.navbar);

          // Show success message
          Get.snackbar(
            'Success',
            'Login successful!',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          print('=== PROFILE FETCH FAILED ===');
          // Profile fetch failed, show error and stay on login
          Get.snackbar(
            'Error',
            'Login successful but failed to get user profile. Please try again.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
        }
      } else {
        print('=== LOGIN FAILED ===');
        print('Error: ${result['error']}');
        // Show error message
        Get.snackbar(
          'Error',
          result['error'] ?? 'Login failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('=== LOGIN EXCEPTION ===');
      print('Login error: $e');
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      logingin.value = false;
      print('=== LOGIN PROCESS COMPLETED ===');
    }
  }

  Future<void> _saveTokens(Map<String, dynamic> data) async {
    print('=== SAVING TOKENS ===');
    print('Token data keys: ${data.keys}');
    print('Access token: ${data['access_token']?.substring(0, 20)}...');
    print('Remember me: ${rememberMe.value}');

    // Save tokens
    await storage.write('access_token', data['access_token']);
    await storage.write('token_type', data['token_type']);
    await storage.write('expires_in', data['expires_in']);
    await storage.write('remember_me', rememberMe.value);
    await storage.write(
        'login_timestamp', DateTime.now().millisecondsSinceEpoch);

    // Save email + password if rememberMe is true
    if (rememberMe.value) {
      await storage.write('saved_email', emailController.text.trim());
      await storage.write('saved_password', passwordController.text.trim());
    } else {
      // If unchecked, clear stored credentials
      await storage.remove('saved_email');
      await storage.remove('saved_password');
    }

    print('=== TOKENS & CREDENTIALS SAVED TO STORAGE ===');

    final savedToken = storage.read('access_token');
    print('Saved token verification: ${savedToken?.substring(0, 20)}...');
  }

  /// Get user profile
  Future<bool> _getUserProfile(String accessToken) async {
    try {
      print('=== FETCHING USER PROFILE ===');
      print('Using token: ${accessToken.substring(0, 20)}...');

      final result = await authRepo.getProfile(accessToken: accessToken);

      print('=== PROFILE API RESPONSE ===');
      print('Profile fetch result: $result');

      if (result['success']) {
        print('=== PROFILE FETCH SUCCESSFUL ===');
        final userJson = result['data'];
        print('User JSON from response: $userJson');

        if (userJson != null) {
          print('=== CREATING USER MODEL ===');
          final user = UserModel.fromJson(userJson);
          print('User model created: ${user.username} (ID: ${user.id})');

          print('=== UPDATING USER REPOSITORY ===');
          userRepo.updateUser(user);

          print('=== USER REPOSITORY UPDATED ===');
          print(
              'Current user in repo: ${userRepo.user.username} (ID: ${userRepo.user.id})');

          return true; // Success
        } else {
          print("=== NO USER DATA FOUND ===");
          print("No user data found in response: ${result['data']}");
          return false; // Failed
        }
      } else {
        print("=== PROFILE FETCH FAILED ===");
        print("Profile fetch failed: ${result['error']}");
        return false; // Failed
      }
    } catch (e) {
      print('=== PROFILE FETCH EXCEPTION ===');
      print('Error getting user profile: $e');
      return false; // Failed
    }
  }

  /// Reset password
  void resetPassword(String email) {
    // TODO: Implement password reset functionality
    Get.snackbar(
      'Info',
      'Password reset functionality not implemented yet',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
