import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class LocationPermissionController extends GetxController {
  final isRequestingPermission = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Check if permission already granted
    // _checkLocationPermission();
  }

  void allowAccess() async {
    isRequestingPermission.value = true;

    // Simulate permission request (real implementation would use permission_handler package)
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Implement actual location permission request
    // final status = await Permission.location.request();
    // if (status.isGranted) {
    //   Get.offAllNamed(AppRoutes.enableCamera);
    // }

    isRequestingPermission.value = false;

    // Navigate to camera permission after location permission granted
    Get.offAllNamed(AppRoutes.enableCamera);
  }

  void notNow() {
    // Navigate to camera permission without location permission
    // User can enable it later from settings
    Get.offAllNamed(AppRoutes.enableCamera);
  }
}
