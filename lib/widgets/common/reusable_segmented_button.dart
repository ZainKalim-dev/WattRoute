import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SegmentItem {
  final String label;
  final Color selectedColor;
  final Color selectedTextColor;

  SegmentItem({
    required this.label,
    this.selectedColor = const Color(0xFF25A1AB),
    this.selectedTextColor = Colors.white,
  });
}

class CustomSegmentedButton extends StatelessWidget {
  final List<SegmentItem> items;
  final int selectedIndex;
  final Function(int index) onChanged;
  final Color backgroundColor; // 👈 NEW

  const CustomSegmentedButton({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.backgroundColor = const Color(0xFF193B3E), // 👈 default same
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: backgroundColor, // 👈 used here
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final isSelected = selectedIndex == index;
          final item = items[index];

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? item.selectedColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    color: isSelected
                        ? item.selectedTextColor
                        : Colors.white.withOpacity(0.6),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
