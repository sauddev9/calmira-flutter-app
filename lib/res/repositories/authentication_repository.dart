import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:calmira/utils/constants/api_constants.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Login user
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      print('=== LOGIN API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.login}');
      print('Email: $email');

      final response = await http.post(
        Uri.parse('${AppAPIs.baseUrl}${AppAPIs.login}'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      print('=== LOGIN API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response: $data');

      if (response.statusCode == 200) {
        if (data['access_token'] != null) {
          return {
            'success': true,
            'data': {
              'access_token': data['access_token'],
              'token_type': data['token_type'] ?? 'bearer',
              'expires_in': data['expires_in'] ?? 3600,
            },
          };
        } else {
          return {
            'success': false,
            'error': 'No access token in response',
            'status_code': 400,
          };
        }
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Login failed',
          'status_code': response.statusCode,
        };
      }
    } catch (e) {
      print('=== LOGIN API ERROR ===');
      print('Error: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
        'status_code': 500,
      };
    }
  }

  /// Signup user
  Future<Map<String, dynamic>> signup({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      print('=== SIGNUP API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.signup}');

      final response = await http.post(
        Uri.parse('${AppAPIs.baseUrl}${AppAPIs.signup}'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      print('=== SIGNUP API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response: $data');

      if (response.statusCode == 201 || response.statusCode == 200) {
        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Signup failed',
          'status_code': response.statusCode,
        };
      }
    } catch (e) {
      print('=== SIGNUP API ERROR ===');
      print('Error: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
        'status_code': 500,
      };
    }
  }

  /// Get user profile
  Future<Map<String, dynamic>> getProfile({
    required String accessToken,
  }) async {
    try {
      print('=== PROFILE API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.profile}');
      print('Token: ${accessToken.substring(0, 20)}...');

      final response = await http.get(
        Uri.parse('${AppAPIs.baseUrl}${AppAPIs.profile}'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      final data = jsonDecode(response.body);
      print('=== PROFILE API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response: $data');

      if (response.statusCode == 200) {
        if (data['success'] == true && data['user'] != null) {
          return {
            'success': true,
            'data': data['user'], // Extract user data from the response
          };
        } else {
          print('=== PROFILE API ERROR ===');
          print('No user data found in response');
          print('Response structure: ${data.keys}');
          return {
            'success': false,
            'error': 'No user data found in response',
            'status_code': 400,
          };
        }
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to get profile',
          'status_code': response.statusCode,
        };
      }
    } catch (e) {
      print('=== PROFILE API ERROR ===');
      print('Error: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
        'status_code': 500,
      };
    }
  }
}
