import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:simple_state_management_app/app/models/login/LoginRequest.dart';
import 'package:simple_state_management_app/app/network/api_client_impl.dart';
import 'package:simple_state_management_app/data/local/user_data_local.dart';
import 'package:simple_state_management_app/modules/startup/splash_view.dart';
import 'package:simple_state_management_app/screens/product/product_screen.dart';

class LoginController extends GetxController {
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var isLoading = false.obs;
  var apiClient = ApiClientImpl();

  onLogin() async {
    var username = usernameController.value.text;
    var password = passwordController.value.text;

    if (username.isEmpty) {
      Get.snackbar("Error", "Username is required");
      return;
    }

    if (password.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return;
    }
    //
    LoginRequest loginRequest = LoginRequest(
      password: password,
      phoneNumber: username,
    );
    var response = await apiClient.login(loginRequest);
    if (response.user != null) {
      Get.snackbar("Success", "Login success");
      UserDataLocal.saveAccessToken(response.accessToken!);
      UserDataLocal.saveRefreshAccess(response.refreshToken!);
      Get.offAll(SplashView());
    } else {
      Get.snackbar("Success", "Login fail");
    }
  }
}
