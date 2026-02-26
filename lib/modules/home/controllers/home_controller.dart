import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isOffline = true.obs;
  RxList<Map<String, dynamic>> upcomingStops = <Map<String, dynamic>>[
    {
      'title': 'Acme Corp HQ',
      'subtitle': 'HVAC Maintenance',
      'time': '10:00 AM',
      'address': '',
      'status': 'Syncing',
      'statusColor': 0xFFFFC107, // yellow
      'isNext': false,
      'offlineCompleted': true,
    },
    {
      'title': 'Apex Industries',
      'subtitle': '123 Maple St',
      'time': '12:30 PM',
      'address': '',
      'status': 'Next Stop',
      'statusColor': 0xFF00D4B4, // teal
      'isNext': true,
      'offlineCompleted': false,
    },
    {
      'title': 'Logistics Center B',
      'subtitle': '02:00 PM . Filter Replacement',
      'time': '02:00 PM',
      'address': '',
      'status': '',
      'statusColor': 0xFF00D4B4,
      'isNext': false,
      'offlineCompleted': false,
    },
    {
      'title': 'Downtown Retail',
      'subtitle': '04:30 PM . Emergency Repair',
      'time': '04:30 PM',
      'address': '',
      'status': '',
      'statusColor': 0xFF00D4B4,
      'isNext': false,
      'offlineCompleted': false,
    },
  ].obs;

  void dismissOfflineBanner() => isOffline.value = false;

  void addNewStop() {
    Get.snackbar('Add Stop', 'New stop feature coming soon');
  }
}