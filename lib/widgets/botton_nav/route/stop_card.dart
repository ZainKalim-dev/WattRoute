import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StopCard extends StatelessWidget {
  final Map<String, dynamic> stop;
  final int index;

  const StopCard({super.key, required this.stop, required this.index});

  static const List<String> _svgIconPaths = [
    'assets/images/building.svg',
     'assets/images/building.svg',
    'assets/images/warehouse-rounded.svg',
    'assets/images/solar_shop.svg',
  ];

  @override
  Widget build(BuildContext context) {
    final bool isNext = stop['isNext'] ?? false;
    final bool offlineCompleted = stop['offlineCompleted'] ?? false;
    final String status = (stop['status'] ?? '').trim();
    final String time = stop['time'] ?? '';
    final String address = stop['address'] ?? '';
    final Color statusColor = _getStatusColor(status);

    final bool showPlusIcon = index == 1;

    // List se SVG path select kar rahe hain
    String svgPath;
    if (index < _svgIconPaths.length) {
      svgPath = _svgIconPaths[index];
    } else {
      // Agar stops list zyada ho to cycle karo (repeat ho jayega)
      svgPath = _svgIconPaths[index % _svgIconPaths.length];
      // Ya agar default chahiye to yeh uncomment kar do:
      // svgPath = 'assets/images/building.svg';
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 7.h),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF193B3E),
              borderRadius: BorderRadius.circular(14.r),
              border: isNext
                  ? Border(
                      left: BorderSide(
                        color: const Color(0xFF25A1AB),
                        width: 4.w,
                      ),
                    )
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top section
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFF204E52),
                          borderRadius: BorderRadius.circular(7.r),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            svgPath, 
                            height: 21.h,
                            width: 21.w,
                           
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stop['title'] ?? 'Unknown',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Text(
                              stop['subtitle'] ?? 'Service / Maintenance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14.sp,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Time sirf pehle card pe
                          if (index == 0 && time.isNotEmpty)
                            Text(
                              time,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),

                          // Syncing tag sirf pehle card pe
                          if (status.isNotEmpty && index == 0) ...[
                            SizedBox(height: time.isNotEmpty ? 6.h : 0),
                            Container(
                              height: 22.h,
                              width: 69.w,
                              decoration: BoxDecoration(
                                color: const Color(0xffF6BE51),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Center(
                                child: Text(
                                  status,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                            ),
                          ],

                          // Dusre cards pe address right side pe
                          if (index != 0 && address.isNotEmpty) ...[
                            SizedBox(height: 2.h),
                            Text(
                              address,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Inter',
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Bottom section (same as before)
                if (offlineCompleted) ...[
                  const Divider(
                    color: Colors.white12,
                    thickness: 1,
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 14.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Job Completed Offline',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: Colors.white54,
                          size: 20.sp,
                        ),
                      ],
                    ),
                  ),
                ] else if (isNext) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Padding(
                      padding: EdgeInsets.only(left: 55.w),
                      child: Row(
                        children: [
                          Icon(
                            Icons.circle,
                            size: 5.sp,
                            color: const Color(0xFF25A1AB),
                          ),
                          SizedBox(width: 5.w),
                          Text(
                            ' Next Stop',
                            style: TextStyle(
                              color: const Color(0xFF25A1AB),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else
                  ...[],
              ],
            ),
          ),

          // Circular + icon sirf 2nd card pe (same as before)
          if (showPlusIcon)
            Positioned(
              right: 12.w,
              top: 0,
              bottom: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    // yahan apna action daal den (jaise add new task ya sub-stop)
                  },
                  child: Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF25A1AB),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/images/Vectoricon.svg',
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('sync')) return const Color(0xFFFFC107);
    if (lower.contains('next')) return const Color(0xFF25A1AB);
    return Colors.grey;
  }
}
