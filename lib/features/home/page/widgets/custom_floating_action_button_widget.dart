import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/app_colors.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final String image;
  final void Function()? onPressed;
  const CustomFloatingActionButton({
    super.key,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(90),
      ),
      onPressed: onPressed,
      backgroundColor: AppColors.primary,
      child: SvgPicture.asset(image, width: 24.w, height: 24.h),
    );
  }
}
