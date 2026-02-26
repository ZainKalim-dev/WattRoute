import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/modules/confirm_completion/controllers/confirm_completion_controller.dart';
import 'package:wattroute/modules/route_dashboard/controllers/route_dashboard_controller.dart';
import 'package:wattroute/modules/route_dashboard/views/route_dashboard_view.dart';
import 'package:wattroute/modules/stop_details/controllers/stop_details_controller.dart';
import 'package:wattroute/modules/stop_details/views/stop_details_view.dart';
import 'package:wattroute/widgets/common/confirm_completionCard.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';

class ConfirmCompletionView extends GetView<ConfirmCompletionController> {
  const ConfirmCompletionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF162628),
      appBar: AppBar(
        leadingWidth: 56,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Center(
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Color(0xff103033),
                borderRadius: BorderRadius.circular(10.r),
              ),

              child: Icon(Icons.arrow_back),
            ),
          ),
        ),
        title: Column(
          children: [
            Text(
              'FIELDFORCE',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: Color(0xff25A1AB),
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Confirm Completion',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              // buildJobDetailCard(),
              ServiceCard(),
              SizedBox(height: 150.h),
              Center(
                child: Container(
                  height: 6.h,
                  width: 131.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22.r),
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 3.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF193B3E),
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  height: 152.h,
                  width: 350.w,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'TECHNICAL NOTES',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff25A1AB),
                                fontFamily: 'Inter',
                              ),
                            ),
                            Text(
                              'Edit',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Inter',
                                color: Color(0xff25A1AB),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        Container(
                          height: 83.h,
                          width: 320.w,
                          decoration: BoxDecoration(
                            color: Color(0xFF172A2C),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            child: Text(
                              'Replaced the main intake valve. Tested system pressure and verified no leaks were present. Client signed off on the pressure reading.',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 152,
                  // width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14.r),
                    color: Color(0xff193B3E),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        SizedBox(height: 15.h),
                        Text(
                          'PHOTOS TAKEN',
                          style: TextStyle(
                            color: Color(0xff25A1AB),
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter',
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children: List.generate(
                            4,
                            (index) => Container(
                              margin: EdgeInsets.only(right: 8.w),
                              height: 48.w,
                              width: 48.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: const Color(0xFF1F555A),
                              ),
                              alignment: Alignment.center,
                              child: index == 3
                                  ? Text(
                                      '+1',
                                      style: TextStyle(color: Colors.white),
                                    )
                                  : const Icon(
                                      Icons.image,
                                      color: Colors.white70,
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.w),
                child: GradientButton(
                  text: "Check Mark as Completed",
                  fontSize: 18.sp,
                  // onPressed: controller.markCompleted,
                  onPressed: () {
                    Get.put(RouteDashboardController());
                    Get.to(RouteDashboardView());
                  },
                ),
              ),

              SizedBox(height: 20.h),

              Center(
                child: TextButton(
                  onPressed: controller.editSummary,
                  child: Text(
                    'Edit Summary Details',
                    style: TextStyle(color: Colors.white60, fontSize: 16.sp,fontWeight: FontWeight.w500,fontFamily: 'Inter'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.white60, fontSize: 10.sp),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
