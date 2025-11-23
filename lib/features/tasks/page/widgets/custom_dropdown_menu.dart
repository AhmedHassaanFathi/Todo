import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_styles.dart';

import '../../../../core/utils/app_colors.dart';

class CustomDropdownMenuFormField extends StatefulWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final String? value;

  const CustomDropdownMenuFormField({
    super.key,
    this.initialValue,
    this.onChanged,
    this.hintText,
    this.value,
  });

  @override
  State<CustomDropdownMenuFormField> createState() =>
      _CustomDropdownMenuFormFieldState();
}

class _CustomDropdownMenuFormFieldState
    extends State<CustomDropdownMenuFormField> {
  String? selectedValue;

  final List<Map<String, Object>> dropdownItems = [
    {
      'label': TranslationKeys.home,
      'icon': AppAssets.homeTask,
      'bgColor': AppColors.lightPink,
      'iconColor': AppColors.pink,
    },
    {
      'label': TranslationKeys.personal,
      'icon': AppAssets.profileIcon,
      'bgColor': AppColors.primary,
      'iconColor': AppColors.lightGreen,
    },
    {
      'label': TranslationKeys.work,
      'icon': AppAssets.work,
      'bgColor': AppColors.black,
      'iconColor': AppColors.white,
    },
  ];

  InputBorder borderBuilder() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(15.r),
      borderSide: BorderSide(color: AppColors.lightGrey));

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: widget.value,
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 15.w),
        fillColor: AppColors.white,
        filled: true,
        hintText: widget.hintText,
        hintStyle: AppStyles.styleExtraLight14.copyWith(
          color: const Color(0xFF6E6A7C),
        ),
        border: borderBuilder(),
        focusedBorder: borderBuilder(),
        enabledBorder: borderBuilder(),
      ),
      icon: Transform.rotate(
        angle: -1.5708,
        child: SvgPicture.asset(
          AppAssets.arrow,
          width: 20.w,
          height: 20.h,
        ),
      ),
      items: dropdownItems.map((item) {
        return DropdownMenuItem<String>(
          value: item['label'] as String,
          child: Row(
            children: [
              Container(
                width: 35.w,
                height: 35.h,
                decoration: BoxDecoration(
                  color: item['bgColor'] as Color,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: REdgeInsets.all(6),
                child: SvgPicture.asset(
                  item['icon'] as String,
                  colorFilter: ColorFilter.mode(
                    item['iconColor'] as Color,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                item['label'] as String,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedValue = value;
        });
        if (widget.onChanged != null && value != null) {
          widget.onChanged!(value);
        }
      },
      validator: (value) =>
          value == null || value.isEmpty ? 'Please select an option' : null,
    );
  }
}
