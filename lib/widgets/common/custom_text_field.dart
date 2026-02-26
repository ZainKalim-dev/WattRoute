import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final bool isPassword;
  final VoidCallback? onEyeTap;
  final bool obscureText;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.label,
    this.controller,
    this.isPassword = false,
    this.onEyeTap,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: Color(0xFFFFFFFF), // ← solid white
            fontFamily: 'Raleway',
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          controller: controller,
          obscureText: obscureText,
          cursorColor: Color(0xFFFFFFFF),
          style: TextStyle(
            color: Color(0xFFFFFFFF), // ← solid white
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Raleway',
          ),
          decoration: InputDecoration(
            fillColor: const Color(0x26262633),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.35),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.35),
                width: 1,
              ),
            ),

            suffixIcon: SizedBox(height: 12.h, width: 13.w, child: suffixIcon),
          ),
        ),
      ],
    );
  }
}
