import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_routes.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController(text: 'hannah.green@test.com');
  final isSending = false.obs;

  void sendCode() {
    if (emailController.text.isEmail) {
      isSending.value = true;
      // Simulate send code
      Future.delayed(const Duration(seconds: 2), () {
        isSending.value = false;
        Get.snackbar('Success', 'OTP sent to your email');
        // Real mein yahan OTP screen pe redirect kar sakte ho
        Get.toNamed(AppRoutes.forgotOtp);
      });
    } else {
      Get.snackbar('Error', 'Enter valid email');
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}