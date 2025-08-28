import 'package:calmira/controllers/user/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:calmira/controllers/version/version_controller.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/constants/image_strings.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';
import 'package:calmira/utils/popups/loaders.dart';

class DrawerScrollController extends GetxController {
  final ScrollController scrollController = ScrollController();

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}

Widget customDrawer(context) {
  final versionController = Get.put(VersionController());
  final drawerScrollController = DrawerScrollController();

  // Determine scale factor: below 350px width = smaller scale, above 800px = larger.
  final fontScale = AppDeviceUtils.scaleForScreen(1.0, context);

  return Material(
    borderRadius: BorderRadius.circular(16 * fontScale),
    elevation: 4,
    shadowColor: AppColors.buttonPrimary,
    child: Drawer(
      // width: AppHelperFunctions.screenWidth() * 0.6,
      elevation: 8,
      shadowColor: AppColors.darkGrey,
      child: Column(
        children: [
          Container(
            height: AppHelperFunctions.screenHeight() * 0.03,
            color: AppColors.primary,
          ),
          // Top logo/banner
          Container(
            height: AppHelperFunctions.screenHeight() * 0.2,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primary,
              image: DecorationImage(
                fit: BoxFit.contain,
                image: AssetImage(TImages.darkAppLogo),
              ),
            ),
          ),

          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.0 * fontScale),
              child: Scrollbar(
                controller: drawerScrollController.scrollController,
                thumbVisibility: true,
                trackVisibility: true,
                thickness: 6 * fontScale,
                radius: Radius.circular(8 * fontScale),
                interactive: true,
                child: SingleChildScrollView(
                  controller: drawerScrollController.scrollController,
                  child: Column(
                    children: [
                      _buildDrawerTile(
                          icon: Iconsax.document_upload,
                          label: 'Upload File',
                          onTap: () => Get.toNamed(RouteNames.upload),
                          scale: fontScale),
                      _buildDrawerTile(
                          icon: Iconsax.folder_open,
                          label: 'My Uploads',
                          onTap: () => Get.toNamed(RouteNames.uploadsList),
                          scale: fontScale),
                      _buildDrawerTile(
                          icon: Iconsax.message_text,
                          label: 'AI Symptom Analysis',
                          onTap: () => Get.toNamed(RouteNames.chat),
                          scale: fontScale),

                      // Divider animation
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16.0 * fontScale),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0.0, end: 1.0),
                          duration: const Duration(seconds: 3),
                          curve: Curves.bounceInOut,
                          builder: (context, value, child) => Center(
                            child: Container(
                              height: 2.0 * fontScale,
                              width: MediaQuery.of(context).size.width * value,
                              color: AppColors.buttonPrimary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16 * fontScale),

                      // Sign Out
                      InkWell(
                        onTap: () => AppHelperFunctions.showAlert(
                          'Sign Out',
                          'Are you sure you want to sign-out?',
                          () async => await _logout(),
                          "Sign-out",
                        ),
                        child: _buildDrawerTile(
                            icon: Iconsax.logout,
                            label: 'Sign Out',
                            scale: fontScale),
                      ),

                      SizedBox(height: 24 * fontScale),

                      // App Version
                      Obx(() => ListTile(
                            dense: true,
                            leading:
                                Icon(Iconsax.info_circle, size: 20 * fontScale),
                            title: Text(
                              "Version: ${versionController.version.value}",
                              style: TextStyle(fontSize: 12 * fontScale),
                            ),
                          )),
                      SizedBox(height: AppHelperFunctions.screenHeight() * 0.1),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildDrawerTile({
  required IconData icon,
  required String label,
  VoidCallback? onTap,
  required double scale,
}) {
  return ListTile(
    onTap: onTap,
    contentPadding: EdgeInsets.symmetric(vertical: 4.0 * scale),
    leading: Icon(icon, color: AppColors.buttonPrimary, size: 26 * scale),
    title: Text(label, style: TextStyle(fontSize: 14 * scale)),
  );
}

Future<void> _logout() async {
  final UserController userController = Get.find<UserController>();
  try {
    userController.logout();
  } catch (e) {
    TLoaders.errorSnackBar(
      title: 'Unknown error',
      message: 'Something went wrong: $e',
    );

    throw 'Something went wrong. Please try again.';
  }
}
