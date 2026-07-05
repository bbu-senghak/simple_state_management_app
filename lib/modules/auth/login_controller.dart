import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../app/models/login/login_request.dart';
import '../../app/models/login/login_response.dart';
import '../../app/network/auth_service_impl.dart';
import '../../data/local/user_data_local.dart';
import '../startup/splash_view.dart';

class LoginController extends GetxController {
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var isLoading = false.obs;
  var authService = AuthServiceImpl();

  onLogin() async {
    var username = usernameController.value.text.trim();
    var password = passwordController.value.text;

    if (username.isEmpty) {
      Get.snackbar("Error", "Username is required");
      return;
    }

    if (password.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return;
    }

    isLoading.value = true;
    try {
      LoginRequest loginRequest = LoginRequest(
        password: password,
        phoneNumber: username,
      );
      LoginResponse response = await authService.login(loginRequest);

      if (response.user != null) {
        Get.snackbar("Success", "Login success");
        UserDataLocal.saveAccessToken(response.accessToken ?? "");
        UserDataLocal.saveRefreshAccess(response.refreshToken ?? "");
        Get.offAll(SplashView());
      } else {
        Get.snackbar("Error", "Login fail: Invalid credentials or server error");
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
