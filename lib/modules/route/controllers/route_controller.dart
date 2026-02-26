import 'package:get/get.dart';

class RouteController extends GetxController {
  // 0 = Today, 1 = Tomorrow
  final selectedIndex = 0.obs;

  final completedStops = 2.obs;
  final totalStops = 8.obs;
  final remainingStops = 6.obs;
  final estimatedTime = '4h 15m'.obs;
  final distance = '124 Mi'.obs;

  void onSegmentChanged(int index) {
    selectedIndex.value = index;
  }

  String get selectedDate =>
      selectedIndex.value == 0 ? 'Today' : 'Tomorrow';

  double get progressPercentage {
    return (completedStops.value / totalStops.value) * 100;
  }

  void startRoute() {
    Get.snackbar('Route Started', 'Navigation has begun');
  }

  void viewMap() {
    Get.snackbar('Map View', 'Opening map...');
  }

  void handleStopAction(int stopIndex) {
    Get.snackbar('Stop Action', 'Processing stop ${stopIndex + 1}');
  }
}
