import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/utils/app_styles.dart';

import '../cubit/lang_cubit/lang_cubit.dart';
import '../cubit/lang_cubit/lang_state.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LangCubit>(
      create: (context) => LangCubit(),
      child: Scaffold(
        appBar: AppBar(
          // leadingWidth: 40.w,
          backgroundColor: AppColors.backgroundColorPage,
          centerTitle: true,
          title: Text(
            TranslationKeys.settings,
            style: AppStyles.styleLight19.copyWith(color: AppColors.black),
          ),

          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: SvgPicture.asset(
              AppAssets.arrow,
              width: 21.w,
              height: 21.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
        body: Builder(
          builder: (context) {
            return Padding(
              padding: REdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: BlocBuilder<LangCubit, LangState>(
                builder: (context, state) {
                  return Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(TranslationKeys.language),
                      SizedBox(width: 10.w),
                      Switch(
                        value: LangCubit.get(context).isArbic,
                        onChanged: (value) {
                          LangCubit.get(context).switchLang();
                        },
                      ),
                      Spacer(),
                      LangSwitch(),
                      Container(
                        width: 51.w,
                        height: 36.h,
                        decoration: BoxDecoration(
                          color: LangCubit.get(context).isArbic
                              ? AppColors.primary
                              : AppColors.lightGrey,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(5.r),
                            bottomRight: Radius.circular(5.r),
                          ),
                        ),
                        child: Center(child: Text(TranslationKeys.en)),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class LangSwitch extends StatelessWidget {
  const LangSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 51.w,
      height: 36.h,
      decoration: BoxDecoration(
        color: LangCubit.get(context).isArbic
            ? AppColors.lightGrey
            : AppColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(5),
          bottomLeft: Radius.circular(5),
        ),
      ),
      child: Center(child: Text(TranslationKeys.ar)),
    );
  }
}
