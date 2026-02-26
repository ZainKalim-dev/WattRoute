import 'package:get/get.dart';
import '../controllers/route_dashboard_controller.dart';

class RouteDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RouteDashboardController>(
      () => RouteDashboardController(),
    );
  }
}
