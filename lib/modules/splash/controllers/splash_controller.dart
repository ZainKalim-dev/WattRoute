import 'dart:async';
import 'package:get/get.dart';
import '../../../../core/routes/app_routes.dart';

class SplashController extends GetxController {
  // Animation values (observable for reactive UI if needed)
  final RxDouble fadeOpacity = 0.0.obs;
  final RxDouble scaleValue = 0.7.obs;

  Timer? _navigationTimer;

  @override
  void onInit() {
    super.onInit();
    _navigateAfterDelay();
  }

  void _navigateAfterDelay() {
    _navigationTimer = Timer(const Duration(seconds: 3), () {
      // Example dummy logic:
      // if (isLoggedIn) {
      //   Get.offAllNamed(AppRoutes.home);
      // } else if (hasLocationPermission) {
      //   Get.offAllNamed(AppRoutes.login);
      // } else {
      //   Get.offAllNamed(AppRoutes.enableLocation);
      // }

      // For testing, go to enable location screen first
      Get.offAllNamed(AppRoutes.login);
    });
  }

  @override
  void onClose() {
    _navigationTimer?.cancel();
    super.onClose();
  }
}
