import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SiteInfoCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String serviceCall;
  final String callNumber;

  const SiteInfoCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.serviceCall,
    required this.callNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 350.w,
      height: 110.h,
      decoration: BoxDecoration(
        color: const Color(0xFF193B3E), 
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
      children: [
          // Left Image
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              bottomLeft: Radius.circular(12.r),
            ),
            child: Image.asset(
              imageUrl,
              width: 99.w,
              height: 110.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),

          // Right content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 10.h, right: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Info icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.info, color: Colors.white60, size: 20.sp),
                    ],
                  ),
                  // Subtitle
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      fontFamily: 'Inter',
                    ),
                  ),
                  SizedBox(height: 8.h),

                  // Buttons / badges row
                  Row(
                    children: [
                      Container(
                        height: 26.h,
                        width: 81.w,

                        decoration: BoxDecoration(
                          color: const Color(0xFF225F64),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Text(
                            'Service Call',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        height: 26.h,
                        width: 49.w,

                        decoration: BoxDecoration(
                          color: const Color(0xFF225F64),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Text(
                            '#4092',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter'
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
