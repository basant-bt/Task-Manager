import 'package:get/get.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;

  void login(String email, String password) async {
    isLoading.value = true;

    await Future.delayed(Duration(seconds: 2));

    if (email == "admin" && password == "1234") {
      Get.offAllNamed('/home');
    } else {
      Get.snackbar("Error", "Invalid credentials");
    }

    isLoading.value = false;
  }
}