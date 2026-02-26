import 'package:get/get.dart';
import 'package:wattroute/modules/navigation/controller/active-navigation-controller.dart';
import 'package:wattroute/modules/navigation/controller/route-overview-controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RouteOverviewController>(() => RouteOverviewController());
    Get.lazyPut<ActiveNavigationController>(() => ActiveNavigationController());
  }
}