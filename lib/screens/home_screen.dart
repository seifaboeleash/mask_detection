import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mask_detector/core/theme/app_colors.dart';
import 'package:mask_detector/features/mask_detection/presentation/cubit/mask_detection_cubit.dart';
import 'package:mask_detector/features/mask_detection/presentation/cubit/mask_detection_state.dart';
import 'package:mask_detector/screens/result_screen.dart';
import 'package:mask_detector/widgets/custom_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  XFile? selectedImage;

  Future<void> _takePhoto() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );

    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage;
      });
    }
  }

  Future<void> _uploadImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage;
      });
    }
  }

  void _onCheckPressed() {
    if (selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select or take a photo first.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    context.read<MaskDetectionCubit>().detectMask(selectedImage!.path);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MaskDetectionCubit, MaskDetectionState>(
      listener: (context, state) {
        switch (state) {
          case MaskDetectionSuccess(:final result):
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ResultScreen(
                  result: result,
                  imagePath: selectedImage!.path,
                ),
              ),
            );
          case MaskDetectionError(:final message):
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                behavior: SnackBarBehavior.floating,
                backgroundColor: Colors.red,
              ),
            );
          case MaskDetectionInitial() || MaskDetectionLoading():
            break;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Mask Detector",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          leading: Padding(
            padding: EdgeInsets.all(8.r),
            child: Image.asset("assets/Icon.png"),
          ),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Gap(20.h),
                  Text(
                    'Check Mask Detection',
                    style: TextStyle(
                      fontSize: 23.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(10.h),
                  Text(
                    'AI-powered face mask analysis',
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Gap(20.h),
                  selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.file(
                            File(selectedImage!.path),
                            height: 400.h,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          'assets/Background+Border+Shadow.png',
                          height: 400.h,
                        ),
                  Gap(20.h),
                  CustomButton(
                    icon: Icons.camera_alt_outlined,
                    onTap: _takePhoto,
                    text: 'Take Photo',
                    color: AppColors.primaryColor,
                    textColor: Colors.white,
                    borderColor: AppColors.primaryColor,
                    iconColor: Colors.white,
                  ),
                  const Gap(10),
                  CustomButton(
                    icon: Icons.photo,
                    onTap: _uploadImage,
                    text: 'Upload Photo',
                    color: Colors.white,
                    textColor: AppColors.primaryColor,
                    borderColor: AppColors.primaryColor,
                    iconColor: AppColors.primaryColor,
                  ),
                  const Gap(10),
                  // Check button — shows loading indicator when detection is running
                  BlocBuilder<MaskDetectionCubit, MaskDetectionState>(
                    buildWhen: (prev, curr) =>
                        curr is MaskDetectionLoading ||
                        curr is MaskDetectionInitial ||
                        (prev is MaskDetectionLoading),
                    builder: (context, state) {
                      if (state is MaskDetectionLoading) {
                        return SizedBox(
                          height: 50.h,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        );
                      }

                      return selectedImage == null
                          ? const SizedBox.shrink()
                          : CustomButton(
                              icon: Icons.check,
                              onTap: _onCheckPressed,
                              text: 'Check',
                              color: Colors.white,
                              textColor: AppColors.primaryColor,
                              borderColor: AppColors.primaryColor,
                              iconColor: AppColors.primaryColor,
                            );
                    },
                  ),
                  Gap(20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
