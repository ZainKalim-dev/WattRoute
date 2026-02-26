import 'package:get/get.dart';
import '../controllers/camera_permission_controller.dart';
import '../controllers/location_permission_controller.dart';

class PermissionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocationPermissionController>(
      () => LocationPermissionController(),
    );
    Get.lazyPut<CameraPermissionController>(() => CameraPermissionController());
  }
}
