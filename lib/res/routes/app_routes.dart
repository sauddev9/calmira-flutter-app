import 'package:get/get.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/views/splash/splash_view.dart';
import 'package:calmira/views/login/login_view.dart';
import 'package:calmira/views/signup/signup_view.dart';
import 'package:calmira/views/home/home_view.dart';
import 'package:calmira/views/uploads/upload_view.dart';
import 'package:calmira/views/uploads/uploads_list_view.dart';
import 'package:calmira/views/chat/ai_chat_view.dart';
import 'package:calmira/views/navbar/navbar.dart';

class AppRoutes {
  static final appPages = [
    GetPage(
      name: RouteNames.splash,
      page: () => const SplashView(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: RouteNames.navbar,
      page: () => const Navbar(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.login,
      page: () => LoginView(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.signUp,
      page: () => SignupView(),
      transition: Transition.fade,
      popGesture: true,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.home,
      page: () => HomeView(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.upload,
      page: () => const UploadView(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.uploadsList,
      page: () => const UploadsListView(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    GetPage(
      name: RouteNames.chat,
      page: () => const AIChatView(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
  ];
}
