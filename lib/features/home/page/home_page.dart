// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/core/utils/app_paddings.dart';
import 'package:todooo/core/utils/app_styles.dart';
import 'package:todooo/features/home/cubit/home_cubit/home_cubit.dart';
import 'package:todooo/features/home/cubit/home_cubit/home_state.dart';
import 'package:todooo/features/home/page/widgets/static_hello.dart';
import 'package:todooo/features/tasks/data/model/taskModel.dart';
import 'package:todooo/features/tasks/page/add_task_page.dart';

import '../../../core/helper/navigtor_method.dart';
import '../../../core/utils/app_assets.dart';
import '../../auth/data/model/userModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeNoTasks extends StatelessWidget {
  const HomeNoTasks({super.key, required this.userModel});
  final UserModel userModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // create: (_) => HomeCubit()..loadData(savedUsername: userModel.username),
      create: (context) => HomeCubit(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.get(context);

          return Scaffold(
            backgroundColor: const Color(0xFFF5F7F6),
            floatingActionButton: FloatingActionButton(
              child: SvgPicture.asset(AppAssets.paperplusIcon),
              onPressed: () async {
                final result = await AppNavigator.navigateTo(
                  context,
                  AddTaskPage(
                    tasks: cubit.tasks.map((t) => t.toJson()).toList(),
                  ),
                );

                if (result != null && result is TaskModel) {
                  await cubit.addTask(result);
                }
              },
              backgroundColor: AppColors.primary,
              // child: const Icon(Icons.add, color: AppColors.grey),
            ),
            body: RefreshIndicator(
              onRefresh: () async {
                final username = state.username ?? userModel.username;
                await cubit.loadData(savedUsername: username);
              },
              child: SizedBox(
                height: 100.h,
                width: double.infinity,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: AppPaddings.defaultHomePadding,
                  children: [
                    SizedBox(height: 20.h),
                    SizedBox(
                      height: 20.h,
                      width: double.infinity,
                      child: StaticHello(
                        userName:
                            FirebaseAuth.instance.currentUser?.displayName ??
                            'User',
                      ),
                    ),
                    SizedBox(height: 29.h),
                    Center(
                      child: Text(
                        TranslationKeys.noTasks,
                        style: AppStyles.styleLight16,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    SvgPicture.asset(
                      AppAssets.findIcon,
                      height: 100.h,
                      width: double.infinity,
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
