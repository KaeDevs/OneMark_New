import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:onemarks/App/routes/app_routes.dart';
import 'package:onemarks/App/services/network_service.dart';

import 'App/routes/app_pages.dart';
import 'App/themes/app_theme.dart';
import 'App/services/profile_service.dart';


Future<void> main() async {
  Get.put<NetworkController>(NetworkController(),permanent:true);
  // Initialize MVP services
  await Get.putAsync<ProfileService>(() async => await ProfileService().init(), permanent: true);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'One Marks',
      // showSemanticsDebugger: false,
      debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.system,
      initialRoute: AppRoutes.HOME,
      getPages: AppPages.routes,
    );
  }
}

