import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.text,
    required this.color,
     this.height,
     this.iconColor,
     this.borderColor,
     this.textColor, this.borderRadius,
  });
  final IconData icon;
  final VoidCallback onTap;
  final String text;
  final Color color;
  final Color ?iconColor;
  final Color?borderColor;
  final Color?textColor;
  final double ?borderRadius;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ??50.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius??20.r),
          border: Border.all(color: borderColor??color),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor??Colors.white),
            Gap(10.w),
            Text(
              text,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w400,
                color: textColor ?? Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
