

import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/routes/app_routes.dart';

class NotificationPermissionController extends GetxController {
  final isRequesting = false.obs;

  Future<void> enableNotifications() async {
    isRequesting.value = true;

    // Real permission request
    final status = await Permission.notification.request();

    isRequesting.value = false;

    if (status.isGranted) {
      Get.snackbar('Success', 'Notifications enabled!');
      Get.toNamed(AppRoutes.route); // Ya onboarding complete → home
    } else {
      Get.snackbar('Permission Denied', 'You can enable notifications later in settings');
      Get.toNamed(AppRoutes.route); // Skip karne pe bhi home pe jao
    }
  }

  void maybeLater() {
    // Skip karne pe direct home ya next screen
    Get.toNamed(AppRoutes.route);
  }
}
