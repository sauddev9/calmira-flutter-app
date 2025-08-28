// import 'dart:convert';
// import 'dart:io';

// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart';

// import 'package:calmira/utils/constants/api_constants.dart';
// import 'package:calmira/Models/upload/upload_model.dart';

// class UploadRepository extends GetxController {
//   static UploadRepository get instance => Get.find();

//   // Future<Map<String, dynamic>> uploadFile({
//   //   required File file,
//   // }) async {
//   //   try {
//   //     print('=== UPLOAD API CALL ===');
//   //     print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
//   //     print('File: ${file.path}');
//   //     print('File size: ${await file.length()} bytes');

//   //     final uri = Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
//   //     final request = http.MultipartRequest('POST', uri);

//   //     final length = await file.length();
//   //     if (length > 10 * 1024 * 1024) {
//   //       return {
//   //         'success': false,
//   //         'error': 'File too large. Max 10MB',
//   //       };
//   //     }

//   //     final mimeType = _detectMimeType(file.path);
//   //     print('MIME type: $mimeType');

//   //     request.files.add(await http.MultipartFile.fromPath(
//   //       'file',
//   //       file.path,
//   //       contentType: mimeType == null ? null : MediaType.parse(mimeType),
//   //     ));

//   //     final streamed = await request.send();
//   //     final response = await http.Response.fromStream(streamed);
//   //     final data = jsonDecode(response.body);

//   //     print('=== UPLOAD API RESPONSE ===');
//   //     print('Status Code: ${response.statusCode}');
//   //     print('Response: $data');

//   //     if (response.statusCode == 200 || response.statusCode == 201) {
//   //       // The API returns: { "success": true, "message": "...", "upload": {...} }
//   //       if (data['success'] == true && data['upload'] != null) {
//   //         // Convert the API response to match our expected format
//   //         final uploadData = {
//   //           'id': data['upload']['id'],
//   //           'original_filename': data['upload']['filename'],
//   //           'file_size': await file.length(), // Use actual file size
//   //           'content_type': mimeType ?? 'application/octet-stream',
//   //           'storage_url': data['upload']['storage_url'],
//   //           'upload_date': DateTime.now().toIso8601String(),
//   //         };

//   //         final uploadResponse = UploadResponse.fromMap({
//   //           'message': data['message'],
//   //           'file': uploadData,
//   //         });

//   //         return {'success': true, 'data': uploadResponse};
//   //       } else {
//   //         print('=== UPLOAD API ERROR ===');
//   //         print('Invalid upload response format');
//   //         print('Response structure: ${data.keys}');
//   //         return {'success': false, 'error': 'Invalid upload response format'};
//   //       }
//   //     }
//   //     return {'success': false, 'error': data['error'] ?? 'Upload failed'};
//   //   } catch (e) {
//   //     print('=== UPLOAD API ERROR ===');
//   //     print('Error: $e');
//   //     return {'success': false, 'error': 'Network error: $e'};
//   //   }
//   // }
//   Future<String?> getStoredToken() async {
//     final box = GetStorage();
//     final token = box.read<String>('access_token');
//     if (token != null) {
//       return token; // "Bearer xxxxx"
//     }
//     return null;
//   }

//   Future<Map<String, dynamic>> uploadFile({
//     required File file,
//   }) async {
//     try {
//       print('=== UPLOAD API CALL ===');
//       print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
//       print('File: ${file.path}');
//       print('File size: ${await file.length()} bytes');

//       final uri = Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
//       final request = http.MultipartRequest('POST', uri);

//       // 🔑 Add auth token (JWT)
//       final token = await getStoredToken();
//       if (token != null) {
//         request.headers['Authorization'] = 'Bearer $token';
//       }
//       request.headers['Accept'] = 'application/json';

//       final length = await file.length();
//       if (length > 10 * 1024 * 1024) {
//         return {
//           'success': false,
//           'error': 'File too large. Max 10MB',
//         };
//       }

//       final mimeType = _detectMimeType(file.path);
//       print('MIME type: $mimeType');

//       request.files.add(await http.MultipartFile.fromPath(
//         'file',
//         file.path,
//         contentType: mimeType == null ? null : MediaType.parse(mimeType),
//       ));

//       final streamed = await request.send();
//       final response = await http.Response.fromStream(streamed);

//       print('=== UPLOAD API RESPONSE ===');
//       print('Status Code: ${response.statusCode}');
//       print('Raw Body: ${response.body}');

//       if (response.body.isEmpty) {
//         return {
//           'success': false,
//           'error': 'Empty response from server (check backend/ngrok logs)',
//         };
//       }

