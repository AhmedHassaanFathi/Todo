import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/utils/app_colors.dart';

import '../utils/app_styles.dart';

class MainButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  final Color color;
  final Color colorFont;

  const MainButton({
    super.key,
    required this.onTap,
    required this.title,
    this.color = AppColors.primary,
    this.colorFont = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        // width: 395,
        height: 48.01.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.primary),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey,
              blurRadius: 4.r,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: AppStyles.styleLight19.copyWith(color: colorFont),
          ),
        ),
      ),
    );
  }
}
