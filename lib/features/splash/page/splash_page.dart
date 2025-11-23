import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/helper/navigtor_method.dart';
import 'package:todooo/core/utils/app_paddings.dart';
import 'package:todooo/features/splash/page/lets_start_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  // void initState() {
  //    super.initState();
  //   // بعد 3 ثواني يروح للصفحة التالية
  //   Timer(const Duration(seconds: 3), () {
  //   });
  // }
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      AppNavigator.navigateTo(context, const LetsStartPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: AppPaddings.defaultHomePadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppAssets.logo,
                width: double.infinity,
                height: 344.h,
              ),
              SizedBox(height: 44.h),
              Text(
                TranslationKeys.todo,
                style: TextStyle(
                  fontSize: 36.sp,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
