import 'package:get/get.dart';
import 'package:wattroute/modules/auth/controllers/confirm-password-controller.dart';
import 'package:wattroute/modules/auth/controllers/forgot_password_controller.dart';
import 'package:wattroute/modules/auth/controllers/login_otp_controller.dart';
import '../controllers/login_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<ConfirmController>(() => ConfirmController());
    Get.lazyPut<LoginOtpController>(() => LoginOtpController());
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
  }
}
