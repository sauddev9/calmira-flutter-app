import 'package:calmira/controllers/user/user_controller.dart';
import 'package:get/get.dart';
import 'package:calmira/utils/helpers/network_manager.dart';
import 'package:calmira/res/repositories/authentication_repository.dart';
import 'package:calmira/res/repositories/user_repository.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(AuthenticationRepository());
    Get.put(UserRepository());
    Get.put(UserController());
  }
}
