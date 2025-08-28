import 'package:get/get.dart';

import 'package:calmira/res/repositories/upload_repository.dart';
import 'package:calmira/Models/upload/upload_model.dart';

class UploadsListController extends GetxController {
  static UploadsListController get instance => Get.find();

  final RxList<UploadModel> uploads = <UploadModel>[].obs;
  final isLoading = false.obs;
  final uploadRepo = Get.put(UploadRepository());

  @override
  void onInit() {
    super.onInit();
    fetchUploads();
  }

  Future<void> fetchUploads() async {
    isLoading.value = true;
    final res = await uploadRepo.listUploads();
    if (res['success'] == true) {
      final uploadsResponse = res['data'] as UploadsListResponse;
      uploads.value = uploadsResponse.uploads;
    }
    isLoading.value = false;
  }

  void refreshUploads() {
    fetchUploads();
  }
}
