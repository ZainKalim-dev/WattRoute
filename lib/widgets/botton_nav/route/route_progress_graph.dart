import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart'; // ← ye import add karna

class RouteProgressGraph extends StatelessWidget {
  const RouteProgressGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 199.h,
      decoration: BoxDecoration(color: Colors.black),
      child: Stack(
        children: [
          // Background dotted grid
          CustomPaint(
            size: Size(double.infinity, double.infinity),
            painter: DotGridPainter(),
          ),

          // Dashed progress curve
          CustomPaint(size: Size(double.infinity, double.infinity)),
          Center(
            child: Image.asset(
              'assets/images/Vectormap.png',
              width: 283.w,
              // height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(left: 40, bottom: 70, child: _dot()),

          // END DOT (image ka bilkul end)
          Positioned(
            right: 40,
            bottom: 70,
            child: _dot(color: Color(0xff133D40)),
          ),

          // View Map button
          Positioned(
            bottom: 16.h,
            left: 240,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  // map open logic
                },
                child: Container(
                  height: 30.h,
                  width: 110.w,
                  // padding: EdgeInsets.symmetric(
                  //   horizontal: 28.w,
                  //   vertical: 10.h,
                  // ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF204E52),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.map,
                          color: const Color(0xFF25A1AB),
                          size: 15.sp,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          'View Map',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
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
}

// Dot grid painter (same as before)
class DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF25A1AB)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.fill;

    const dotSize = 1.8;
    const spacing = 24.0;

    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Widget _dot({Color color = const Color(0xff25A1AB)}) {
  return Container(
    height: 12.h,
    width: 12.w,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}
