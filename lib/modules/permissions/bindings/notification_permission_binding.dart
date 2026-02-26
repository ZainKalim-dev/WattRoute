import 'package:get/get.dart';
import 'package:wattroute/modules/permissions/controllers/notification-permission-controller.dart';
class NotificationPermissionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationPermissionController>(() => NotificationPermissionController());
  }
}