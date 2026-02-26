import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_routes.dart';
import 'package:wattroute/modules/route/controllers/route_controller.dart';
import 'package:wattroute/modules/route/views/route_view.dart';

import 'package:wattroute/modules/permissions/controllers/notification-permission-controller.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';

class NotificationPermissionView extends StatelessWidget {
  const NotificationPermissionView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotificationPermissionController>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A3A3A), Color(0xFF0F2624)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              /// 🔔 Notification Card
              Padding(
                padding: EdgeInsets.only(
                  right: 20.w,
                  left: 20.w,
                  top: 40.h,
                  bottom: 60.h,
                ),
                child: Container(
                  width: 324.1.w,
                  height: 297.97.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    gradient: const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF25A1AB), Color(0xFF22393C)],
                    ),
                    // boxShadow: [#
                    //   BoxShadow(
                    //     color: Colors.black.withOpacity(0.4),
                    //     blurRadius: 20,
                    //   ),
                    // ],
                  ),
                  child: Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        /// Glow ring
                        Container(
                          width: 100.w,
                          height: 100.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF25A1AB),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),

                        /// Dark circle
                        Container(
                          width: 100.w,
                          height: 100.w,
                          decoration:  BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF131B1C),
                            border: Border.all(
                              color: Color(0xFF25A1AB),
                              width: 2
                            ),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/images/notification.svg',
                              height: 50,
                              width: 50,
                            ),
                          ),
                        ),

                        /// Badge
                        Positioned(
                          top: 7,
                          right: 1,
                          child: Container(
                            width: 22.w,
                            height: 22.w,
                            decoration: BoxDecoration(
                              color: Color(0xFF25A1AB),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xFF131B1C),
                                width: 4,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              /// Title
              Text(
                'Stay in the Loop',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30.sp,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 24.h),

              /// Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'Field services moves fast. Enable push notifications to receive instant updates on route optimizations, schedule changes, and new job assignments.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff789698),
                    fontFamily: 'Inter',
                    height: 2,
                  ),
                ),
              ),

              SizedBox(height: 85.h),

              /// Allow Access Button
              Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: GradientButton(
                    text: 'Enable Notification',
                    fontSize: 18,
                    onPressed: controller.enableNotifications,
                    isLoading: controller.isRequesting.value,
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              /// May be later
              TextButton(
                onPressed: () {
                  Get.put(RouteController());
                  Get.to(RouteView());
                  // Get.toNamed(AppRoutes.settings);
                },
                child: Text(
                  'May be Later',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontFamily: 'Inter',
                    color: Colors.white.withOpacity(0.5),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // const Spacer(),

              /// Footer text
            ],
          ),
        ),
      ),
    );
  }
}