//       final data = jsonDecode(response.body);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         if (data['success'] == true && data['upload'] != null) {
//           final uploadData = {
//             'id': data['upload']['id'],
//             'original_filename': data['upload']['filename'],
//             'file_size': await file.length(),
//             'content_type': mimeType ?? 'application/octet-stream',
//             'storage_url': data['upload']['storage_url'],
//             'upload_date': DateTime.now().toIso8601String(),
//           };

//           final uploadResponse = UploadResponse.fromMap({
//             'message': data['message'],
//             'file': uploadData,
//           });

//           return {'success': true, 'data': uploadResponse};
//         }
//         return {'success': false, 'error': 'Invalid upload response format'};
//       }
//       return {'success': false, 'error': data['error'] ?? 'Upload failed'};
//     } catch (e) {
//       print('=== UPLOAD API ERROR ===');
//       print('Error: $e');
//       return {'success': false, 'error': 'Network error: $e'};
//     }
//   }

//   Future<Map<String, dynamic>> listUploads() async {
//     try {
//       print('=== LIST UPLOADS API CALL ===');
//       print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}');

//       final token = await getStoredToken();
//       final headers = {
//         'Accept': 'application/json',
//         if (token != null) 'Authorization': token,
//       };

//       final response = await http.get(
//         Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}'),
//         headers: headers,
//       );
//       final data = jsonDecode(response.body);

//       print('=== LIST UPLOADS API RESPONSE ===');
//       print('Status Code: ${response.statusCode}');
//       print('Response: $data');

//       if (response.statusCode == 200) {
//         if (data['success'] == true && data['uploads'] != null) {
//           // FIX: API doesn't provide file_size and upload_date
//           final uploadsList = (data['uploads'] as List)
//               .map((upload) => {
//                     'id': upload['id'],
//                     'original_filename': upload['filename'],
//                     'file_size': 0, // API doesn't provide this
//                     'content_type':
//                         _getContentTypeFromFilename(upload['filename']),
//                     'storage_url': upload['storage_url'],
//                     'upload_date': DateTime.now()
//                         .toIso8601String(), // Use current date as fallback
//                   })
//               .toList();

//           final uploadsResponse = UploadsListResponse.fromMap({
//             'uploads': uploadsList,
//           });

//           return {'success': true, 'data': uploadsResponse};
//         } else {
//           print('=== LIST UPLOADS API ERROR ===');
//           print('Invalid uploads list response format');
//           print('Response structure: ${data.keys}');
//           return {
//             'success': false,
//             'error': 'Invalid uploads list response format'
//           };
//         }
//       }
//       return {'success': false, 'error': data['error'] ?? 'Failed to fetch'};
//     } catch (e) {
//       print('=== LIST UPLOADS API ERROR ===');
//       print('Error: $e');
//       return {'success': false, 'error': 'Network error: $e'};
//     }
//   }

//   Future<Map<String, dynamic>> deleteUpload(int fileId) async {
//     try {
//       print('=== DELETE UPLOAD API CALL ===');
//       print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}/$fileId');

//       final token = await getStoredToken();
//       final headers = {
//         'Accept': 'application/json',
//         if (token != null) 'Authorization': 'Bearer $token',
//       };

//       final response = await http.delete(
//         Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}/$fileId'),
//         headers: headers,
//       );

//       final data = jsonDecode(response.body);

//       print('=== DELETE UPLOAD API RESPONSE ===');
//       print('Status Code: ${response.statusCode}');
//       print('Response: $data');

//       if (response.statusCode == 200) {
//         // FIX: API doesn't return deleted_file_id
//         if (data['success'] == true) {
//           final deleteResponse = DeleteUploadResponse.fromMap({
//             'message': data['message'],
//             'deleted_file_id': fileId, // Use the fileId we passed in
//           });

//           return {'success': true, 'data': deleteResponse};
//         } else {
//           print('=== DELETE UPLOAD API ERROR ===');
//           print('Invalid delete response format');
//           print('Response structure: ${data.keys}');
//           return {'success': false, 'error': 'Invalid delete response format'};
//         }
//       }
//       return {'success': false, 'error': data['error'] ?? 'Failed to delete'};
//     } catch (e) {
//       print('=== DELETE UPLOAD API ERROR ===');
//       print('Error: $e');
//       return {'success': false, 'error': 'Network error: $e'};
//     }
//   }

