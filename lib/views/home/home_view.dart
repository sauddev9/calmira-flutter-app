import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calmira/controllers/user/user_controller.dart';
import 'package:calmira/utils/constants/colors.dart';
import 'package:calmira/utils/constants/sizes.dart';
import 'package:calmira/utils/device/device_utility.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';
import 'package:calmira/widgets/drawer/custom_drawer_widget.dart';
import 'package:calmira/res/routes/route_names.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final UserController userController = Get.find();

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    final sizeScale = AppDeviceUtils.scaleForScreen(1, context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Calmira',
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.logout,
              size: 24 * sizeScale,
              color: dark ? Colors.white : Colors.black,
            ),
            onPressed: () => userController.logout(),
          ),
        ],
      ),
      drawer: customDrawer(context),
      body: Padding(
        padding: EdgeInsets.all(AppSizes.defaultSpace * sizeScale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSizes.defaultSpace * sizeScale),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius:
                    BorderRadius.circular(AppSizes.cardRadiusLg * sizeScale),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Calmira!',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontSize: 28 * sizeScale,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                  ),
                  SizedBox(height: AppSizes.spaceBtwItems * sizeScale),
                  Text(
                    'Your account has been successfully created and you are now logged in.',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 16 * sizeScale,
                          color: dark ? Colors.white70 : Colors.black54,
                        ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSizes.spaceBtwSections * sizeScale),

            // User information section
            Text(
              'Account Information',
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontSize: 22 * sizeScale,
                    fontWeight: FontWeight.bold,
                    color: dark ? Colors.white : Colors.black,
                  ),
            ),

            SizedBox(height: AppSizes.spaceBtwItems * sizeScale),

            // User details card
            Obx(() => Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(AppSizes.defaultSpace * sizeScale),
                  decoration: BoxDecoration(
                    color: dark ? Colors.grey[800] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(
                        AppSizes.cardRadiusMd * sizeScale),
                    border: Border.all(
                      color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow(
                        context,
                        'Username',
                        userController.currentUser.username!,
                        Icons.person,
                        sizeScale,
                      ),
                      SizedBox(height: AppSizes.spaceBtwItems * sizeScale),
                      _buildInfoRow(
                        context,
                        'Email',
                        userController.currentUser.email!,
                        Icons.email,
                        sizeScale,
                      ),
                      SizedBox(height: AppSizes.spaceBtwItems * sizeScale),
                      _buildInfoRow(
                        context,
                        'Role',
                        'User (${userController.currentUser.role})',
                        Icons.security,
                        sizeScale,
                      ),
                      if (userController.currentUser.createdAt != null) ...[
                        SizedBox(height: AppSizes.spaceBtwItems * sizeScale),
                        _buildInfoRow(
                          context,
                          'Member Since',
                          _formatDate(userController.currentUser.createdAt!),
                          Icons.calendar_today,
                          sizeScale,
                        ),
                      ],
                    ],
                  ),
                )),

            SizedBox(height: AppSizes.spaceBtwSections * sizeScale),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    double sizeScale,
  ) {
    final dark = AppHelperFunctions.isDarkMode(context);

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8 * sizeScale),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8 * sizeScale),
          ),
          child: Icon(
            icon,
            size: 20 * sizeScale,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: AppSizes.spaceBtwItems * sizeScale),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 14 * sizeScale,
                      color: dark ? Colors.white70 : Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontSize: 16 * sizeScale,
                      color: dark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
