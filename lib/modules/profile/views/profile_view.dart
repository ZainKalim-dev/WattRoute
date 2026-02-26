import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
       backgroundColor: const Color(0xFF162628),
      appBar: AppBar(
       backgroundColor: const Color(0xFF162628),
        elevation: 0,
        automaticallyImplyLeading: false, // we handle back button ourselves
        toolbarHeight: 70.h, // give it some breathing room
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button
              GestureDetector(
                onTap: () => Get.back(),
                child: _iconBtn(Icons.arrow_back),
              ),

              // Center logo/title
              Container(
                width: 126.w,
                height: 40.h,
                decoration: BoxDecoration(
                 color: const Color(0xFF193B3E),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_shipping,
                      color: const Color(0xFF25A1AB),
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'FieldService', // ← you had FIELDTECH in _topBar, pick one
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins', // or Inter / Montserrat
                      ),
                    ),
                  ],
                ),
              ),

              // Notification button
              GestureDetector(
                onTap: () {
                  // TODO: open notifications
                  Get.snackbar('Notifications', 'Coming soon');
                },
                child: _iconBtn(Icons.notifications),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20.h), // small spacing after appbar
            // Profile Picture with online dot
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 60.r,
                  backgroundColor: const Color(0xFF25A1AB),
                  child: CircleAvatar(
                    radius: 56.r,
                    backgroundImage: const AssetImage(
                      'assets/images/profileImage.jpg',
                    ),
                  ),
                ),
                Positioned(
                  bottom: 9.h,
                  right: 11.w,
                  child: Container(
                    width: 16.w,
                    height: 16.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF25A1AB),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF0F0F0F),
                        width: 3.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Name & Team
            Obx(
              () => Text(
                controller.userData['name'] ?? 'User Name',
                style: GoogleFonts.montserrat(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
               color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Obx(
                () => Text(
                  controller.userData['team'] ?? 'Team Name',
                  style: TextStyle(
                    color: const Color(0xFF25A1AB),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h),

            // Location
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, color: Colors.white70, size: 14.sp),
                  SizedBox(width: 4.w),
                  Text(
                    controller.userData['location'] ?? 'Location',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            // Stats Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard('Stops', controller.userData['stops'] ?? '0'),
                SizedBox(width: 10.w),
                _buildStatCard('Done', controller.userData['done'] ?? '0'),
                SizedBox(width: 10.w),
                _buildStatCard(
                  'On-Time',
                  controller.userData['onTime'] ?? '0%',
                ),
              ],
            ),

            SizedBox(height: 22.h),

            // Info Card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                 color: const Color(0xFF193B3E),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  _infoRow(
                   svgPath: 'assets/images/building.svg',
                    title: 'Email',
                    value: 'alex.mercer@company.com',
                  ),
                  _divider(),
                  _infoRow(
                     svgPath: 'assets/images/building.svg',
                    title: 'Employee ID',
                    value: '#T-8842',
                    showCopy: true,
                  ),
                  _divider(),
                  _infoRow(
                    icon: Icons.phone_outlined,
                    title: 'Phone',
                    value: '+1 (555) 012-3456',
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),

            // Profile Settings Card
            Container(
              height: 81.h,
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
               color: const Color(0xFF204E52),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: const Color(0xFF25A1AB)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Profile Settings',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Manage password & preferences',
                          style: TextStyle(
                            color: Color(0xff25A1AB),
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Get.snackbar('Edit', 'Edit profile coming soon');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25A1AB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 8.h,
                      ),
                    ),
                    child: Text(
                      'Edit',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Inter',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30.h),

            // Log Out Button
            GestureDetector(
              onTap: () => Get.offAllNamed('/login'),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 29.w),
                decoration: BoxDecoration(
                color: const Color(0xFFEB554C).withOpacity(0.21),

                  border: Border.all(color: Color(0xffEB554C)),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, color: Color(0xffEB554C), size: 24.sp),
                    SizedBox(width: 12.w),
                    Text(
                      'Log Out',
                      style: TextStyle(
                        color: Color(0xffEB554C),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 25.h),

            // App Version
            Obx(
              () => Text(
                'App Version ${controller.userData['appVersion'] ?? '1.0.0'}',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ),

            SizedBox(height: 80.h), // bottom padding
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: const Color(0xFF193B3E),
      ),
      child: Icon(icon, color: Colors.white, size: 24.sp),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      width: 100.w,
      height: 90.h,
      decoration: BoxDecoration(
       color: const Color(0xFF193B3E),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 28.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow({
  IconData? icon,
  String? svgPath,
  required String title,
  required String value,
  bool showCopy = false,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Container(
        height: 40.h,
        width: 40.w,
        decoration: BoxDecoration(
          color: const Color(0xFF204E52),
          borderRadius: BorderRadius.circular(7.r),
        ),
        child: Center(
          child: svgPath != null
              ? SvgPicture.asset(
                  svgPath,
                  width: 22.w,
                  height: 22.w,
                  color: Colors.white, // SVG color
                )
              : icon != null
                  ? Icon(
                      icon,
                      color: Colors.white54,
                      size: 24.sp,
                    )
                  : const SizedBox(),
        ),
      ),
      SizedBox(width: 14.w),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
                fontFamily: 'Inter',
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ),
      if (showCopy)
       SvgPicture.asset('assets/images/solar_copy-bold.svg'),
    ],
  );
}


  Widget _divider() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Divider(color: Colors.white.withOpacity(0.08), thickness: 1),
    );
  }
}