//   String? _detectMimeType(String path) {
//     final lower = path.toLowerCase();
//     if (lower.endsWith('.png')) return 'image/png';
//     if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
//     if (lower.endsWith('.pdf')) return 'application/pdf';
//     return null;
//   }

//   String _getContentTypeFromFilename(String filename) {
//     final lower = filename.toLowerCase();
//     if (lower.endsWith('.png')) return 'image/png';
//     if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
//     if (lower.endsWith('.pdf')) return 'application/pdf';
//     return 'application/octet-stream';
//   }
// }

import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import 'package:calmira/utils/constants/api_constants.dart';
import 'package:calmira/Models/upload/upload_model.dart';

class UploadRepository extends GetxController {
  static UploadRepository get instance => Get.find();

  Future<String?> getStoredToken() async {
    final box = GetStorage();
    final token = box.read<String>('access_token');
    return token; // Return only the token, we'll add "Bearer" prefix later
  }

  Future<Map<String, dynamic>> uploadFile({
    required File file,
  }) async {
    try {
      print('=== UPLOAD API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
      print('File: ${file.path}');
      print('File size: ${await file.length()} bytes');

      final uri = Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}');
      final request = http.MultipartRequest('POST', uri);

      final token = await getStoredToken();
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      request.headers['Accept'] = 'application/json';

      final length = await file.length();
      if (length > 10 * 1024 * 1024) {
        return {
          'success': false,
          'error': 'File too large. Max 10MB',
        };
      }

      final mimeType = _detectMimeType(file.path);
      print('MIME type: $mimeType');

      request.files.add(await http.MultipartFile.fromPath(
        'file',
        file.path,
        contentType: mimeType == null ? null : MediaType.parse(mimeType),
      ));

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);

      print('=== UPLOAD API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Raw Body: ${response.body}');

      if (response.body.isEmpty) {
        return {
          'success': false,
          'error': 'Empty response from server',
        };
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true && data['upload'] != null) {
          final uploadData = {
            'id': data['upload']['id'],
            'original_filename': data['upload']['filename'],
            'file_size': await file.length(),
            'content_type': mimeType ?? 'application/octet-stream',
            'storage_url': data['upload']['storage_url'],
            'upload_date': DateTime.now().toIso8601String(),
          };

          final uploadResponse = UploadResponse.fromMap({
            'message': data['message'],
            'file': uploadData,
          });

          return {'success': true, 'data': uploadResponse};
        }
        return {'success': false, 'error': 'Invalid upload response format'};
      }
      return {'success': false, 'error': data['error'] ?? 'Upload failed'};
    } catch (e) {
      print('=== UPLOAD API ERROR ===');
      print('Error: $e');
      return {'success': false, 'error': 'Network error: $e'};
    }
  }

  Future<Map<String, dynamic>> listUploads() async {
    try {
      print('=== LIST UPLOADS API CALL ===');
      print('URL: ${AppAPIs.baseUrl}${AppAPIs.fileUpload}');

      final token = await getStoredToken();
      final headers = {
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      final response = await http.get(
        Uri.parse('${AppAPIs.baseUrl}${AppAPIs.fileUpload}'),
        headers: headers,
      );

      print('=== LIST UPLOADS API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Raw Body: ${response.body}');

      if (response.body.isEmpty) {
        return {
          'success': false,
          'error': 'Empty response from server',
        };
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data['success'] == true && data['uploads'] != null) {
          final uploadsList = (data['uploads'] as List)
              .map((upload) => {
                    'id': upload['id'],
                    'original_filename': upload['filename'],
                    'file_size': null,
                    'content_type':
                        _getContentTypeFromFilename(upload['filename']),
                    'storage_url': upload['storage_url'],
                    'upload_date': null,
                  })
              .toList();

          final uploadsResponse = UploadsListResponse.fromMap({
            'uploads': uploadsList,
          });

          return {'success': true, 'data': uploadsResponse};
        } else {
          print('=== LIST UPLOADS API ERROR ===');
          print('Invalid uploads list response format');
          print('Response structure: ${data.keys}');
          return {
            'success': false,
            'error': 'Invalid uploads list response format'
          };
        }
      }
      return {'success': false, 'error': data['error'] ?? 'Failed to fetch'};
    } catch (e) {
      print('=== LIST UPLOADS API ERROR ===');
      print('Error: $e');
      return {'success': false, 'error': 'Network error: $e'};
    }
  }

  String? _detectMimeType(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.pdf')) return 'application/pdf';
    return null;
  }

  String _getContentTypeFromFilename(String filename) {
    final lower = filename.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.pdf')) return 'application/pdf';
    return 'application/octet-stream';
  }
}
