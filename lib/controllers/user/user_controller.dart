import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:calmira/res/repositories/user_repository.dart';
import 'package:calmira/res/repositories/authentication_repository.dart';
import 'package:calmira/Models/user model/user_model.dart';
import 'package:calmira/res/routes/route_names.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  // Repository
  final userRepo = Get.put(UserRepository());
  final authRepo = Get.put(AuthenticationRepository());

  // Storage
  final storage = GetStorage();

  // Observable variables
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize storage
    GetStorage.init();
    print('=== USER CONTROLLER INITIALIZED ===');
    _logCurrentState();
  }

  /// Get current user
  UserModel get currentUser => userRepo.user;

  /// Check if user is logged in
  bool get isLoggedIn => userRepo.isLoggedIn;

  /// Logout user
  Future<void> logout() async {
    try {
      isLoading.value = true;
      print('=== LOGOUT PROCESS STARTED ===');

      // Clear user data
      userRepo.clearUser();
      print('=== USER DATA CLEARED ===');

      // Clear stored tokens
      await storage.remove('access_token');
      await storage.remove('token_type');
      await storage.remove('expires_in');
      print('=== TOKENS CLEARED ===');

      // Navigate to login
      Get.offAllNamed(RouteNames.login);
      print('=== NAVIGATED TO LOGIN ===');

      Get.snackbar(
        'Success',
        'Logged out successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('=== LOGOUT EXCEPTION ===');
      print('Logout failed: $e');
      Get.snackbar(
        'Error',
        'Logout failed: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
      print('=== LOGOUT PROCESS COMPLETED ===');
    }
  }

  /// Get stored access token
  String? get accessToken => storage.read('access_token');

  /// Check if token exists and is valid
  bool get hasValidToken {
    final token = accessToken;
    final hasToken = token != null && token.isNotEmpty;
    print('=== TOKEN VALIDATION ===');
    print('Token exists: $hasToken');
    print('Token length: ${token?.length ?? 0}');
    if (token != null && token.isNotEmpty) {
      final previewLength = token.length > 20 ? 20 : token.length;
      print('Token preview: ${token.substring(0, previewLength)}...');
    } else {
      print('Token preview: null or empty');
    }
    return hasToken;
  }

  /// Refresh user profile
  Future<void> refreshProfile() async {
    print('=== REFRESHING USER PROFILE ===');
    if (!hasValidToken) {
      print('No valid token found, skipping profile refresh');
      return;
    }

    try {
      isLoading.value = true;
      print('=== CALLING PROFILE API ===');

      final result = await authRepo.getProfile(accessToken: accessToken!);
      print('=== PROFILE API RESPONSE ===');
      print('Profile result: $result');

      if (result['success']) {
        final userJson = result['data'];
        print('User data from API: $userJson');

        if (userJson != null) {
          print('=== CREATING USER MODEL FROM API ===');
          final user = UserModel.fromJson(userJson);
          print('User model created: ${user.username} (ID: ${user.id})');

          print('=== UPDATING USER REPOSITORY ===');
          userRepo.updateUser(user);

          print('=== USER REPOSITORY UPDATED ===');
          print(
              'Current user in repo: ${userRepo.user.username} (ID: ${userRepo.user.id})');
        } else {
          print("=== NO USER DATA IN API RESPONSE ===");
          print("No user data found in profile response: ${result['data']}");
        }
      } else if (result['status_code'] == 401) {
        print('=== TOKEN EXPIRED (401) ===');
        // Token expired or invalid, logout user
        await logout();
      } else {
        print('=== PROFILE API FAILED ===');
        print('Profile API failed: ${result['error']}');
      }
    } catch (e) {
      print('=== PROFILE REFRESH EXCEPTION ===');
      print('Error refreshing profile: $e');
    } finally {
      isLoading.value = false;
      print('=== PROFILE REFRESH COMPLETED ===');
    }
  }

  /// Log current state for debugging
  void _logCurrentState() {
    print('=== CURRENT USER CONTROLLER STATE ===');
    print('Has valid token: $hasValidToken');
    print('Is logged in: $isLoggedIn');
    print('Current user: ${userRepo.user.username} (ID: ${userRepo.user.id})');
    final token = storage.read('access_token');
    if (token != null && token.isNotEmpty) {
      final previewLength = token.length > 20 ? 20 : token.length;
      print('Storage access token: ${token.substring(0, previewLength)}...');
    } else {
      print('Storage access token: null or empty');
    }
  }
}
