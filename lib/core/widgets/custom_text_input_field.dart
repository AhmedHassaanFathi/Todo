import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/utils/app_colors.dart';

import '../utils/app_styles.dart';

class CustomTextInputField extends StatelessWidget {
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final bool? obscureText;
  final bool? readOnly;
  final String hintText;
  final Widget? prefixIconPath;
  final Widget? suffixIconPath;
  final VoidCallback? onTap;
  final TextInputAction? textInputAction;
  final int? minLines;
  final int? maxLines;
  final void Function(String)? onChanged;
  InputBorder borderBuilder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(15.r),
    borderSide: BorderSide(color: AppColors.lightGrey),
  );
  const CustomTextInputField({
    super.key,
    required this.hintText,
    this.prefixIconPath,
    this.suffixIconPath,
    required this.controller,
    this.validator,
    this.obscureText,
    this.onTap,
    this.readOnly,
    this.textInputAction,
    this.minLines,
    this.maxLines,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      textInputAction: textInputAction,
      minLines: minLines ?? 1,
      maxLines: maxLines ?? 1,
      readOnly: readOnly ?? false,
      onTap: onTap,
      controller: controller,
      validator: validator,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 20.h),
        fillColor: AppColors.white,
        filled: true,
        hintText: '  $hintText',
        hintStyle: AppStyles.styleExtraLight14.copyWith(
          color: const Color(0xFF6E6A7C),
        ),
        border: borderBuilder(),
        prefixIcon: prefixIconPath != null
            ? Padding(padding: const EdgeInsets.all(8.0), child: prefixIconPath)
            : null,
        suffixIcon: suffixIconPath != null
            ? Padding(padding: const EdgeInsets.all(8.0), child: suffixIconPath)
            : null,
        focusedBorder: borderBuilder(),
        enabledBorder: borderBuilder(),
      ),
    );
  }
}
