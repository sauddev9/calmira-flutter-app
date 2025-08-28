import 'package:flutter/material.dart';
import 'package:calmira/utils/helpers/helper_functions.dart';

import 'package:calmira/utils/constants/colors.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:calmira/views/home/home_view.dart';
import 'package:calmira/views/uploads/upload_view.dart';
import 'package:calmira/views/uploads/uploads_list_view.dart';
import 'package:calmira/views/chat/ai_chat_view.dart';
import 'package:iconsax/iconsax.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _tabIndex = 0;
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: _tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    return Scaffold(
      // extendBody: true,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          // color: AppColors.secondary.withAlpha(215),
          color: dark ? Colors.blueGrey.shade900 : Colors.grey.shade100,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: AppColors.primary.withAlpha(45),
              spreadRadius: 1,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: GNav(
              rippleColor: Colors.grey[300]!,
              hoverColor: Colors.grey[100]!,
              gap: 8,
              activeColor: AppColors.primary,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: AppColors.primary.withOpacity(0.1),
              color: Colors.grey[600],
              tabs: [
                GButton(
                  icon: Iconsax.home,
                  text: 'Home',
                  iconActiveColor: AppColors.primary,
                  textColor: AppColors.primary,
                ),
                GButton(
                  icon: Iconsax.document_upload,
                  text: 'Upload',
                  iconActiveColor: AppColors.primary,
                  textColor: AppColors.primary,
                ),
                GButton(
                  icon: Iconsax.document,
                  text: 'Uploads',
                  iconActiveColor: AppColors.primary,
                  textColor: AppColors.primary,
                ),
                GButton(
                  icon: Iconsax.message_2,
                  text: 'Ai Chat',
                  iconActiveColor: AppColors.primary,
                  textColor: AppColors.primary,
                ),
              ],
              selectedIndex: _tabIndex,
              onTabChange: (index) {
                setState(() {
                  _tabIndex = index;
                });
                pageController.jumpToPage(index);
              },
            ),
          ),
        ),
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            _tabIndex = index;
          });
        },
        children: [
          HomeView(),
          UploadView(),
          UploadsListView(),
          AIChatView(),
        ],
      ),
    );
  }
}
