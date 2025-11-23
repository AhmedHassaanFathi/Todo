import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:todooo/core/helper/navigtor_method.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/features/auth/data/model/userModel.dart';
import 'package:todooo/features/home/cubit/home_cubit/home_cubit.dart';
import 'package:todooo/features/home/cubit/home_cubit/home_state.dart';
import 'package:todooo/features/home/page/home_page.dart';
import 'package:todooo/features/home/page/widgets/static_hello.dart';
import 'package:todooo/features/setting/page/updata_profile.dart';
import 'package:todooo/features/tasks/data/model/taskModel.dart';
import 'package:todooo/features/tasks/page/ViewTasksPage.dart';
import 'package:todooo/features/tasks/page/add_task_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  final UserModel userModel;
  const HomePage({super.key, required this.username, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..loadData(savedUsername: username),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.get(context);

          return SafeArea(
            child: Scaffold(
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
                  await cubit.loadData(savedUsername: state.username);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      InkWell(
                        child: StaticHello(userName: state.username),
                        onTap: () async {
                          await AppNavigator.navigateTo(
                            context,
                            UpdateProfilePage(initialName: state.username),
                          );
                        },
                      ),
                      // HeaderSection(
                      //   name: state.username,
                      //   onEdit: () async {
                      //     // final updatedName = await Navigator.push(
                      //     //   context,
                      //     //   MaterialPageRoute(
                      //     //     builder: (_) =>
                      //     //         UserUpdatePage(initialName: state.username),
                      //     //   ),
                      //     // );
                      //     // if (updatedName != null) {
                      //     //   cubit.setUsername(updatedName);
                      //     // }
                      //   },
                      // ),
                      if (cubit.tasks.isNotEmpty) ...[
                        ProgressCard(
                          progressPercentage: cubit.progressPercentage,
                          tasks: cubit.tasks,
                        ),
                        InProgressSection(
                          inProgressTasks: cubit.inProgressTasks,
                          markCompleted: (TaskModel task) async {
                            await cubit.markTaskCompleted(task);
                          },
                        ),
                        TaskGroupsSection(
                          taskTypes: cubit.taskTypes,
                          tasks: cubit.tasks,
                        ),
                        SizedBox(height: 80.h),
                      ],
                      //  else

                      // HomeNoTasks(userModel: userModel),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class InProgressSection extends StatelessWidget {
  final List<TaskModel> inProgressTasks;
  final void Function(TaskModel task) markCompleted;

  const InProgressSection({
    super.key,
    required this.inProgressTasks,
    required this.markCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.all(26.0.h),
          child: Row(
            children: [
              const Text(
                "In Progress",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "${inProgressTasks.length}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Tasks list
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: inProgressTasks.length,
            itemBuilder: (context, index) {
              final task = inProgressTasks[index];
              final cardColor = _getCardColor(task.type);
              final iconBgColor = _getIconBgColor(task.type);

              return Container(
                width: 250,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "${task.type} Task",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: task.type == "Work"
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 30,
                          decoration: BoxDecoration(
                            color: iconBgColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(
                            _getIconForType(task.type),
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      task.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: task.type == "Work"
                            ? Colors.white
                            : Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  IconData _getIconForType(String? type) {
    switch (type) {
      case "Home":
        return Icons.home;
      case "Personal":
        return Icons.person;
      case "Work":
        return Icons.work;
      default:
        return Icons.task;
    }
  }

  Color _getCardColor(String? type) {
    switch (type) {
      case "Home":
        return Colors.pinkAccent.shade100;
      case "Personal":
        return Colors.green.shade100;
      case "Work":
        return Colors.black;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _getIconBgColor(String? type) {
    switch (type) {
      case "Home":
        return Colors.pinkAccent;
      case "Personal":
        return Colors.green;
      case "Work":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

class ProgressCard extends StatelessWidget {
  final double progressPercentage;
  final List<TaskModel> tasks;

  const ProgressCard({
    super.key,
    required this.progressPercentage,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(26.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
        width: 335.w,
        height: 135.h,
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Your today's tasks \nalmost done!",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "${progressPercentage.toStringAsFixed(0)}%",
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          AppNavigator.navigateTo(
                            context,
                            ViewTasksPage(
                              tasks: tasks, // pass TaskModel list directly
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "View tasks",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaskGroupsSection extends StatelessWidget {
  final List<TaskModel> tasks;
  final List<Map<String, dynamic>> taskTypes;

  const TaskGroupsSection({
    super.key,
    required this.tasks,
    required this.taskTypes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Task Groups",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Column(
            children: taskTypes.map((type) {
              // Safe access with fallback
              final title = type["title"] as String? ?? "Unknown";
              final icon = type["icon"] as IconData? ?? Icons.help;
              final color = type["color"] as Color? ?? Colors.grey;

              int count = tasks.where((task) => task.type == title).length;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, color: color, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "$title Task",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "$count",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// class HeaderSection extends StatelessWidget {
//   final String name;
//   final String? password;
//   final VoidCallback? onEdit; // optional callback for editing name

//   const HeaderSection({
//     super.key,
//     required this.name,
//     this.password,
//     this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () {
//               // Navigator.push(
//               //   context,
//               //   MaterialPageRoute(
//               //     builder: (context) => Profilepage(
//               //       name: name,
//               //       password: password,
//               //     ),
//               //   ),
//               // );
//             },
//             child: CircleAvatar(
//               radius: 30,
//               backgroundImage: AssetImage(AppAssets.flag),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text("Hello!", style: TextStyle(fontSize: 16)),
//               Row(
//                 children: [
//                   Text(
//                     name,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                       color: Colors.black,
//                     ),
//                   ),
//                   if (onEdit != null)
//                     IconButton(
//                       icon: const Icon(Icons.edit, size: 20),
//                       onPressed: onEdit,
//                       tooltip: 'Edit Name',
//                     ),
//                 ],
//               ),
//             ],
//           ),
//           const Spacer(),
//         ],
//       ),
//     );
//   }
// }
