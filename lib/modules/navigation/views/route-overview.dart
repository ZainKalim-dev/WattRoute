import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wattroute/modules/navigation/controller/route-overview-controller.dart';
import 'package:wattroute/modules/navigation/views/active-navigation-view.dart';

class RouteOverviewView extends StatelessWidget {
  const RouteOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RouteOverviewController());

    return Scaffold(
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: RouteOverviewController.initialPosition,
            onMapCreated: controller.onMapCreated,
            markers: controller.markers,
            polylines: controller.polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            style: _darkMapStyle,
          ),

          // Top App Bar
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF103033),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Get.back(),
                    ),
                  ),

                  // Route Number Badge
                  Container(
                    height: 40.h,
                    width: 130.w,
                    // padding: EdgeInsets.symmetric(
                    //   horizontal: 20.w,
                    //   vertical: 12.h,
                    // ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF103033),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(
                          Icons.local_shipping,
                          color: const Color(0xFF25A1AB),
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Obx(
                          () => Text(
                            controller.routeNumber.value,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Menu Button
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF103033),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Route Info Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 302.h,
              width: 390.w,
              decoration: BoxDecoration(
                color: const Color(0xFF162628),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 10.h,
                    left: 24.w,
                    right: 24.w,
                    // bottom: 24.w,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 44.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      ),
                      // Title Row with Badge
                      SizedBox(height: 15.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today\'s Route',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontFamily: 'Inter',
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Obx(
                                () => Row(
                                  children: [
                                    Text(
                                      controller.routeDate.value,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontFamily: 'Poppins',
                                        color: const Color(0xFF25A1AB),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      '•',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontFamily: 'Poppins',
                                        color: const Color(0xFF25A1AB),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      controller.routeStatus.value,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'Poppins',
                                        color: const Color(0xFF5DAAAA),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          // On Track Badge
                          Obx(
                            () => Padding(
                              padding: EdgeInsets.only(left: 15, top: 10.h),
                              child: Container(
                                height: 22.h,
                                width: 71.w,
                                decoration: BoxDecoration(
                                  color: const Color(0xffF6BE51),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Center(
                                  child: Text(
                                    controller.statusBadge.value,
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      fontFamily: 'Inter',
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 14.h),

                      // Stats Cards
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.flag,
                              label: 'Stops',
                              value: controller.totalStops.value,
                              controller: controller,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.access_time_filled_sharp,
                              label: 'Est. Time',
                              value: controller.estimatedTime.value,
                              controller: controller,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildStatCard(
                              // icon: Icons.route,
                              svgPath: 'assets/images/fluent.svg',
                              label: 'Miles',
                              value: controller.totalMiles.value,
                              controller: controller,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15.h),

                      // Buttons Row
                      Row(
                        children: [
                          // Refresh Button
                          Container(
                            width: 54.w,
                            height: 54.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFF25A1AB),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.refresh,
                                color: Colors.white,
                              ),
                              onPressed: controller.refreshRoute,
                            ),
                          ),
                          SizedBox(width: 12.w),

                          // Start Navigation Button
                          Expanded(
                            child: SizedBox(
                              height: 54.h,
                              child: ElevatedButton(
                                // onPressed: controller.startNavigation,
                                onPressed: () {
                                  Get.put(ActiveNavigationView());
                                  Get.to(ActiveNavigationView());
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                                child: Ink(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF3B82C4),
                                        Color(0xFF5BA88E),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Container(
                                    alignment: Alignment.center,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        // Icon(
                                        //   Icons.navigation,
                                        //   color: Colors.white,
                                        //   size: 20.sp,
                                        // ),
                                        SvgPicture.asset(
                                          'assets/images/navigation.svg',
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          'Start Navigation',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: 'Inter',
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    IconData? icon, // optional: Material icon
    String?
    svgPath, // optional: SVG asset path (e.g. 'assets/icons/distance.svg')
    required String label,
    required String value,
    required RouteOverviewController controller,
  }) {
    return Container(
      width: 110.w,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xFF2D5454),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Color(0xff25A1AB).withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Icon ya SVG — sirf ek hi dikhega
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

          SizedBox(height: 5.h),

          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              fontFamily: 'Inter',
              color: Colors.white60,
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
        ],
      ),
    );
  }

  String get _darkMapStyle => '''
  [
    {
      "elementType": "geometry",
      "stylers": [{"color": "#242f3e"}]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#242f3e"}]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#746855"}]
    }
  ]
  ''';
}
