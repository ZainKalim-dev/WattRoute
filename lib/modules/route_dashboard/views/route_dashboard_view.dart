import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/data/models/stop_model.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import '../controllers/route_dashboard_controller.dart';

class RouteDashboardView extends GetView<RouteDashboardController> {
  const RouteDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            SizedBox(height: 16.h),
            _progressCard(),
            const SizedBox(height: 16),
            _filterTabs(),
            const SizedBox(height: 16),
            // Expanded scrollable area for stop card + stops list
            Expanded(
              child: Obx(() {
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      // NEXT STOP CARD
                      _stopCard(
                        title: controller.nextStop.value.title,
                        address: controller.nextStop.value.address,
                        timeRange: controller
                            .nextStop
                            .value
                            .time, // use `time` instead of timeRange
                        infoText:
                            "Check stop details", // placeholder text if your model has no infoText
                        onNext: () {},
                        onDetails: () {},
                      ),

                      // LIST OF STOPS
                      _stopsList(),
                    ],
                  ),
                );
              }),
            ),
            // VIEW MAP BUTTON at bottom
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: GradientButton(
                text: "View Map",
                fontSize: 18.sp,
                onPressed: () {
                  // View Map logic
                },
                iconSize: 18.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Container(
            height: 40.h,
            width: 40.w,
            decoration: BoxDecoration(
              color: const Color(0xff103033),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: const Icon(Icons.local_shipping, color: Color(0xff25A1AB)),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Good Morning, Alex",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                ),
              ),
              Text(
                "Route ID #8832",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            height: 40.h,
            width: 40.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: const Color(0xff103033),
            ),
            child: const Icon(Icons.settings, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  // ================= PROGRESS CARD =================
  Widget _progressCard() {
    return Container(
      width: 350.w,
      height: 179.h,
      decoration: BoxDecoration(
        color: const Color(0xFF193B3E),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Daily Progress",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14.sp,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Container(
                  height: 28.h,
                  width: 84.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: const Color(0xff204E52),
                  ),
                  child: Center(
                    child: Text(
                      "62% Done",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Inter',
                        color: const Color(0xff25A1AB),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: const [
                Text(
                  "5",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                  ),
                ),
                Text(
                  " / 8",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                  ),
                ),
                Text(
                  ' Stops',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: Color(0xff25A1AB),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            LinearProgressIndicator(
              minHeight: 14,
              borderRadius: BorderRadius.circular(22.r),
              value: 0.62,
              backgroundColor: const Color(0xff162628),
              valueColor: const AlwaysStoppedAnimation(Color(0xff25A1AB)),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _progressLegend(Colors.green, '5 Completed'),
                _progressLegend(Colors.orange, '2 Pending'),
                _progressLegend(Colors.red, '1 Skipped'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _progressLegend(Color color, String text) {
    return Row(
      children: [
        Container(
          height: 10.h,
          width: 10.w,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        SizedBox(width: 7.w),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  // ================= FILTER TABS =================
  Widget _filterTabs() {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
        child: Row(
          children: [
            _tabButton("All Stops", 0),
            _tabButton("Pending", 1),
            _tabButton("Completed", 2),
          ],
        ),
      );
    });
  }

  Widget _tabButton(String title, int index) {
    final active = controller.selectedTab.value == index;
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Container(
          height: 40.h,
          width: 87.w,
          decoration: BoxDecoration(
            color: active ? const Color(0xff25A1AB) : const Color(0xFF204E52),
            borderRadius: BorderRadius.circular(51.r),
            border: active
                ? null
                : Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: active ? Colors.black : Colors.white,
                fontSize: 14,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= STOPS LIST =================
  Widget _stopsList() {
    return Obx(() {
      return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: controller.filteredStops.length,
        itemBuilder: (_, i) => _stopTile(controller.filteredStops[i]),
      );
    });
  }

  Widget _stopTile(StopModel stop) {
    Color statusColor = stop.status == StopStatus.done
        ? Colors.green
        : stop.status == StopStatus.pending
        ? Colors.orange
        : Colors.red;

    return Container(
      height: 70.h,
      width: 350.w,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF193B3E),
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: statusColor, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                '02:30',
                style: TextStyle(
                  color: Color(0xff00ECEE),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
              SizedBox(height: 10),
              Text(
                'AM',
                style: TextStyle(
                  color: Color(0xff00ECEE),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Container(width: 1, height: 50.h, color: Colors.white30),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      stop.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    _statusChip(stop.status),
                  ],
                ),
                Text(
                  stop.address,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(StopStatus status) {
    switch (status) {
      case StopStatus.done:
        return _chip("Done", Colors.green);
      case StopStatus.pending:
        return _chip("Pending", Colors.orange);
      case StopStatus.skipped:
        return _chip("Skipped", Colors.red);
    }
  }

  Widget _chip(String text, Color color) {
    return Container(
      height: 22.h,
      width: 65.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Updated _stopCard with left vertical teal bar
  Widget _stopCard({
    required String title,
    required String address,
    required String timeRange,
    required String infoText,
    required VoidCallback onNext,
    required VoidCallback onDetails,
  }) {
    const accentColor = Color(0xFF25A1AB);

    return Container(
      width: 350.w,
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: const Color(0xFF193B3E),
        borderRadius: BorderRadius.circular(14.r),
        border: Border(
          left: BorderSide(
            color: accentColor,
            width: 4.0,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 30.h,
                      width: 30.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff204E52),
                      ),
                      child: Icon(
                        Icons.location_on,
                        color: accentColor,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onNext,
                      child: Container(
                        height: 22.h,
                        width: 48.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFF204E52),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Text(
                            'Next',
                            style: TextStyle(
                              color: accentColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 44.w,),
                  child: Text(
                    address,
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Padding(
                  padding: EdgeInsets.only(left: 44.w),
                  child: Text(
                    timeRange,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                const Divider(color: Colors.white24, thickness: 1),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      infoText,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                    GestureDetector(
                      onTap: onDetails,
                      child: Text(
                        'Details',
                        style: TextStyle(
                          color: Color(0xff54A877),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}