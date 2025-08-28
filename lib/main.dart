import 'package:calmira/bingings/general_bindings.dart';
import 'package:calmira/res/routes/app_routes.dart';
import 'package:calmira/res/routes/route_names.dart';
import 'package:calmira/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await GetStorage.init();

  runApp(const MyApp());
  // runApp(DevicePreview(
  //   builder: (context) => const MyApp(),
  // ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Calmira',
      //theme seetings
      theme: AppAppTheme.lightTheme(context),
      themeMode: ThemeMode.system,
      darkTheme: AppAppTheme.darkTheme(context),
      initialBinding: GeneralBindings(),
      //app routes
      getPages: AppRoutes.appPages,
      initialRoute: RouteNames.splash,
      debugShowCheckedModeBanner: false,
    );
  }
}
