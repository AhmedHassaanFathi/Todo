import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todooo/core/helper/navigtor_method.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_paddings.dart';

import '../../auth/page/login_page.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/main_button.dart';

class LetsStartPage extends StatelessWidget {
  const LetsStartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: AppPaddings.defaultHomePadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 90.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 36.h),
                child: SvgPicture.asset(
                  AppAssets.letsStart,
                  height: 342.86.h,
                  width: 301.7.w,
                  // fit: BoxFit.cover,
                ),
              ),
              // Container(
              //   height: 342.86,
              //   width: 301.7,
              //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //   decoration: BoxDecoration(
              //     image: DecorationImage(
              //       image:SvgPicture.asset(
              //   'assets/images/letsStart.svg',
              //   height: 342.86,
              //   width: 301.7,
              //   fit: BoxFit.cover,
              // ),
              //     ),
              //   ),
              // ),
              SizedBox(height: 20.h),
              Text(
                TranslationKeys.welcomeToDoIt,
                style: AppStyles.styleRegular24,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Text(
                TranslationKeys.readyToConquerTasks,
                style: AppStyles.styleMedium16,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              MainButton(
                onTap: () {
                  AppNavigator.navigateTo(context, const LoginPage());
                },
                title: TranslationKeys.letsStart,
              ),
              SizedBox(height: 70.h),
            ],
          ),
        ),
      ),
    );
  }
}
