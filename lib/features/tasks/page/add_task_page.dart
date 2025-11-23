// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:todooo/core/translation/translation_keys.dart';
// import 'package:todooo/core/utils/app_assets.dart';
// import 'package:todooo/core/utils/app_colors.dart';
// import 'package:todooo/core/utils/app_styles.dart';
// import 'package:todooo/features/home/data/repo/home_repo.dart';
// import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_cubit.dart';
// import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_state.dart';

// import '../../../core/utils/app_colors.dart';
// import '../../../core/utils/app_styles.dart';
// import 'widgets/custom_dropdown_menu.dart';
// import '../../../core/widgets/custom_text_input_field.dart';
// import '../../../core/widgets/main_button.dart';

// class AddTaskPage extends StatelessWidget {
//   final List<Map<String, dynamic>> tasks;

//   const AddTaskPage({super.key, required this.tasks});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => TaskCubit(HomeRepo()),
//       child: Scaffold(
//         appBar: AppBar(
//           // leadingWidth: 40.w,
//           backgroundColor: AppColors.backgroundColorPage,
//           centerTitle: true,
//           title: Text(
//             TranslationKeys.addTask,
//             style: AppStyles.styleLight19.copyWith(color: AppColors.black),
//           ),

//           leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: SvgPicture.asset(
//               AppAssets.arrow,
//               width: 21.w,
//               height: 21.h,
//               fit: BoxFit.cover,
//             ),
//           ),
//           // backgroundColor: const Color(0xFF149954),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(20),
//           child: SingleChildScrollView(
//             child: BlocBuilder<TaskCubit, AddTaskState>(
//               builder: (context, state) {
//                 var cubit = TaskCubit.get(context);

//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       height: 207.h,
//                       width: 261.w,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.all(Radius.circular(20.r)),
//                         image: DecorationImage(
//                           image: AssetImage(AppAssets.flag),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 29.h),
//                     CustomTextInputField(
//                       hintText: TranslationKeys.taskTitle,
//                       controller: cubit.titleController,
//                     ),
//                     SizedBox(height: 15.h),
//                     CustomTextInputField(
//                       textInputAction: TextInputAction.newline,
//                       minLines: 1,
//                       maxLines: 5,
//                       hintText: TranslationKeys.description,
//                       controller: cubit.descriptionController,
//                     ),
//                     SizedBox(height: 15.h),
//                     CustomDropdownMenuFormField(
//                       // initialValue: "   ${TranslationKeys.group}",
//                       hintText: "   ${TranslationKeys.group}",
//                     ),
//                     SizedBox(height: 15.h),
//                     CustomTextInputField(
//                       prefixIconPath: SvgPicture.asset(AppAssets.calendarIcon),
//                       hintText: TranslationKeys.endTime,
//                       controller: cubit.dateController,
//                       readOnly: true,
//                       onTap: () async {
//                         await cubit.dateControllerMethod(
//                           context,
//                           cubit.dateController,
//                         );
//                       },
//                     ),
//                     SizedBox(height: 20.h),
//                     state is AddTaskLoadingState
//                         ? CircularProgressIndicator()
//                         : MainButton(
//                             onTap: () {
//                               cubit.addTask();
//                             },
//                             title: TranslationKeys.addTask,
//                           ),
//                   ],
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:flutter_svg/svg.dart';
// // import 'package:todooo/core/translation/translation_keys.dart';
// // import 'package:todooo/core/utils/app_assets.dart';
// // import 'package:todooo/core/utils/app_colors.dart';
// // import 'package:todooo/core/utils/app_styles.dart';
// // import 'package:todooo/core/widgets/custom_text_input_field.dart';
// // import 'package:todooo/core/widgets/main_button.dart';
// // import 'package:todooo/core/helper/navigtor_method.dart';
// // import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_cubit.dart';
// // import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_state.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:todooo/features/tasks/data/model/taskModel.dart';

// // class AddTaskPage extends StatefulWidget {
// //   const AddTaskPage({super.key});

// //   @override
// //   State<AddTaskPage> createState() => _AddTaskPageState();
// // }

// // class _AddTaskPageState extends State<AddTaskPage> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocProvider(
// //       create: (context) => AddTaskCubit(),
// //       child: BlocConsumer<AddTaskCubit, AddTaskState>(
// //         listener: (context, state) {
// //           if (state is AddTaskSuccessState) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               const SnackBar(content: Text("Task added successfully!")),
// //             );
// //             Navigator.pop(context); // ترجع للهوم بعد الإضافة
// //           } else if (state is AddTaskErrorState) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(content: Text(state.error)),
// //             );
// //           }
// //         },
// //         builder: (context, state) {
// //           var cubit = AddTaskCubit.get(context);

