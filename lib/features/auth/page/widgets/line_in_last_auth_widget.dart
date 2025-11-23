import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/utils/app_styles.dart';

class LineInLastAuth extends StatelessWidget {
  String text;
  String textIcon;
  void Function()? onTap;

  LineInLastAuth({
    super.key,
    required this.text,
    required this.textIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: AppStyles.styleExtraLight14.copyWith(color: AppColors.grey),
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: onTap,
          child: Text(
            textIcon,
            style: AppStyles.styleExtraLight14.copyWith(color: AppColors.black),
          ),
        ),
      ],
    );
  }
}
