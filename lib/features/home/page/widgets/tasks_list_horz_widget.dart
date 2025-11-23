import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/utils/app_styles.dart';
import 'package:todooo/features/tasks/data/model/taskModel.dart';

import '../../../../core/translation/translation_keys.dart';

class TasksListHorz extends StatelessWidget {
  const TasksListHorz({super.key, required this.tasks});

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return Padding(
          padding: REdgeInsets.only(left: 10, right: 5),
          child: Container(
            width: 234.w,
            height: 90.h,
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: REdgeInsets.only(left: 10, top: 10),
                      child: Text(task.title ?? '', ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 15, top: 15),
                      width: 22.w,
                      height: 22.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.work,
                          width: 12.w,
                          height: 12.h,
                          fit: BoxFit.fill,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: REdgeInsets.only(left: 10, top: 5),
                  child: Text(task.description ?? '', style: AppStyles.styleLight14Black),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class TasksListHorz2 extends StatelessWidget {
   TasksListHorz2({super.key});

  final List<Map<String, dynamic>> tasks = [
    {
      'title': TranslationKeys.workTask,
      'titleStyle': AppStyles.styleRegular12Gray,
      'subtitle': TranslationKeys.addNewFeatures,
      'subtitleStyle': AppStyles.styleLight14,
      'color': AppColors.black,
      'iconPath': AppAssets.work,
      'iconCoverColor': AppColors.primary,
    },
    {
      'title': TranslationKeys.personalTask,
      'titleStyle': AppStyles.styleRegular12Gray,
      'subtitle': TranslationKeys.addNewFeatureForDoIT,
      'subtitleStyle': AppStyles.styleLight14Black,
      'color': AppColors.lightGreen,
      'iconPath': AppAssets.personalTask,
      'iconCoverColor': AppColors.primary,
    },
    {
      'title': TranslationKeys.workTask,
      'titleStyle': AppStyles.styleMedium12Gray,
      'subtitle': TranslationKeys.improveEnglish,
      'subtitleStyle': AppStyles.styleMedium14Black,
      'color': AppColors.lightPink,
      'iconPath': AppAssets.work,
      'iconCoverColor': AppColors.pink,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return Padding(
          padding: REdgeInsets.only(left: 10, right: 5),
          child: Container(
            width: 234.w,
            height: 90.h,
            decoration: BoxDecoration(
              color: task['color'],
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: REdgeInsets.only(left: 10, top: 10),
                      child: Text(task['title'], style: task['titleStyle']),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 15, top: 15),
                      width: 22.w,
                      height: 22.h,
                      decoration: BoxDecoration(
                        color: task['iconCoverColor'],
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          task['iconPath'],
                          width: 12.w,
                          height: 12.h,
                          fit: BoxFit.fill,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: REdgeInsets.only(left: 10, top: 5),
                  child: Text(task['subtitle'], style: task['subtitleStyle']),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
