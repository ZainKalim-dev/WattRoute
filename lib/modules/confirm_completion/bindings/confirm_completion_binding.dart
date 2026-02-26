import 'package:get/get.dart';
import 'package:wattroute/modules/confirm_completion/controllers/confirm_completion_controller.dart';

class ConfirmCompletionBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ConfirmCompletionController());
  }
}
