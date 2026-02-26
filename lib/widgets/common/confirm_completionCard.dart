import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16.w),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Map background
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              height: 180.h,
              width: double.infinity,
              child: Image.asset(
                'assets/images/confirmScreen.png', // replace with your map image
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Location tag
          Positioned(
            top: 12.h,
            left: 12.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(26.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.location_on,
                    color: Color(0xFF25A1AB),
                    size: 16.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    "Industrial District, Sector 4",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 55.h,
            left: 16.w,
            right: 16.w,
            child: Text(
              "SERVICE ID: #SR-4092",
              style: TextStyle(
                color: Color(0xFF54A877),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),

          // Company name over map
          Positioned(
            bottom: 25.h,
            left: 16.w,
            right: 16.w,
            child: Text(
              "Apex Industries",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),

          // Address below company name

          // Bottom info card
          Positioned(
            top: 160.h, // slightly overlapping the map
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                // right: 16.w,
                // left: 16.w,
                bottom: 16.h,
                top: 10.h,
              ),
              decoration: BoxDecoration(
                color: Color(0xFF193B3E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      "1200 Manufacturing Blvd.",
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Divider(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoColumn(
                          Icons.access_time_filled,
                          "ARRIVAL",
                          "09:30 AM",
                        ),
                       SizedBox(width: 118.w,),
                        _infoColumn(
                          Icons.access_time_filled,
                          "COMPLETION",
                          "11:15 AM",
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoColumn(
                          Icons.access_time_filled,
                          "DURATION",
                          "1h 45m",
                        ),
                        SizedBox(width: 120.w,),

                        _infoColumn(Icons.camera_alt, "EVIDENCE", "4 Photos"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // ← yeh important
      mainAxisSize: MainAxisSize.min,
      children: [
        // Icon + Label row
        Row(
          mainAxisSize: MainAxisSize.min, // sirf jitna content hai utna space
          children: [
            Icon(icon, color: const Color(0xff25A1AB), size: 16.sp),
            SizedBox(width: 5.w),
            Text(
              label,
              style: TextStyle(
                color: const Color(0xff25A1AB),
                fontSize: 10.sp,
                fontWeight: FontWeight.w500, // thoda bold bana sakte ho
              ),
            ),
          ],
        ),

        // SizedBox(height: 4.h), // icon/label aur value ke beech gap
        // Value text (icon ke neeche aligned)
        Text(
          value,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
            color: Colors.white, // agar background dark hai to white rakho
          ),
        ),
      ],
    );
  }
}
