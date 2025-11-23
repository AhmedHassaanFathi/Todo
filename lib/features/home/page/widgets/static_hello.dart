import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';

import '../../../../core/utils/app_styles.dart';

class StaticHello extends StatelessWidget {
  final String userName;
  const StaticHello({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 10.w),
        CircleAvatar(radius: 30.r, backgroundImage: AssetImage(AppAssets.flag)),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(TranslationKeys.hello, style: AppStyles.styleLight12),
            Text(userName, style: AppStyles.styleLight16),
          ],
        ),
      ],
    );
  }
}