// //           return Scaffold(
// //             appBar: AppBar(
// //               backgroundColor: AppColors.backgroundColorPage,
// //               centerTitle: true,
// //               title: Text(
// //                 TranslationKeys.addTask,
// //                 style: AppStyles.styleLight19.copyWith(color: AppColors.black),
// //               ),
// //               leading: IconButton(
// //                 onPressed: () => Navigator.pop(context),
// //                 icon: SvgPicture.asset(
// //                   AppAssets.arrow,
// //                   width: 21.w,
// //                   height: 21.h,
// //                   fit: BoxFit.cover,
// //                 ),
// //               ),
// //             ),
// //             body: Padding(
// //               padding: const EdgeInsets.all(20),
// //               child: SingleChildScrollView(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     Container(
// //                       height: 207.h,
// //                       width: 261.w,
// //                       decoration: BoxDecoration(
// //                         borderRadius: BorderRadius.all(Radius.circular(20.r)),
// //                         image: DecorationImage(
// //                           image: AssetImage(AppAssets.flag),
// //                           fit: BoxFit.cover,
// //                         ),
// //                       ),
// //                     ),
// //                     SizedBox(height: 29.h),
// //                     CustomTextInputField(
// //                       hintText: TranslationKeys.taskTitle,
// //                       controller: cubit.titleController,
// //                     ),
// //                     SizedBox(height: 15.h),
// //                     CustomTextInputField(
// //                       textInputAction: TextInputAction.newline,
// //                       minLines: 1,
// //                       maxLines: 5,
// //                       hintText: TranslationKeys.description,
// //                       controller: cubit.descriptionController,
// //                     ),
// //                     SizedBox(height: 15.h),
// //                     // Dropdown placeholder
// //                     Container(
// //                       padding: const EdgeInsets.symmetric(horizontal: 12),
// //                       decoration: BoxDecoration(
// //                         border: Border.all(color: Colors.grey),
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                       child: DropdownButton<String>(
// //                         value: cubit.group,
// //                         hint: Text("   ${TranslationKeys.group}"),
// //                         isExpanded: true,
// //                         underline: const SizedBox(),
// //                         items: ["Work", "Personal", "Other"]
// //                             .map((e) => DropdownMenuItem<String>(
// //                                   value: e,
// //                                   child: Text(e),
// //                                 ))
// //                             .toList(),
// //                         onChanged: (val) {
// //                           cubit.group = val!;
// //                           cubit.emit(AddTaskGroupChangedState());
// //                         },
// //                       ),
// //                     ),
// //                     SizedBox(height: 15.h),
// //                     CustomTextInputField(
// //                       prefixIconPath: SvgPicture.asset(AppAssets.calendarIcon),
// //                       hintText: TranslationKeys.endTime,
// //                       controller: cubit.dateController,
// //                       readOnly: true,
// //                       onTap: () async {
// //                         await cubit.dateControllerMethod(
// //                             context, cubit.dateController);
// //                       },
// //                     ),
// //                     SizedBox(height: 20.h),
// //                     (state is AddTaskLoadingState)
// //                         ? const CircularProgressIndicator()
// //                         : MainButton(
// //                             onTap: () {
// //                               cubit.addTask(
// //                                 task: TaskModel(
// //                                   title: cubit.titleController.text,
// //                                   description: cubit.descriptionController.text,
// //                                   endTime: cubit.dateController.text,
// //                                   group: cubit.group,
// //                                 ),
// //                                 userId: FirebaseAuth.instance.currentUser!.uid,
// //                               );
// //                             },
// //                             title: TranslationKeys.addTask,
// //                           ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_cubit.dart';
import 'package:todooo/features/tasks/cubit/addTask_cubit/addTask_state.dart';

import '../../../core/widgets/custom_text_input_field.dart';

class AddTaskPage extends StatelessWidget {
  final List<Map<String, dynamic>> tasks;

  const AddTaskPage({super.key, required this.tasks});

  @override
Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddTaskCubit(),
      child: BlocConsumer<AddTaskCubit, AddTaskState>(
        listener: (context, state) {
          if (state is AddTaskFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          } else if (state is AddTaskSuccess) {
            // Pop the new task back to Home so it can be added immediately
            Navigator.pop(context, state.task);
            SnackbarHelper.show(context, 'Task added successfully!',
                backgroundColor: Colors.green);
          }
        },
        builder: (context, state) {
          final cubit = AddTaskCubit.get(context);
          return Scaffold(
            backgroundColor: const Color(0xFFF5F7F6),
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              centerTitle: true,
              title:
                  const Text('Add Task', style: TextStyle(color: Colors.black)),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      AppAssets.flag,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextInputField(
                    hintText: TranslationKeys.addTask,
                    controller: cubit.titleController,
                  ),
                  const SizedBox(height: 16),
                  CustomTextInputField(
                    hintText: TranslationKeys.description,
                    controller: cubit.descController,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: _boxDecoration(),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: cubit.selectedType,
                        items: cubit.taskTypes.map((type) {
                          return DropdownMenuItem<String>(
                            value: type["title"],
                            child: Row(
                              children: [
                                Icon(type["icon"], color: type["color"]),
                                const SizedBox(width: 12),
                                Text(type["title"]),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) => cubit.changeType(value!),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) cubit.pickDate(date);

                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) cubit.pickTime(time);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: _boxDecoration(),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, color: Colors.green),
                          const SizedBox(width: 12),
                          Text(
                            cubit.selectedDate != null
                                ? "${cubit.selectedDate!.day}/${cubit.selectedDate!.month}/${cubit.selectedDate!.year}"
                                : "Pick a date",
                          ),
                          const Spacer(),
                          Text(
                            cubit.selectedTime != null
                                ? cubit.selectedTime!.format(context)
                                : "Pick time",
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state is AddTaskLoading
                          ? null
                          : () => cubit.submitTask(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: state is AddTaskLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Add Task',
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
      ],
    );
  }
}
