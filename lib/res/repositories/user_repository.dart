import 'package:get/get.dart';
import 'package:calmira/Models/user model/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  /// Current user
  final Rx<UserModel> _user = UserModel.empty().obs;

  /// Getter for current user
  UserModel get user => _user.value;

  /// Setter for current user
  set user(UserModel user) => _user.value = user;

  /// Check if user is logged in
  bool get isLoggedIn => _user.value.id != 0;

  /// Clear user data (logout)
  void clearUser() {
    _user.value = UserModel.empty();
  }

  /// Update user data
  void updateUser(UserModel user) {
    _user.value = user;
  }
}
