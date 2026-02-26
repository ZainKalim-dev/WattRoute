import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ScheduleController extends GetxController {
  Rx<DateTime> focusedDay = DateTime.now().obs;
  Rx<DateTime?> selectedDay = DateTime.now().obs;

  Rx<CalendarFormat> calendarFormat = CalendarFormat.week.obs;
  RxInt calendarSegmentIndex = 0.obs;

  final RxList<Map<String, dynamic>> scheduledStops =
      <Map<String, dynamic>>[
    {
      'time': '09:30 AM',
      'title': 'Smith Residence',
      'subtitle': 'Filter Replacement',
      'location': '12 Maple Drive, Suburbs',
      'status': 'Completed',
      'statusColor': 0xFF5AC460,
      'inProgress': false,
    },
    {
      'time': '11:00 AM',
      'title': 'Residential Install',
      'subtitle': 'Full System Setup',
      'location': '44 Maple Dr, Springfield',
      'status': 'In Progress',
      'statusColor': 0xFFF6BE51,
      'inProgress': true,
    },
    {
      'time': '02:00 PM',
      'title': 'TechHub Office',
      'subtitle': 'Network Diagnostics',
      'location': '800 Innovation Blvd',
      'status': 'Scheduled',
      'statusColor': 0xFF5FB3E2,
      'inProgress': false,
    },
  ].obs;

  /// HEADER DATE
  String get formattedDate =>
      DateFormat('EEEE, MMM d').format(focusedDay.value);

  /// SAME DAY CHECK
  bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// WEEK DAYS (MON → SUN)
  List<DateTime> get currentWeekDays {
    final focused = focusedDay.value;
    final startOfWeek =
        focused.subtract(Duration(days: focused.weekday - 1));

    return List.generate(
      7,
      (index) => startOfWeek.add(Duration(days: index)),
    );
  }
}
