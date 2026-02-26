import 'package:get/get.dart';
import '../controllers/arrival_map_controller.dart';

class ArrivalMapBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ArrivalMapController>(
      () => ArrivalMapController(),
    );
  }
}
