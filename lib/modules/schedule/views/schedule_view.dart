import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:wattroute/modules/navigation/controller/route-overview-controller.dart';
import 'package:wattroute/modules/navigation/views/route-overview.dart';
import 'package:wattroute/modules/schedule/controllers/schedule-Controller.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';
import 'package:wattroute/widgets/common/dotted_line_painter.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import 'package:wattroute/widgets/common/reusable_segmented_button.dart';
import 'package:dotted_line/dotted_line.dart';

class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 12.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF193B3E),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.local_shipping,
                      color: Color(0xff25A1AB),
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 7.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Schedule',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Inter',
                        ),
                      ),
                      Obx(
                        () => Text(
                          controller.formattedDate,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white.withOpacity(0.7),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Container(
                        height: 22.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFF204E52),
                          borderRadius: BorderRadius.circular(37.r),
                          border: Border.all(color: Color(0xff25A1AB)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 6.w,
                              height: 6.w,
                              decoration: const BoxDecoration(
                                color: Color(0xFF25A1AB),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              'LIVE',
                              style: TextStyle(
                                color: const Color(0xFF25A1AB),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.asset('assets/images/iconProfile.png'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 5.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Obx(
                () => CustomSegmentedButton(
                  items: [
                    SegmentItem(
                      label: 'Week',
                      selectedColor: Color(0xFF131B1C),
                      selectedTextColor: Color(0xff25A1AB),
                    ),
                    SegmentItem(
                      label: 'Month',
                      selectedColor: Color(0xFF131B1C),
                      selectedTextColor: Color(0xff25A1AB),
                    ),
                  ],
                  selectedIndex: controller.calendarSegmentIndex.value,
                  onChanged: (index) {
                    controller.calendarSegmentIndex.value = index;
                    if (index == 0) {
                      controller.calendarFormat.value = CalendarFormat.week;
                    } else {
                      controller.calendarFormat.value = CalendarFormat.month;
                    }
                  },
                ),
              ),
            ),

            SizedBox(height: 15.h),

            Obx(() {
              if (controller.calendarFormat.value == CalendarFormat.week) {
                return _buildWeekCalendar(controller);
              }
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),

                child: TableCalendar(
                  daysOfWeekHeight: 40.h,
                  firstDay: DateTime.utc(2020),
                  lastDay: DateTime.utc(2030),
                  focusedDay: controller.focusedDay.value,
                  calendarFormat: CalendarFormat.month,
                  selectedDayPredicate: (day) =>
                      controller.isSameDay(controller.selectedDay.value, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    controller.selectedDay.value = selectedDay;
                    controller.focusedDay.value = focusedDay;
                  },
                  onPageChanged: (focusedDay) {
                    controller.focusedDay.value = focusedDay;
                  },
                  headerStyle: HeaderStyle(
                    titleCentered: true,
                    formatButtonVisible: false,
                    titleTextStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                    leftChevronIcon: Icon(
                      Icons.chevron_left,
                      color: Colors.white,
                      size: 21.sp,
                    ),
                    rightChevronIcon: Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                      size: 21.sp,
                    ),
                  ),
                  calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    defaultTextStyle: TextStyle(
                      color: Colors.white54,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    weekendTextStyle: TextStyle(
                      color: Colors.white70,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Color(0xFF25A1AB),
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: Colors.transparent,
                      // border: Border.all(color: Color(0xFF00D4B4), width: 2),
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(
                      color: Color(0xFF00D4B4),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                    ),
                    weekendStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: 3.h),
            Divider(),

            // Scheduled Stops Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Row(
                children: [
                  Text(
                    'Scheduled Stops (${controller.scheduledStops.length})',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.filter_list,
                    color: Color(0xff25A1AB),
                    size: 15.sp,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    'Filter',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xff25A1AB),
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),

            Expanded(
              child: Obx(() {
                if (controller.calendarSegmentIndex.value == 0) {
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: controller.scheduledStops.length,
                    itemBuilder: (context, index) {
                      final stop = controller.scheduledStops[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff193B3E),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(14.r),
                                    bottomLeft: Radius.circular(14.r),
                                  ),
                                ),
                                width: 50.w,
                                child: Column(
                                  children: [
                                    SizedBox(height: 16.h),
                                    Text(
                                      '09:30',
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Inter',
                                        color: Color(0xff25A1AB),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    SizedBox(
                                      height: 35,
                                      child: CustomPaint(
                                        painter: DottedLinePainter(
                                          color: Colors.white,
                                          dotSize: 1.8,
                                          spacing: 3.0,
                                        ),
                                        child: const SizedBox(),
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    if (index == 0)
                                      Text(
                                        'AM',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff25A1AB),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF193B3E),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(14.r),
                                      bottomRight: Radius.circular(14.r),
                                    ),
                                  ),
                                  padding: EdgeInsets.only(
                                    top: 14.w,
                                    bottom: 16.h,
                                    right: 16.w,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            stop['title'],
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Inter',
                                            ),
                                          ),
                                          const Spacer(),
                                          Container(
                                            height: 22.h,
                                            width: 77.w,
                                            decoration: BoxDecoration(
                                              color: Color(stop['statusColor']),
                                              borderRadius:
                                                  BorderRadius.circular(6.r),
                                            ),
                                            child: Center(
                                              child: Text(
                                                stop['status'],
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        stop['subtitle'],
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14.sp,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.location_on,
                                            size: 12.sp,
                                            color: Colors.white70,
                                          ),
                                          SizedBox(width: 6.w),
                                          Expanded(
                                            child: Text(
                                              stop['location'],
                                              style: TextStyle(
                                                color: Colors.white70,
                                                fontFamily: 'Inter',
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12.sp,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (stop['inProgress'] == true) ...[
                                        SizedBox(height: 12.h),
                                        Expanded(
                                          flex: 3,
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 12.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xff162628),
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons.location_on,
                                                            color: const Color(
                                                              0xff25A1AB,
                                                            ),
                                                            size: 16.sp,
                                                          ),
                                                          SizedBox(width: 6.w),
                                                          Text(
                                                            '44 Maple Dr',
                                                            style: TextStyle(
                                                              fontSize: 12.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  Colors.white,
                                                              fontFamily:
                                                                  'Inter',
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 2.h),
                                                      Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                              left: 20.w,
                                                            ),
                                                        child: Text(
                                                          'Springfield, IL 62704',
                                                          style: TextStyle(
                                                            fontSize: 10.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color:
                                                                Colors.white70,
                                                            fontFamily: 'Inter',
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  height: 36.w,
                                                  width: 36.w,
                                                  decoration: BoxDecoration(
                                                    color: Colors.black,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8.r,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                      'assets/images/singleIcon.svg',
                                                      height: 18.h,
                                                      width: 18.w,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 12.h),
                                        Row(
                                          children: [
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: GradientButton(
                                                radius: 12.r,
                                                height: 40.h,
                                                text: 'Complete Stop',
                                                icon: Icons.check_circle,
                                                onPressed: () {
                                                  Get.put<
                                                    RouteOverviewController
                                                  >(RouteOverviewController());
                                                  Get.to(
                                                    () =>
                                                        const RouteOverviewView(),
                                                  );
                                                },
                                              ),
                                            ),
                                            SizedBox(width: 12.w),
                                            Container(
                                              height: 40.w,
                                              width: 40.w,
                                              decoration: BoxDecoration(
                                                color: Color(0xff25A1AB),
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  Icons.more_vert,
                                                  color: Colors.black
                                                      .withOpacity(0.4),
                                                  size: 24.sp,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
                // MONTH VIEW - Naya UI (screenshot jaisa)
                else {
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: controller.scheduledStops.length,
                    itemBuilder: (context, index) {
                      final stop = controller.scheduledStops[index];
                      final isCompleted = stop['status'] == 'Completed';

                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF193B3E),
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border(
                              left: BorderSide(
                                color: isCompleted
                                    ? Color(0xFF5AC460)
                                    : Color(0xffF6BE51),
                                width: 5.w,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(
                                  16.w,
                                  16.h,
                                  16.w,
                                  8.h,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.access_time_filled_outlined,
                                          size: 12.sp,
                                          color: Colors.white54,
                                        ),
                                        SizedBox(width: 5.w),
                                        Text(
                                          stop['timeRange'] ??
                                              '09:00 - 10:30 AM',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Inter',
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      height: 22.h,
                                      width: 57.w,

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          6.r,
                                        ),
                                        color: isCompleted
                                            ? Color(0xFFF6BE51)
                                            : Color(0xFF5AC460),
                                      ),
                                      child: Center(
                                        child: Text(
                                          stop['status'] ?? 'Pending',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Text(
                                  stop['title'] ?? 'HVAC Repair Unit 4B',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Text(
                                  stop['location'] ??
                                      '123 Main Street, Downtown District',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                // child: Divider(color: Colors.white54),
                              ),
                              if (isCompleted) ...[
                                SizedBox(height: 12.h),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: Image.asset(
                                      'assets/images/Rectangle11853.png', // apni image daal do
                                      height: 140.h,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                              if (!isCompleted) ...[
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                  ),
                                  child: Divider(color: Colors.white54),
                                ),
                              ],
                              Padding(
                                padding: EdgeInsets.all(16.w),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          // Details action
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.info,
                                              size: 14.sp,
                                              color: Colors.white54,
                                            ),
                                            SizedBox(width: 5.w),
                                            Text(
                                              'Details',
                                              style: TextStyle(
                                                color: Colors.white54,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Inter',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    Container(
                                      height: 30.h,
                                      width: 1,
                                      color: Colors.white54,
                                    ),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          // Navigate action
                                        },
                                        child: Row(
                                          mainAxisAlignment: .center,
                                          children: [
                                            // Icon(Icons.arro)
                                            SvgPicture.asset(
                                              'assets/images/loc.svg',
                                            ),
                                            SizedBox(width: 5.w),
                                            Text(
                                              'Navigate',
                                              style: TextStyle(
                                                color: Color(0xff25A1AB),
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Inter',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 5),
    );
  }
}

Widget _buildWeekCalendar(ScheduleController controller) {
  return Obx(
    () => Container(
      padding: EdgeInsets.all(12.w),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: controller.currentWeekDays.map((day) {
            final isSelected = controller.isSameDay(
              controller.selectedDay.value,
              day,
            );
            return Padding(
              padding: EdgeInsets.only(left: 12.w),
              child: GestureDetector(
                onTap: () {
                  controller.selectedDay.value = day;
                  controller.focusedDay.value = day;
                },
                child: Container(
                  width: 50.w,
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF25A1AB)
                        : const Color(0xFF1E4A4D),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat('EEE').format(day).toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.white70,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        day.day.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.white : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ),
  );
}
