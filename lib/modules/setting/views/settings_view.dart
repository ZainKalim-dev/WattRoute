import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';
import 'package:wattroute/widgets/common/reusable_segmented_button.dart';
import 'package:wattroute/widgets/controller/segmented_controller.dart';

import '../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();
    final controller1 = Get.put(MapTypeController());

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      appBar: AppBar(
        backgroundColor: const Color(0xFF162628),
        elevation: 0,
        leadingWidth: 65.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 20.w, top: 8.h),
          child: Container(
            height: 40.h,
            width: 40.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: const Color(0xFF193B3E),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
              onPressed: () => Get.back(),
            ),
          ),
        ),
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: 'Inter',
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            // App Logo & Version
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF193B3E),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(
                      Icons.local_shipping,
                      color: const Color(0xFF25A1AB),
                      size: 40.sp,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'FIELD TCH PRO V2.4',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Navigation Section
            Text(
              'Navigation',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
            SizedBox(height: 16.h),

            Container(
              // height: 187.h,
              width: 350.w,
              // padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Default Map App',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Obx(() {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.r),
                      child: CustomSegmentedButton(
                        backgroundColor: Color(0xff131B1C),
                        items: [
                          SegmentItem(label: 'Google'),
                          SegmentItem(label: 'Waze'),
                          SegmentItem(label: 'Apple'),
                        ],
                        selectedIndex: controller1.selectedIndex.value,
                        onChanged: controller1.changeIndex,
                      ),
                    );
                  }),
                  SizedBox(height: 14.h),
                  Divider(),
                  SizedBox(height: 12.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Voice Guidance',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          'Turn-by-turn spoken instructions',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                        Obx(
                          () => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Switch(
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap, // 🔥 FIX
                              value: controller.voiceGuidance.value,
                              onChanged: (_) =>
                                  controller.toggleVoiceGuidance(),

                              activeColor: const Color(0xFF25A1AB),
                              inactiveThumbColor: Colors.white,
                              inactiveTrackColor: const Color(0xFF25A1AB),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            // Data & Sync Section
            Text(
              'Data & Sync',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 25.h),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CRM Sync
                  Padding(
                    padding: EdgeInsets.only(
                      right: 16.w,
                      left: 16.w,
                      top: 16.h,
                      bottom: 10.h,
                    ),
                    child: Row(
                      children: [
                        Obx(
                          () => Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: controller.crmSync.value
                                  ? const Color(0xFF25A1AB).withOpacity(0.3)
                                  : Colors.redAccent.withOpacity(0.3),
                            ),
                            child: Icon(
                              controller.crmSync.value
                                  ? Icons.check_circle
                                  : Icons.sync_disabled,
                              size: 24.sp,
                              color: controller.crmSync.value
                                  ? const Color(0xFF25A1AB)
                                  : Colors.redAccent,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CRM Sync',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Inter',
                                ),
                              ),
                              Obx(
                                () => Text(
                                  controller.lastSync.value,
                                  style: TextStyle(
                                    color: Colors.white60,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: controller.crmSync.value
                                  ? const Color(0xFF25A1AB).withOpacity(0.3)
                                  : Colors.grey.withOpacity(0.3),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              icon: Icon(
                                Icons.sync,
                                size: 16.sp,
                                color: controller.crmSync.value
                                    ? const Color(0xFF25A1AB)
                                    : Colors.white70,
                              ),
                              onPressed: controller.toggleCrmSync,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(color: Colors.white12),

                  // Offline Access
                  // Offline Access
                  Padding(
                    padding: EdgeInsets.only(
                      right: 16.w,
                      left: 16.w,
                      top: 5.h,
                      bottom: 5.h,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Offline Access',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Auto-download daily routes for areas with \n poor signal',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),

                        /// 🔥 RIGHT SIDE SWITCH
                        Obx(
                          () => Switch(
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: controller.offlineAccess.value,
                            onChanged: (_) => controller.toggleOfflineAccess(),
                            activeColor: const Color(0xFF25A1AB),
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: const Color(0xFF25A1AB),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(color: Colors.white12),

                  // Storage Usage
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Storage Usage',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: controller.clearCache,
                          child: Text(
                            'Clear Cache',
                            style: TextStyle(
                              color: const Color(0xFF25A1AB),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Obx(
                    () => Padding(
                      padding: EdgeInsets.only(right: 16.w, left: 16.w),
                      child: LinearProgressIndicator(
                        value:
                            controller.storageUsed.value /
                            controller.totalStorage,
                        backgroundColor: Color(0xFF162628),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF25A1AB),
                        ),
                        minHeight: 8.h,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Obx(
                    () => Padding(
                      padding: EdgeInsets.only(
                        right: 16.w,
                        left: 16.w,
                        bottom: 16.h,
                      ),
                      child: Text(
                        '${controller.storageUsed.value.toStringAsFixed(0)}MB of ${controller.totalStorage.toStringAsFixed(0)}MB used',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 12.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 100.h), // bottom padding
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentIndex: 4,
      ), // Settings tab (adjust index if you have 5 tabs)
    );
  }
}
