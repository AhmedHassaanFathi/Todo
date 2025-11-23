import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/widgets/custom_text_input_field.dart';
import 'package:todooo/core/widgets/main_button.dart';
import 'package:todooo/features/setting/page/widgets/flag_cover_widget.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController oldPasswordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController =
        TextEditingController();
    return Scaffold(
      body: Column(
        children: [
          FlagCover(),
          SizedBox(height: 23.h),
          CustomTextInputField(
            obscureText: true,
            hintText: 'Old Password',
            controller: oldPasswordController,
          ),
          SizedBox(height: 10.h),
          CustomTextInputField(
            obscureText: true,
            hintText: 'New Password',
            controller: newPasswordController,
          ),
          SizedBox(height: 10.h),
          CustomTextInputField(
            obscureText: true,
            hintText: 'Confirm Password',
            controller: confirmPasswordController,
          ),
          SizedBox(height: 23.h),
          MainButton(onTap: () {}, title: 'Save'),
        ],
      ),
    );
  }
}
