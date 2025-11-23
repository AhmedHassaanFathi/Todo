import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/utils/app_styles.dart';

class CustomTasksGroup extends StatelessWidget {
  final String title;
  final String number;

  final String iconPath;
  final Color iconColor;
  final Color backgroundColorIcon;
  const CustomTasksGroup({
    super.key,
    required this.title,
    required this.number,
    required this.iconPath,
    required this.iconColor,
    required this.backgroundColorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin:  REdgeInsets.only(left: 15, right: 15),
      width: 335.w,
      height: 63.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: REdgeInsets.only(left: 15),
            width: 35.w,
            height: 35.h,
            decoration: BoxDecoration(
              color: backgroundColorIcon,
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Padding(
              padding: REdgeInsets.only(left: 10, right: 10),
              child: SvgPicture.asset(
                iconPath,
                width: 12.w,
                height: 12.h,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            ),
          ),
          Padding(
            padding: REdgeInsets.only(left: 10),
            child: Text(title, style: AppStyles.styleLight16),
          ),
          Spacer(),
          Container(
            margin: REdgeInsets.only(right: 15),
            width: 22.w,
            height: 23.h,
            // margin: const EdgeInsets.only(left: 5, right: 5),
            decoration: BoxDecoration(
              color: backgroundColorIcon,
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Center(
              child: Text(
                number,
                style: AppStyles.styleRegular14.copyWith(color: iconColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
