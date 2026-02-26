import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../controllers/notifications_controller.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';
import 'package:wattroute/widgets/common/reusable_segmented_button.dart';

/// ---------------- SECTION HEADER ----------------
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white70,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }
}

/// ---------------- NOTIFICATION CARD ----------------
class NotificationCard extends StatelessWidget {
  final Map<String, dynamic> notification;
  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final bool unread = notification['unread'] ?? false;
    final bool isYesterday = notification['section'] == 'YESTERDAY';

    final Color baseColor = notification['color'] as Color;
    final Color iconColor = isYesterday ? Colors.white38 : baseColor;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: const Color(0xff193B3E),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ICON (SVG OR MATERIAL)
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isYesterday
                    ? Colors.white10
                    : baseColor.withOpacity(0.15),
              ),
              child: notification['svg'] != null
                  ? Center(
                      child: SvgPicture.asset(
                        notification['svg'],
                        width: 22.w,
                        height: 22.w,
                        colorFilter: ColorFilter.mode(
                          iconColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : Icon(notification['icon'], color: iconColor, size: 24.sp),
            ),

            SizedBox(width: 16.w),

            /// CONTENT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        notification['title'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      if (unread && !isYesterday)
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: const BoxDecoration(
                            color: Color(0xFF00D4B4),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notification['description'],
                    style: TextStyle(color: Colors.white70, fontSize: 14.sp),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    notification['time'],
                    style: TextStyle(color: Colors.white38, fontSize: 12.sp),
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

/// ---------------- MAIN VIEW ----------------
class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotificationsController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topBar(controller),
            SizedBox(height: 15.h),
            Text(
              'Notifications',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10.h),

            /// TABS
            Obx(() {
              return CustomSegmentedButton(
                items: [
                  SegmentItem(label: 'All'),
                  SegmentItem(label: 'Urgent'),
                  SegmentItem(label: 'Updates'),
                ],
                selectedIndex: controller.selectedTab.value == 'All'
                    ? 0
                    : controller.selectedTab.value == 'Urgent'
                    ? 1
                    : 2,
                onChanged: (index) {
                  controller.changeTab(
                    index == 0
                        ? 'All'
                        : index == 1
                        ? 'Urgent'
                        : 'Updates',
                  );
                },
              );
            }),

            SizedBox(height: 15.h),

            /// LIST
            Expanded(
              child: Obx(() {
                final list = controller.filteredNotifications;
                return ListView.builder(
                  padding: EdgeInsets.only(bottom: 20.h),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final notif = list[index];

                    if (index == 0 ||
                        notif['section'] != list[index - 1]['section']) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.h),
                          SectionHeader(title: notif['section']),
                          SizedBox(height: 10.h),
                          NotificationCard(notification: notif),
                        ],
                      );
                    }

                    return NotificationCard(notification: notif);
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 2),
    );
  }
}

/// ---------------- TOP BAR ----------------
Widget _topBar(NotificationsController controller) {
  return SafeArea(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.local_shipping,
                color: const Color(0xff25A1AB),
                size: 20.sp,
              ),
            ),
            SizedBox(width: 10.w),
            const Text("FieldFlow", style: TextStyle(color: Colors.white)),
          ],
        ),
        GestureDetector(
          onTap: controller.markAllRead,
          child: Text(
            'Mark all read',
            style: TextStyle(fontSize: 12.sp, color: const Color(0xff25A1AB)),
          ),
        ),
      ],
    ),
  );
}
