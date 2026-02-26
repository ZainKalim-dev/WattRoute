import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/app_routes.dart';

class LoginOtpController extends GetxController {
  final pinController = TextEditingController();
  final isVerifying = false.obs;

  void verifyOtp() {
    if (pinController.text.length == 6) {
      isVerifying.value = true;
      // Simulate verification
      Future.delayed(const Duration(seconds: 2), () {
        isVerifying.value = false;
        // Success → home pe redirect (real mein API call + token save)
        Get.offAllNamed(AppRoutes.enableLocation);
      });
    } else {
      Get.snackbar('Error', 'Please enter 6-digit code');
    }
  }

  @override
  void onClose() {
    pinController.dispose();
    super.onClose();
  }
}