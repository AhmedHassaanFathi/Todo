import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/widgets/custom_text_input_field.dart';
import 'package:todooo/features/home/page/widgets/static_hello.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // bool passwordSecure = true;
    final TextEditingController profileController = TextEditingController();
    final TextEditingController changePasswordController =
        TextEditingController();
    final TextEditingController settingsController = TextEditingController();
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50.h),
          StaticHello(userName: 'Ahmed Hassaan'),
          SizedBox(height: 35.h),
          CustomTextInputField(
            hintText: TranslationKeys.profile,
            prefixIconPath: SvgPicture.asset(AppAssets.profileIcon),
            suffixIconPath: SvgPicture.asset(AppAssets.logo),
            controller: profileController,
          ),
          SizedBox(height: 25.h),
          CustomTextInputField(
            hintText: TranslationKeys.changePassword,
            prefixIconPath: SvgPicture.asset(AppAssets.keyIcon),
            // suffixIconPath: IconButton(
            //   onPressed: () {
            //     setState(() {
            //       passwordSecure = !passwordSecure;
            //     });
            //   },
            //   icon: SvgPicture.asset(
            //       passwordSecure ? AppAssets.unlockIcon : AppAssets.lockIcon),
            // ),
            controller: changePasswordController,
          ),
          SizedBox(height: 25.h),
          CustomTextInputField(
            hintText: TranslationKeys.settings,
            prefixIconPath: SvgPicture.asset(AppAssets.lockIcon),
            suffixIconPath: SvgPicture.asset(AppAssets.logo),
            controller: settingsController,
          ),
          // SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
