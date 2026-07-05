import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simple_state_management_app/modules/auth/register_controller.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    var registerController = Get.put(RegisterController());
    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.cyan,
          title: Text("Register", style: TextStyle(color: Colors.white)),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              _buildTextField(
                controller: registerController.usernameController.value,
                hint: "Username",
              ),
              SizedBox(height: 15),
              _buildTextField(
                controller: registerController.passwordController.value,
                hint: "Password",
                obscure: true,
              ),
              SizedBox(height: 15),
              _buildTextField(
                controller: registerController.phoneNumberController.value,
                hint: "Phone Number",
              ),
              SizedBox(height: 15),
              _buildTextField(
                controller: registerController.emailController.value,
                hint: "Email Address",
              ),
              SizedBox(height: 15),
              _buildTextField(
                controller: registerController.firstNameController.value,
                hint: "First Name",
              ),
              SizedBox(height: 15),
              _buildTextField(
                controller: registerController.lastNameController.value,
                hint: "Last Name",
              ),
              SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  registerController.onRegister();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.cyan,
                  ),
                  child: Center(
                    child: registerController.isLoading.value
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Register",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }
}
