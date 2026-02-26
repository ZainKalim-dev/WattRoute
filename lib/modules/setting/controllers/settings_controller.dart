import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  // Navigation
  RxString defaultMapApp = 'Google'.obs;
  var isOfflineAccessEnabled = false.obs;

  // Voice Guidance
  RxBool voiceGuidance = true.obs;

  // CRM Sync
  RxBool crmSync = true.obs;
  RxString lastSync = 'Up to date • 2m ago'.obs;

  // Offline Access
  RxBool offlineAccess = false.obs;

  // Storage
  RxDouble storageUsed = 1200.0.obs; // MB
  final double totalStorage = 2048.0; // 2GB

  void changeMapApp(String app) {
    defaultMapApp.value = app;
  }

  void toggleVoiceGuidance() => voiceGuidance.toggle();

  void toggleCrmSync() {
    crmSync.toggle();
    if (crmSync.value) {
      lastSync.value = 'Up to date • just now';
    } else {
      lastSync.value = 'Sync paused';
    }
  }

  void toggleOfflineAccess() => offlineAccess.toggle();

  void clearCache() {
    storageUsed.value = 0.0;
    Get.snackbar(
      'Cache Cleared',
      'Storage cache cleared successfully',
      backgroundColor: const Color(0xFF00D4B4),
      colorText: Colors.black,
    );
  }
}
