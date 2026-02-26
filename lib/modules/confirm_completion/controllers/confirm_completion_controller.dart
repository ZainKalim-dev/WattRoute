import 'package:get/get.dart';

class ConfirmCompletionController extends GetxController {
  RxBool isCompleted = false.obs;

  void markCompleted() {
    isCompleted.value = true;
    Get.snackbar('Completed', 'Stop marked as completed');
  }

  void editSummary() {
    Get.snackbar('Edit', 'Edit summary details');
  }
}
