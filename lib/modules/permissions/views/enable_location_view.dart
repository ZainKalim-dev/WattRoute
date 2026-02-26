import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/modules/permissions/controllers/camera_permission_controller.dart';
import 'package:wattroute/modules/permissions/views/enable_camera_view.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';

class EnableLocationView extends StatelessWidget {
  const EnableLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: SafeArea(
        child: Column(
          children: [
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
                    // Concentric circles
                    Positioned(
                      top: 85,
                      child: Container(
                        width: 110.45.w,
                        height: 110.45.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF25A1AB).withOpacity(0.2),
                        ),
                        child: Center(
                          child: Container(
                            width: 83.34.w,
                            height: 83.34.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF128F99).withOpacity(0.3),
                            ),
                            child: Center(
                              child: Container(
                                width: 60.w,
                                height: 60.w,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF25A1AB),
                                ),
                                child: Icon(
                                  Icons.location_on,
                                  color: const Color(0xFF000000),
                                  size: 34.sp,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
      
                    // Bottom card with route optimization
                    Positioned(
                      bottom: 52.h,
                      left: 0, // ← left/right dono mat do
                      right: 0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Container(
                          height: 70.h,
                          width: 272.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E3E40),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: const Color(0xFF25A1AB),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              children: [
                                Container(
                                  height: 40.h,
                                  width: 40.w,
                                  padding: EdgeInsets.all(10.w),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFF1E5B61),
                                  ),
                                  child: Icon(
                                    Icons.route,
                                    color: const Color(0xFF25A1AB),
                                    size: 24.sp,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Route optimization',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Inter',
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        'Finding fastest path..',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.white70,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.check_circle,
                                  color: const Color(0xFF25A1AB),
                                  size: 24.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      
            // Bottom section
            Expanded(
              child: Column(
                children: [
                  // Title
                  Text(
                    'Enable Location\nServices',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
      
                  SizedBox(height: 24.h),
      
                  // Description
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 10.w),
                    child: Text(
                      'We use your location to calculate the fastest routes between jobs and keep your dispatch team updated on your progress automatically.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff789698),
                        fontFamily: 'Inter',
                        height: 2.0,
                      ),
                    ),
                  ),
                  SizedBox(height: 25.h,),
      
      
                  // Gradient Button
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 10.w),
                    child: GradientButton(
                      text: "Allow Access",
                      fontSize: 18.sp,
                      onPressed: () {
                        // check-in logic yahan daal dena
                      },
                     
                    ),
                  ),
      
                  SizedBox(height: 15.h),
      
                  // Not Now Button
                  TextButton(
                    onPressed: () {
                      Get.put(CameraPermissionController());
                      Get.to(() => const EnableCameraView());
                    },
                    child: Text(
                      'Not Now',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ),
      
                  SizedBox(height: 10.h),
      
                  // Bottom info text
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Text(
                      'You can change this anytime in your device settings.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF26C5DB),
                        fontFamily: 'Inter',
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
  }
}
