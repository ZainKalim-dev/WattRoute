import 'package:get/get.dart';
import '../controllers/stop_details_controller.dart';

class StopDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(StopDetailsController());
  }
}
