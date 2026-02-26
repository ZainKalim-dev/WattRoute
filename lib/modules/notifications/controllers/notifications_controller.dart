import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsController extends GetxController {
  RxString selectedTab = 'All'.obs;

  final RxList<Map<String, dynamic>> notifications = <Map<String, dynamic>>[
    {
      'section': 'TODAY',
      'title': 'New Stop Assigned',
      'description':
          'Ticket #402 at 123 Main St added to your route. Priority High.',
      'time': '2 min ago',
      'icon': Icons.location_on,
      'svg': null,
      'color': const Color(0xFF00D4B4),
      'unread': true,
      'type': 'urgent',
    },
    {
      'section': 'TODAY',
      'title': 'Schedule Changed',
      'description': 'Route optimized due to heavy traffic on I-95. Delay 15m.',
      'time': '1 hour ago',
      'icon': Icons.access_time_filled,
      'svg': null,
      'color': const Color(0xFFFF5722),
      'unread': true,
      'type': 'updates',
    },
    {
      'section': 'TODAY',
      'title': 'Customer Note Updated',
      'description': 'TGate code changed for Smith Residence (Stop #4).',
      'time': '2 min ago',
      'icon': null,
      'svg': 'assets/images/edit-note.svg',
      'color': const Color(0xFF5DB3E2),
      'unread': true,
      'type': 'urgent',
    },
    {
      'section': 'YESTERDAY',
      'title': 'Route Completed',
      'description': 'You completed all assigned stops.',
      'time': 'Yesterday 5:30 PM',
      'icon': Icons.check_circle, // ✅ FIXED
      'svg': null,
      'color': const Color(0xFF5DB3E2),
      'unread': false,
      'type': 'updates',
    },
    {
      'section': 'YESTERDAY',
      'title': 'Inventory Low',
      'description': 'Filter Type-B is running low.',
      'time': 'Yesterday 9:00 AM',
      'icon': null,
      'svg': 'assets/images/Vectorbox.svg',
      'color': const Color(0xFFFF9800),
      'unread': false,
      'type': 'urgent',
    },
  ].obs;

  RxList<Map<String, dynamic>> get filteredNotifications {
    if (selectedTab.value == 'All') return notifications;
    if (selectedTab.value == 'Urgent') {
      return notifications.where((n) => n['type'] == 'urgent').toList().obs;
    }
    return notifications.where((n) => n['type'] == 'updates').toList().obs;
  }

  void changeTab(String tab) {
    selectedTab.value = tab;
  }

  void markAllRead() {
    for (var n in notifications) {
      n['unread'] = false;
    }
    notifications.refresh();
  }
}
