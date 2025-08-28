import 'dart:io';

import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';

import 'package:calmira/res/repositories/upload_repository.dart';
import 'package:calmira/Models/upload/upload_model.dart';

class UploadController extends GetxController {
  static UploadController get instance => Get.find();

  final Rx<File?> selectedFile = Rx<File?>(null);
  final isUploading = false.obs;
  final RxString fileName = ''.obs;
  final RxList<UploadModel> uploads = <UploadModel>[].obs;
  final isLoading = false.obs;
  final uploadRepo = Get.put(UploadRepository());

  @override
  void onInit() {
    super.onInit();
    fetchUploads();
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      withData: false,
    );

    if (result != null && result.files.single.path != null) {
      selectedFile.value = File(result.files.single.path!);
      fileName.value = result.files.single.name;
    }
  }

  Future<Map<String, dynamic>> upload() async {
    final file = selectedFile.value;
    if (file == null) return {'success': false, 'error': 'No file selected'};

    isUploading.value = true;
    final res = await uploadRepo.uploadFile(file: file);
    isUploading.value = false;

    if (res['success']) {
      // Clear selected file after successful upload
      selectedFile.value = null;
      fileName.value = '';
      // Refresh uploads list
      await fetchUploads();
    }

    return res;
  }

  Future<void> fetchUploads() async {
    isLoading.value = true;
    final res = await uploadRepo.listUploads();
    isLoading.value = false;

    if (res['success']) {
      final uploadsResponse = res['data'] as UploadsListResponse;
      uploads.value = uploadsResponse.uploads;
    }
  }

  void clearSelectedFile() {
    selectedFile.value = null;
    fileName.value = '';
  }
}
