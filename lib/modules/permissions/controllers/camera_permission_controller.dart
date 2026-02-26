import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class CameraPermissionController extends GetxController {
  final isRequestingPermission = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Check if permission already granted
    // _checkCameraPermission();
  }

  void allowAccess() async {
    isRequestingPermission.value = true;

    // Simulate permission request (real implementation would use permission_handler package)
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Implement actual camera permission request
    // final status = await Permission.camera.request();
    // if (status.isGranted) {
    //   Get.offAllNamed(AppRoutes.login);
    // }

    isRequestingPermission.value = false;

    // Navigate to login after permission granted
    Get.offAllNamed(AppRoutes.login);
  }

  void notNow() {
    // Navigate to login without camera permission
    // User can enable it later from settings
    Get.offAllNamed(AppRoutes.login);
  }
}
