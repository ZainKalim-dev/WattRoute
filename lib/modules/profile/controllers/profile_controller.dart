import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

class ProfileController extends GetxController {
  // Dummy data
  final RxMap<String, dynamic> userData = {
    'name': 'Alex Mercer',
    'team': 'Sales Team',
    'location': 'Northwest Territory',
    'stops': '12',
    'done': '4',
    'onTime': '98%',
    'email': 'alex.mercer@company.com',
    'employeeId': '#T-8842',
    'phone': '+1 (555) 012-3456',
    'appVersion': '2.4.0',
  }.obs;

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '$text copied to clipboard',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF00D4B4),
        colorText: Colors.black);
  }
}