import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wattroute/modules/permissions/controllers/notification-permission-controller.dart';
import 'package:wattroute/modules/permissions/views/notification_permission_view.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import '../controllers/camera_permission_controller.dart';

class EnableCameraView extends StatelessWidget {
  const EnableCameraView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CameraPermissionController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ================= TOP CARD =================
              Padding(
                padding: EdgeInsets.only(
                  right: 20.w,
                  left: 20.w,
                  top: 40.h,
                  bottom: 60.h,
                ),
                child: Container(
                  height: 297.h,
                  width: 324.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    gradient: const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF25A1AB), Color(0xFF22393C)],
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        left: 100,
                        top: 98,
                        child: SvgPicture.asset('assets/images/corner1.svg'),
                      ),
                      Positioned(
                        left: 100,
                        bottom: 98,
                        child: SvgPicture.asset('assets/images/corner3.svg'),
                      ),
                      Positioned(
                        right: 100,
                        top: 98,
                        child: SvgPicture.asset('assets/images/corner2.svg'),
                      ),
                      Positioned(
                        right: 100,
                        bottom: 98,
                        child: SvgPicture.asset('assets/images/corner4.svg'),
                      ),
                      Container(
                        height: 110.h,
                        width: 110.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: const Color(0xff00ECFF)),
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          size: 50.sp,
                          color: const Color(0xFF25A1AB),
                        ),
                      ),

                      Positioned(
                        top: 120.h,
                        child: Container(
                          width: 200.w,
                          height: 2,
                          color: const Color(0xff25A1AB),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ================= BOTTOM CONTENT =================
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Allow Camera Access',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 24.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Text(
                      'We need camera access to let you scan equipment barcodes and attach site photos to your service reports directly in to the CRM.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,

                        color: Color(0xff789698),
                        height: 2,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  Container(
                    height: 24.h,
                    width: 240.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Color(0xff1F3132),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock, size: 14.sp, color: Color(0xff789698)),
                        SizedBox(width: 8.w),
                        Text(
                          'Photos remain private to your org.',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff789698),

                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),

                  // ================= ALLOW BUTTON =================
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: GradientButton(
                      text: "Allow Access",
                      fontSize: 18.sp,
                      onPressed: () {
                        // check-in logic yahan daal dena
                      },
                      iconSize: 18.sp,
                    ),
                  ),

                  SizedBox(height: 15.h),

                  // Not Now Button
                  TextButton(
                    onPressed: () {
                      Get.put(NotificationPermissionController());
                      Get.to(() => const NotificationPermissionView());
                    },
                    child: Text(
                      'Not Now ',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
