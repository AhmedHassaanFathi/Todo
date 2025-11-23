import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/utils/app_assets.dart';

class FlagCover extends StatelessWidget {
  const FlagCover({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 298.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        image: DecorationImage(
          image: AssetImage(AppAssets.flag),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
