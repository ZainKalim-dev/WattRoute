import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wattroute/modules/navigation/controller/active-navigation-controller.dart';
import 'package:wattroute/modules/stop_details/controllers/stop_details_controller.dart';
import 'package:wattroute/modules/stop_details/views/stop_details_view.dart';

class ActiveNavigationView extends StatelessWidget {
  const ActiveNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ActiveNavigationController());

    return Scaffold(
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: ActiveNavigationController.initialPosition,
            onMapCreated: controller.onMapCreated,
            markers: controller.markers,
            polylines: controller.polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: false,
            style: _darkMapStyle,
          ),

          // Top Bar
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  // Menu Button
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF103033),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: 15.w),

                  // App Name Badge
                  Container(
                    height: 40.h,
                    width: 82.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF103033),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        'TECH APP',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 70.w),

                  // Speed Indicators
                  Row(
                    children: [
                      // Speed Limit
                      Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: Colors.red, width: 2),
                        ),
                        child: Center(
                          child: Obx(
                            () => Text(
                              controller.speedLimit.value,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontFamily: 'Poppins',
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      // Current Speed
                      Container(
                        height: 40.h,
                        width: 75.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFF103033),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                controller.currentSpeed.value,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontFamily: 'Poppins',
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'mph',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins',
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Turn Instruction Card
          Positioned(
            top: 120.h,
            left: 16.w,
            right: 16.w,
            child: Container(
              width: 344.w,
              height: 131.h,
              decoration: BoxDecoration(
                color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(14.r),
                border: Border(
                  left: BorderSide(color: const Color(0xFF25A1AB), width: 6.w),
                ),
              ),
              child: Row(
                children: [
                  // Turn Icon
                  Container(
                    width: 85.w,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF204C50),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.r),
                        bottomLeft: Radius.circular(16.r),
                      ),
                    ),
                    child: Icon(
                      Icons.turn_right,
                      color: const Color(0xFF25A1AB),
                      size: 48.sp,
                    ),
                  ),
                  SizedBox(width: 20.w),
                  // Instruction Text
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        Obx(
                          () => RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: controller.distance.value,
                                  style: TextStyle(
                                    fontSize: 38.sp,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Inter',
                                    color: const Color(0xFF25A1AB),
                                  ),
                                ),
                                TextSpan(
                                  text: ' ft',
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: const Color(0xFF25A1AB),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Obx(
                          () => Text(
                            controller.instruction.value,
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Obx(
                          () => Text(
                            controller.streetName.value,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              color: Colors.white60,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Recenter Button (bottom right)
          Positioned(
            bottom: 360.h,
            right: 16.w,
            child: InkWell(
              onTap: () {
                controller.recenterMap;
              },
              child: Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF103033),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/navigation-fill.svg',
                    height: 24.h,
                    width: 24.w,
                    fit: BoxFit.cover,
                  ),
                ),
                // IconButton(
                //   icon: Icon(
                //     Icons.my_location,
                //     color: const Color(0xFF25A1AB),
                //     size: 24.sp,
                //   ),
                //   onPressed: controller.recenterMap,
                // ),
              ),
            ),
          ),

          // Bottom Sheet - Next Stop Info
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 345.h,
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
                    top: 15.h,
                    left: 20.w,
                    right: 20.w,
                    bottom: 20.w,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Drag Handle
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
                      SizedBox(height: 10.h),

                      // Next Stop Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Next Stop',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Poppins',
                              color: const Color(0xFF25A1AB),
                            ),
                          ),
                          Obx(
                            () => controller.isVipClient.value
                                ? Container(
                                    height: 22.h,
                                    width: 71.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF6BE51),
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'VIP CLIENT',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontFamily: 'Inter',
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),

                      SizedBox(height: 3.h),

                      // Stop Title - FIXED (uses observable)
                      Obx(
                        () => Text(
                          controller.nextStopTitle.value,
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // Address - FIXED (VerticalDivider instead of Divider)
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 13.sp,
                            color: Colors.white.withOpacity(0.5),
                          ),
                          VerticalDivider(
                            width: 12.w,
                            thickness: 1.5,
                            color: Colors.white.withOpacity(0.4),
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Obx(
                              () => Text(
                                controller.nextStopAddress.value,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontFamily: 'Poppinsr',
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8.h),
                      Divider(),
                      SizedBox(height: 8.h),

                      // ETA Info Cards
                      Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF204E52),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: const Color(0xff25A1AB).withOpacity(0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: _buildEtaCard(
                                'Arrival',
                                controller.arrivalTime.value,
                                'AM',
                                controller,
                              ),
                            ),
                            Expanded(
                              child: _buildEtaCard(
                                'Time Left',
                                controller.timeLeft.value.split(' ')[0],
                                'min',
                                controller,
                              ),
                            ),
                            Expanded(
                              child: _buildEtaCard(
                                'Distance',
                                controller.distanceLeft.value.split(' ')[0],
                                'mi',
                                controller,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Action Buttons
                      Row(
                        children: [
                          // Skip Stop Button
                          Expanded(
                            child: SizedBox(
                              height: 54.h,
                              child: ElevatedButton(
                                onPressed: controller.skipStop,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2B3A3B),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.skip_next,
                                      color: Colors.white,
                                      size: 24.sp,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'Skip Stop',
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
                          SizedBox(width: 12.w),

                          // Pause Route Button
                          Expanded(
                            child: SizedBox(
                              height: 54.h,
                              child: ElevatedButton(
                                // onPressed: controller.pauseRoute,
                                onPressed: () {
                                  Get.put(StopDetailsController());
                                  Get.to(StopDetailsView());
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
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: Container(
                                    alignment: Alignment.center,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.pause,
                                          color: Colors.white,
                                          size: 24.sp,
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          'Pause Route',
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

  Widget _buildEtaCard(
    String label,
    String value,
    String unit,
    ActiveNavigationController controller,
  ) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            color: Colors.white60,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: const Color(0xFF5DAAAA),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              unit,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: const Color(0xFF5DAAAA),
              ),
            ),
          ],
        ),
      ],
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
