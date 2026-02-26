import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_routes.dart';
import 'package:wattroute/modules/camera/views/camera_capture_view.dart';
import 'package:wattroute/modules/stop_notes/controllers/stop_notes_controller.dart';
import 'package:wattroute/modules/stop_notes/views/stop_notes_view.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import '../controllers/stop_details_controller.dart';

class StopDetailsView extends GetView<StopDetailsController> {
  const StopDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      appBar: AppBar(
        backgroundColor: const Color(0xFF162628),
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leadingWidth: 56,
        centerTitle: true,
        title: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Container(
            width: 103.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFF103033),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_shipping,
                  color: const Color(0xff25A1AB),
                  size: 20.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  "Stop #4",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Center(
            child: GestureDetector(
              onTap: () => Get.back(),
              child: _iconBtn(Icons.arrow_back),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: GestureDetector(
              onTap: () {
                Get.snackbar('Edit', 'Edit mode coming soon...');
              },
              child: _iconBtn(Icons.edit),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),

            // IMAGE HEADER
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 202.h,
                  child: Image.asset(
                    'assets/images/industrailParkWay.png',
                    height: 180.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 20.h,
                  left: 16.w,
                  child: Text(
                    '123 Industrial Park Way',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            // STATUS chips
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  _chip('In Progress'),
                  SizedBox(width: 8.w),
                  _chip2('10:30 AM - 11:30 AM'),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Customer card
            customerInfoCard(
              companyName: "Apex Logistics Solutions",
              onPhoneTap: () {
                // Handle phone call (use url_launcher)
              },
            ),

            SizedBox(height: 20.h),

            // ACTION BUTTONS (Camera + Notes)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        final result = await Get.to(
                          () => const CameraCaptureView(),
                        );
                        if (result != null && result is String) {
                          Get.snackbar(
                            'Photo Taken',
                            'Saved at: $result',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                      child: Container(
                        height: 110.h,
                        margin: EdgeInsets.only(right: 8.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF103033),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 46.h,
                              width: 46.w,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xff204E52),
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              'Take Photo',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.toNamed(
                          '/stop-notes',
                        ); // ← ya Get.to(StopNotesView())
                      },
                      child: Container(
                        height: 110.h,
                        margin: EdgeInsets.only(left: 8.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF103033),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 46.h,
                              width: 46.w,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xff204E52),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'assets/images/edit-note.svg',
                                  height: 21.h,
                                  width: 21.w,
                                ),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              'Add Notes',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Upcoming Stops + View Map
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: GestureDetector(
                onTap: () {
                   Get.offAllNamed(AppRoutes.arrivalMap);
                },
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
                    Text(
                      'View Map',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: const Color(0xff25A1AB),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Tasks list
            Obx(() {
              return Column(
                children: List.generate(controller.tasks.length, (index) {
                  final task = controller.tasks[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _taskTile(
                      title: task['title'],
                      done: task['done'],
                      onTap: () => controller.toggleTask(index),
                    ),
                  );
                }),
              );
            }),

            SizedBox(height: 24.h),

            // Complete button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: GradientButton(
                text: "Complete Stop",
                onPressed: () {
                  // complete logic
                  Get.put(StopNotesController());
                  Get.to(StopNotesView());
                },
                iconSize: 18.sp,
              ),
            ),

            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  // ────────────────────────────────────────────────
  // Helper widgets (minor tweak in margins/padding where needed)
  // ────────────────────────────────────────────────

  Widget _chip(String text) {
    return Container(
      height: 34.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xFF204E52),
        borderRadius: BorderRadius.circular(49.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: const Color(0xFF25A1AB), size: 8.sp),
          SizedBox(width: 6.w),
          Text(
            text,
            style: TextStyle(
              color: const Color(0xFF25A1AB),
              fontSize: 12.sp,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip2(String text) {
    return Container(
      height: 34.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xFF3F5355),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time_filled, size: 16.sp, color: Colors.white60),
          SizedBox(width: 6.w),
          Text(
            text,
            style: TextStyle(
              color: Colors.white60,
              fontSize: 12.sp,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: const Color(0xFF103033),
      ),
      child: Icon(icon, color: Colors.white, size: 20.sp),
    );
  }

  Widget _taskTile({
    required String title,
    required bool done,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF103033),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xff457175)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        leading: Icon(
          done ? Icons.check_box : Icons.crop_square_rounded,
          color: done ? const Color(0xFF25A1AB) : Colors.white38,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Inter',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget customerInfoCard({
    required String companyName,
    VoidCallback? onPhoneTap,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF103033),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF204E52),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/building.svg',
                    height: 24.h,
                    width: 24.w,
                  ),
                ),
                //  Icon(
                //   Icons.business,
                //   color: Colors.white60,
                //   size: 24.sp,
                // ),
              ),
              SizedBox(width: 17.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CUSTOMER",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      companyName,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(color: Colors.white.withOpacity(0.12), thickness: 1),
          SizedBox(height: 16.h),
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF204E52),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/building.svg',
                    height: 24.h,
                    width: 24.w,
                  ),
                ),
              ),
              SizedBox(width: 17.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CUSTOMER",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      companyName,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                // onTap: onPhoneTap,
                child: Container(
                  width: 44.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF25A1AB),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/images/ion_call.svg',
                      height: 21.h,
                      width: 21.w,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
