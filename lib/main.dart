import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/core/theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final themeMode = ThemeMode.system.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          title: 'Task Manager',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode.value,
          initialRoute: Routes.LOGIN,
          getPages: AppPages.routes,
        ));
  }
}