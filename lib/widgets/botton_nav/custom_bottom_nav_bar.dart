import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_routes.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: const Color(0xFF27393A),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: Icons.home_filled,
            label: 'Home',
            index: 0,
            isActive: currentIndex == 0,
            onTap: () => Get.offAllNamed(AppRoutes.home),
          ),

          _buildNavItem(
            svgPath: 'assets/images/solar_calendar-bold.svg',
            label: 'Schedule',
            index: 5,
            isActive: currentIndex == 5,
            onTap: () => Get.offAllNamed(AppRoutes.schedule),
          ),

          // _buildNavItem(
          //   icon: Icons.map,
          //   label: 'Map',
          //   index: 1,
          //   isActive: currentIndex == 1,
          //   onTap: () => Get.offAllNamed(AppRoutes.arrivalMap),
          // ),

          _buildNavItem(
            // svgPath: 'assets/icons/notification.svg',
            icon: Icons.notifications,
            label: 'Notifications',
            index: 2,
            isActive: currentIndex == 2,
            onTap: () => Get.offAllNamed(AppRoutes.notifications),
          ),

          _buildNavItem(
            icon: Icons.person,
            label: 'Profile',
            index: 3,
            isActive: currentIndex == 3,
            onTap: () => Get.offAllNamed(AppRoutes.profile),
          ),

          _buildNavItem(
            // svgPath: 'assets/icons/settings.svg',
            icon: Icons.settings,
            label: 'Settings',
            index: 4,
            isActive: currentIndex == 4,
            onTap: () => Get.offAllNamed(AppRoutes.settings),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    IconData? icon,
    String? svgPath,
    required String label,
    required int index,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    assert(
      icon != null || svgPath != null,
      'Either icon or svgPath must be provided',
    );

    final Color activeColor = isActive
        ? const Color(0xFF25A1AB)
        : Colors.white70;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// ICON / SVG SWITCH
          svgPath != null
              ? SvgPicture.asset(
                  svgPath,
                  width: 24.sp,
                  height: 24.sp,
                  colorFilter: ColorFilter.mode(activeColor, BlendMode.srcIn),
                )
              : Icon(icon, size: 24.sp, color: activeColor),

          SizedBox(height: 4.h),

          Text(
            label,
            style: TextStyle(
              color: activeColor,
              fontSize: 11.sp,
              fontFamily: 'Inter',
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
