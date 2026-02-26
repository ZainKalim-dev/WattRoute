import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StopNotesController extends GetxController {
  RxString notes = ''.obs;
  final int maxNotes = 500;

  RxString selectedStatus = ''.obs;

  void setStatus(String status) {
    selectedStatus.value = status;
  }

  void saveNotes() {
    if (notes.value.isEmpty) {
      Get.snackbar('Error', 'Please add some notes');
      return;
    }
    Get.snackbar(
      'Saved',
      'Notes saved successfully',
      backgroundColor: const Color(0xFF00D4B4),
      colorText: Colors.black,
    );
    Get.back();
  }

  void cancel() {
    Get.back();
  }

  void viewHistory() {
    Get.snackbar('History', 'Opening notes history');
  }
}
