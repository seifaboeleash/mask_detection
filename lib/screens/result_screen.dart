import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mask_detector/core/theme/app_colors.dart';
import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';
import 'package:mask_detector/features/mask_detection/presentation/cubit/mask_detection_cubit.dart';
import 'package:mask_detector/widgets/custom_button.dart';
import 'package:mask_detector/widgets/custom_result_container.dart';

class ResultScreen extends StatelessWidget {
  final DetectionResult result;
  final String imagePath;

  const ResultScreen({
    super.key,
    required this.result,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detection Result',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                Gap(20.h),
                // Display the analyzed image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    result.annotatedImageUrl!,
                    height: 300.h,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return SizedBox(
                        height: 300.h,
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return SizedBox(
                        height: 300.h,
                        child: const Center(
                          child: Icon(Icons.broken_image, size: 64),
                        ),
                      );
                    },
                  ),
                ),
                Gap(10.h),
                // Faces detected summary
                Text(
                  '${result.facesDetected} face${result.facesDetected == 1 ? '' : 's'} detected',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
                Gap(20.h),
                // List of prediction results
                if (result.predictions.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.h),
                    child: Text(
                      'No faces detected in this image.\nTry another photo.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                    ),
                  )
                else
                  ...result.predictions.map(
                    (prediction) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: CustomResultContainer(
                        maskStatus: prediction.maskStatus,
                        confidence: prediction.confidence,
                      ),
                    ),
                  ),
                Gap(20.h),
                CustomButton(
                  icon: Icons.camera_alt_outlined,
                  onTap: () {
                    context.read<MaskDetectionCubit>().reset();
                    Navigator.pop(context);
                  },
                  text: 'Try Another Image',
                  color: AppColors.primaryColor,
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  height: 70.h,
                  borderRadius: 50.r,
                ),
                Gap(20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
