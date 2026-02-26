import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? borderRadius;

  const GlassCard({super.key, required this.child, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 22.r),

        color: Colors.black.withOpacity(0.09),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: 25,
            spreadRadius: 4,
          ),
        ],
      ),
      child: child,
    );
  }
}
