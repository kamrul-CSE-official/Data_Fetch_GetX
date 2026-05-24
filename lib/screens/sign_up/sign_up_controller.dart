import 'package:example/network_coller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class SignupController extends GetxController {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final confirmpasswordcontroller = TextEditingController();
  final namecontroller = TextEditingController();

  Future<void> signup() async {
    try {
      final url =
          "https://vowel-frail-delouse.ngrok-free.dev/api/v1/auth/signup";

      final response = await NetworkCaller().postRequest(
        url,

        body: {
          "email": emailcontroller.text.trim(),
          "password": passwordcontroller.text.trim(),
          "name": namecontroller.text.trim(),
        },
      );

      if (!response.isSuccess) {
        Get.snackbar(
          "Error",
          response.responseData['message'] ?? "Invalid credentials",
        );
        return;
      }

      Get.snackbar("Success", "Signup Successful");
    } catch (e) {
      Get.snackbar("Error", "Signup failed");
    } finally {
      Get.snackbar("Error", "Signup failed");
    }
  }
}
