import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:calmira/utils/constants/api_constants.dart';
import 'package:calmira/Models/symptom/symptom_model.dart';

class AIRepository extends GetxController {
  static AIRepository get instance => Get.find();

  Future<String?> _getStoredToken() async {
    final box = GetStorage();
    return box.read('access_token');
  }

  /// Analyze symptoms using AI
  Future<Map<String, dynamic>> analyzeSymptoms({
    required String userMessage,
  }) async {
    try {
      print('=== SYMPTOMS API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.symptoms}');
      print('User message: $userMessage');

      final token = await _getStoredToken();

      final response = await http.post(
        Uri.parse('${AppAPIs.baseUrl}${AppAPIs.symptoms}'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'message': userMessage,
        }),
      );

      print('=== SYMPTOMS API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Raw Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data['data'] != null) {
          final d = data['data'];
          final symptom = SymptomModel(
            userMessage: d['user_message'] ?? userMessage,
            aiResponse: d['ai_response'] ?? '',
            timestamp:
                DateTime.tryParse(d['timestamp'] ?? '') ?? DateTime.now(),
            model: (d['model'] == null || d['model'] == 'none')
                ? 'AI Health Assistant'
                : d['model'],
            source: d['source'] ?? 'Server',
          );

          return {
            'success': true,
            'data': symptom,
          };
        } else {
          return {
            'success': false,
            'error': 'Invalid response format',
          };
        }
      } else {
        final err = response.body.isNotEmpty ? jsonDecode(response.body) : {};
        return {
          'success': false,
          'error': err['error'] ?? 'Failed to analyze symptoms',
        };
      }
    } catch (e) {
      print('=== SYMPTOMS API ERROR ===');
      print('Exception: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }
}
