import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wattroute/modules/schedule/controllers/schedule-Controller.dart';
import 'package:wattroute/modules/schedule/views/schedule_view.dart';
import 'package:wattroute/widgets/common/dotted_line_painter.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import 'package:wattroute/widgets/common/reusable_segmented_button.dart';
import '../controllers/route_controller.dart';

class RouteView extends StatelessWidget {
  const RouteView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RouteController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: Column(
          children: [
            // Top Header
            _buildHeader(),
            Divider(),

            // Date and Day Selection
            _buildDateSelector(controller),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),

                    // Route Progress Section
                    _buildRouteProgress(controller),

                    SizedBox(height: 14.h),

                    // Upcoming Stops Section
                    _buildUpcomingStops(controller),

                    SizedBox(height: 100.h), // Space for bottom button
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Start Route Button
      bottomNavigationBar: _buildStartRouteButton(controller),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 40.h,
                width: 40.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF103033),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.local_shipping,
                  color: const Color(0xFF25A1AB),
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white.withOpacity(0.7),
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Text(
                    'Tech #402',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Image.asset('assets/images/iconProfile.png'),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector(RouteController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wednesday, Oct 24',
            style: TextStyle(
              fontSize: 26.sp,
              // fontFamily: 'Gilroy',
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16.h),
          Obx(
            () => CustomSegmentedButton(
              items: [
                SegmentItem(
                  label: 'Today',
                  selectedColor: Color(0xFF131B1C), // turquoise
                  selectedTextColor: Color(0xff25A1AB),
                ),
                SegmentItem(
                  label: 'Tomorrow',
                  selectedColor: Color(0xFF131B1C), // orange
                  selectedTextColor: Color(0xff25A1AB),
                ),
              ],
              selectedIndex: controller.selectedIndex.value,
              onChanged: controller.onSegmentChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateButton(String text, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.grey[900]
              : Colors.grey[800]?.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00BFA5).withOpacity(0.3)
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16.sp,
              fontFamily: 'raleway',
              color: isSelected ? const Color(0xFF00BFA5) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRouteProgress(RouteController controller) {
    return Container(
      padding: EdgeInsets.only(top: 20.h),
      decoration: BoxDecoration(
        color: Color(0xff193B3E),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h),
            child: Text(
              'Route Progress',
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                color: Colors.white60,
              ),
            ),
          ),
          // SizedBox(height: 12.h),
          Obx(
            () => Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: Row(
                children: [
                  Text(
                    '${controller.completedStops.value} ',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Text('/'),
                  Text(
                    ' ${controller.totalStops.value}',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Stops',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: Color(0xff25A1AB),
                    ),
                  ),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff204E52),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    width: 53.w,
                    height: 28.h,
                    child: Center(
                      child: Text(
                        '${controller.progressPercentage.toStringAsFixed(0)}%',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: const Color(0xFF25A1AB),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Obx(
            () => Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22.r),
                child: LinearProgressIndicator(
                  value: controller.progressPercentage / 100,
                  minHeight: 14.h,
                  backgroundColor: Color(0xff162628),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF25A1AB),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Divider(color: Colors.white54),
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProgressCard(
                // icon: Icons.calendar_today,
                svgPath: 'assets/images/calicon.svg',
                value: '${controller.remainingStops.value}',
                label: 'Remaining',
              ),
              Container(width: 1, height: 90, color: Colors.white54),
              _buildProgressCard(
                icon: Icons.access_time_filled,
                value: controller.estimatedTime.value,
                label: 'Est. Time',
              ),
              Container(width: 1, height: 90, color: Colors.white54),
              _buildProgressCard(
                icon: Icons.route,
                value: controller.distance.value,
                label: 'Distance',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard({
    IconData? icon, // optional: Material icon
    String? svgPath, // optional: SVG asset path (e.g. 'assets/icons/speed.svg')
    required String label,
    required String value,
    bool showAvg = false,
    String? avgValue,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12.w),
        margin: EdgeInsets.symmetric(horizontal: 4.w),

        child: Column(
          children: [
            if (svgPath != null && svgPath.isNotEmpty)
              SvgPicture.asset(
                svgPath,
                width: 20.w,
                height: 20.h,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF25A1AB),
                  BlendMode.srcIn,
                ),
              )
            else if (icon != null)
              Icon(icon, color: const Color(0xFF25A1AB), size: 20.sp),

            SizedBox(height: 8.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                fontFamily: 'Inter',
              ),
            ),

            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: Colors.white,
              ),
            ),

            // AVG sirf tab dikhega jab showAvg true ho
            if (showAvg && avgValue != null && avgValue.isNotEmpty) ...[
              SizedBox(height: 4.h),
              Text(
                'AVG $avgValue',
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: const Color(0xFF25A1AB),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingStops(RouteController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upcoming Stops',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: Colors.white,
              ),
            ),
            TextButton(
              onPressed: controller.viewMap,
              child: Text(
                'View Map',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'raleway',
                  color: const Color(0xFF25A1AB),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        _buildStopItem(
          index: 0,
          time: '09:30',
          name: 'Apex Industries',
          description: 'HVAC Maintenance - Unit 4B',
          address: '4582 Industrial Pkwy, West Wing',
          buttonText: 'Next',
          buttonColor: const Color(0xFF204E52),
          buttonTextColor: Color(0xff25A1AB),
          controller: controller,
          isLast: false,
        ),
        SizedBox(height: 16.h),
        _buildStopItem(
          index: 1,
          time: '11:00',
          name: 'Smith Residence',
          description: 'Filter Replacement',
          address: '12 Maple Drive, Subrubs',
          buttonText: 'Scheduled',
          buttonColor: const Color(0xFF5FB3E2),
          controller: controller,
          isLast: false,
        ),
        SizedBox(height: 16.h),
        _buildStopItem(
          index: 2,
          time: '02:30',
          name: 'TechHub Office',
          description: 'Network Diagnostics',
          address: '800 innovation Blvd, Floor 3',
          buttonText: 'Scheduled',
          buttonColor: const Color(0xff5FB3E2),
          controller: controller,
          isLast: true,
        ),
      ],
    );
  }

  Widget _buildStopItem({
    required int index,
    required String time,
    required String name,
    required String description,
    required String address,
    required String buttonText,
    Color buttonColor = const Color(
      0xFF25A1AB,
    ), // default cyan (original jaisa)
    Color buttonTextColor = Colors.white, // default white
    required RouteController controller,
    required bool isLast,
  }) {
    return IntrinsicHeight(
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
                  time, 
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
                Text(
                  'AM', // agar dynamic chahiye to parameter add kar sakte hain
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff25A1AB),
                  ),
                ),
              ],
            ),
          ),
          // Stop content
          Expanded(
            child: Container(
              width: 346.w,
              padding: EdgeInsets.only(
                top: 16.h,
                bottom: 16.h,
                right: 16.w,
                left: 7.w,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(14.r),
                  bottomRight: Radius.circular(14.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              description,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withOpacity(0.7),
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: buttonColor, // ← yahan se dynamic control
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          buttonText,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color:
                                buttonTextColor, // ← yahan se text color dynamic
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 12.sp,
                        color: Colors.white.withOpacity(0.5),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          address,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withOpacity(0.5),
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartRouteButton(RouteController controller) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(color: const Color(0xFF162628)),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 54.h,

          child: GradientButton(
            text: "Start Route",
            fontSize: 18.sp,
            onPressed: () {
              Get.put(ScheduleController());
              Get.to(ScheduleView());
            },
          ),
        ),
      ),
    );
  }
}
