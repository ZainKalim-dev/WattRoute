import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StatusButton extends StatelessWidget {
  final IconData? icon;              // optional ab
  final String? svgPath;             // optional SVG path
  final String label;
  final Color color;
  final Color? IconBgcolor;
  final VoidCallback onTap;

  const StatusButton({
    super.key,
    this.icon,
    this.svgPath,
    required this.label,
    required this.color,
    this.IconBgcolor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveIconBg = IconBgcolor ?? color.withOpacity(0.25);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 108.w,
        height: 100.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: effectiveIconBg ?? const Color(0xff204E52),
              ),
              child: Center(
                child: (svgPath != null && svgPath!.isNotEmpty)
                    ? SvgPicture.asset(
                        svgPath!,
                        width: 24.w,
                        height: 24.h,
                        colorFilter: const ColorFilter.mode(
                          Color(0xff25A1AB),
                          BlendMode.srcIn,
                        ),
                      )
                    : (icon != null)
                        ? Icon(
                            icon!,
                            color: const Color(0xff25A1AB),
                            size: 24.sp,
                          )
                        : const SizedBox.shrink(),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ),
    );
  }
}