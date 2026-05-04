import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';

class CustomResultContainer extends StatelessWidget {
  const CustomResultContainer({
    super.key,
    required this.maskStatus,
    required this.confidence,
  });

  final MaskStatus maskStatus;
  final double confidence;

  /// Determine background color based on mask status.
  Color get _backgroundColor => switch (maskStatus) {
    MaskStatus.withMask => const Color(0xffD1FAE5),
    MaskStatus.noMask => const Color(0xffFEE2E2),
    MaskStatus.incorrectMask => const Color(0xffFEF3C7),
  };

  /// Determine accent color based on mask status.
  Color get _accentColor => switch (maskStatus) {
    MaskStatus.withMask => Colors.green,
    MaskStatus.noMask => Colors.red,
    MaskStatus.incorrectMask => Colors.orange,
  };

  /// Determine the icon to display based on mask status.
  IconData get _statusIcon => switch (maskStatus) {
    MaskStatus.withMask => Icons.check_circle,
    MaskStatus.noMask => Icons.cancel,
    MaskStatus.incorrectMask => Icons.warning_rounded,
  };

  /// Determine the helper message based on mask status.
  String get _helperMessage => switch (maskStatus) {
    MaskStatus.withMask => 'Thank you for wearing a mask.',
    MaskStatus.noMask => 'Please wear a mask for your safety.',
    MaskStatus.incorrectMask => 'Please adjust your mask to cover nose and mouth.',
  };

  @override
  Widget build(BuildContext context) {
    final confidencePercent = (confidence * 100).toStringAsFixed(1);

    return Container(
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        child: Column(
          children: [
            Row(
              children: [
                Icon(_statusIcon, color: _accentColor, size: 48.sp),
                Gap(12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        maskStatus.displayLabel,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(4.h),
                      Text(
                        'AI Confidence: $confidencePercent%',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: _accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(10.h),
            Text(
              _helperMessage,
              style: TextStyle(
                color: _accentColor,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
