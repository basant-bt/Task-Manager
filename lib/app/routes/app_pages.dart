import 'package:get/get.dart';
import '../modules/auth/login_view.dart';
import '../modules/auth/login_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/home/home_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
  ];
}