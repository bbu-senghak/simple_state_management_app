import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/models/login/register_request.dart';
import '../../app/network/auth_service_impl.dart';

class RegisterController extends GetxController {
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var phoneNumberController = TextEditingController().obs;
  var emailController = TextEditingController().obs;
  var firstNameController = TextEditingController().obs;
  var lastNameController = TextEditingController().obs;
  var isLoading = false.obs;
  var authService = AuthServiceImpl();

  onRegister() async {
    var username = usernameController.value.text.trim();
    var password = passwordController.value.text;
    var phoneNumber = phoneNumberController.value.text.trim();
    var email = emailController.value.text.trim();
    var firstName = firstNameController.value.text.trim();
    var lastName = lastNameController.value.text.trim();


    if (username.isEmpty || password.isEmpty || phoneNumber.isEmpty || email.isEmpty) {
      Get.snackbar("Error", "Username, Password, Phone, and Email are required");
      return;
    }

    isLoading.value = true;
    try {
      RegisterRequest registerRequest = RegisterRequest(
        username: username,
        password: password,
        phoneNumber: phoneNumber,
        email: email,
        firstName: firstName,
        lastName: lastName,

      );
      var result = await authService.register(registerRequest);

      if (result['success'] == true) {
        Get.snackbar(
          "Success",
          "Registration successful! Please login.",
          backgroundColor: const Color(0xFF4CAF50), // Green color
          colorText: const Color(0xFFFFFFFF),
          snackPosition: SnackPosition.TOP,
        );
        _clearFields();
      } else {
        Get.snackbar("Error", result['message'] ?? "Registration failed");
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }

  _clearFields() {
    usernameController.value.clear();
    passwordController.value.clear();
    phoneNumberController.value.clear();
    emailController.value.clear();
    firstNameController.value.clear();
    lastNameController.value.clear();

  }
}
