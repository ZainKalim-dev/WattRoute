import 'package:get/get.dart';
import 'package:wattroute/modules/schedule/controllers/schedule-Controller.dart';

class ScheduleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScheduleController>(() => ScheduleController());
  }
}