import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';
import 'package:wattroute/widgets/botton_nav/route/route_progress_graph.dart';
import 'package:wattroute/widgets/botton_nav/route/stop_card.dart';
import 'package:wattroute/widgets/common/offline_banner.dart';

import '../controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            SizedBox(height: 20),
            _header(),
            SizedBox(height: 12.h),

            // Offline Banner
            Obx(
              () => controller.isOffline.value
                  ? OfflineBanner(onDismiss: controller.dismissOfflineBanner)
                  : const SizedBox.shrink(),
            ),

            // Route Progress Graph
            const RouteProgressGraph(),

            // Upcoming Stops
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upcoming Stops',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Obx(
                    () => Text(
                      '${controller.upcomingStops.where((s) => s['status'] != 'Syncing').length} Remaining',
                      style: TextStyle(
                        color: Color(0xff25A1AB),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: EdgeInsets.only(bottom: 20.h),
                  itemCount: controller.upcomingStops.length,
                  itemBuilder: (context, index) {
                    return StopCard(
                      stop: controller.upcomingStops[index],
                      index: index,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.addNewStop,
        backgroundColor: const Color(0xFF25A1AB),
        shape: const CircleBorder(), // <-- ensures circular shape
        child: Icon(Icons.add, color: Colors.black, size: 28.sp),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: const CustomBottomNavBar(
        currentIndex: 0,
      ), // Home = 0
    );
  }
}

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
              "Today’s Route",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
              ),
            ),
            Text(
              "Oct 24, 2023",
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
          child: Center(
            child: SvgPicture.asset(
              'assets/images/search.svg',
              height: 24.w,
              width: 24.w,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    ),
  );
}
