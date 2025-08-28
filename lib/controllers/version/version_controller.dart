import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class VersionController extends GetxController {
  // Observable variable to hold the version string
  var version = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVersion();
  }

  Future<void> fetchVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version.value = packageInfo.version;
  }
}
