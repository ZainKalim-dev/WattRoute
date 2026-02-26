import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OfflineBanner extends StatelessWidget {
  final VoidCallback onDismiss;

  const OfflineBanner({super.key, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(13.w),
      decoration: BoxDecoration(color: const Color(0xFF193B3E)),
      child: Row(
        children: [
          Container(
            height: 34.h,
            width: 34.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xff25A1AB).withOpacity(0.3),
            ),
            child: Icon(
              Icons.location_on,
              color: const Color(0xFF25A1AB),
              size: 20.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Offline Mode',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Data will sync automatically when online.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        
          TextButton(
            onPressed: onDismiss,
            child: Text(
              'Dissmiss',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: Color(0xff025A1AB)
              ),
            ),
          ),
        ],
      ),
    );
  }
}
