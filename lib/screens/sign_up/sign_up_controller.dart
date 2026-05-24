import 'package:example/network_coller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();

  final isLoading = false.obs;

  final String _url =
      "https://vowel-frail-delouse.ngrok-free.dev/api/v1/auth/signup";

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.onClose();
  }

  Future<void> signup() async {
    try {
      final name = nameController.text.trim();
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      // Validation
      if (name.isEmpty) {
        Get.snackbar("Error", "Name cannot be empty");
        return;
      }

      if (email.isEmpty) {
        Get.snackbar("Error", "Email cannot be empty");
        return;
      }

      if (!GetUtils.isEmail(email)) {
        Get.snackbar("Error", "Please enter a valid email");
        return;
      }

      if (password.isEmpty) {
        Get.snackbar("Error", "Password cannot be empty");
        return;
      }

      if (password.length < 6) {
        Get.snackbar("Error", "Password must be at least 6 characters");
        return;
      }

      if (confirmPassword.isEmpty) {
        Get.snackbar("Error", "Confirm Password cannot be empty");
        return;
      }

      if (password != confirmPassword) {
        Get.snackbar("Error", "Passwords do not match");
        return;
      }

      final body = {
        "email": email,
        "password": password,
        "confirmPassword": confirmPassword,
        "name": name,
      };

      debugPrint("Signup Request Body: $body");

      isLoading.value = true;

      final response = await NetworkCaller().postRequest(_url, body: body);

      if (!response.isSuccess) {
        Get.snackbar(
          "Error",
          response.responseData?['message'] ?? "Signup failed",
        );
        return;
      }

      // Clear fields after successful signup
      clearFields();

      Get.snackbar(
        "Success",
        "Signup Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      debugPrint("Signup Error: $e");

      Get.snackbar(
        "Error",
        "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void clearFields() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    nameController.clear();
  }
}
