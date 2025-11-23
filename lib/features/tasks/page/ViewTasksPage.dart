import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/widgets/custom_text_input_field.dart';
import 'package:todooo/features/tasks/cubit/viewTask_cubit/view_tasks_cubit.dart';
import 'package:todooo/features/tasks/data/model/taskModel.dart';
import 'package:todooo/features/tasks/page/edit_task_page.dart';
import 'package:todooo/features/tasks/page/widgets/filter_widget.dart';

class ViewTasksPage extends StatefulWidget {
  final List<TaskModel> tasks;

  const ViewTasksPage({super.key, required this.tasks});

  @override
  State<ViewTasksPage> createState() => _ViewTasksPageState();
}

class _ViewTasksPageState extends State<ViewTasksPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ViewTasksCubit(initialTasks: widget.tasks),
      child: BlocBuilder<ViewTasksCubit, ViewTasksState>(
        builder: (context, state) {
          final cubit = context.read<ViewTasksCubit>();

          Color getStatusColor(TaskModel task) {
            final now = DateTime.now();
            final taskDate = task.taskDateTime;

            if (!task.isDone && taskDate.isBefore(now)) {
              return Colors.red;
            } else {
              return Colors.green.withAlpha(100);
            }
          }

          return Scaffold(
            backgroundColor: const Color(0xFFF5F7F6),
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text(
                "Tasks",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
            ),
            body: Column(
              children: [
                CustomTextInputField(
                  controller: _searchController,
                  onChanged: cubit.searchTasks,
                  hintText: TranslationKeys.search,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      const Text(
                        "Results",
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "$state.filteredTasks.length",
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
                const SizedBox(height: 16),
                Expanded(
                  child: TaskList(
                    tasks: state.filteredTasks,
                    getStatusColor: getStatusColor,
                    onTapTask: (task) async {
                      final updatedTask = await Navigator.push<TaskModel?>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditTaskPage(task: task),
                        ),
                      );
                      if (updatedTask != null) {
                        cubit.updateTask(updatedTask);
                      }
                    },
                  ),
                ),
              ],
            ),
            floatingActionButton: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  onPressed: () async {
                    final filterState = await showDialog(
                      context: context,
                      builder: (_) => BlocProvider.value(
                        value: context.read<ViewTasksCubit>(),
                        child: const FilterDialog(),
                      ),
                    );
                    if (filterState != null) {
                      context.read<ViewTasksCubit>().filterTasks(
                        category: filterState.selectedCategory,
                        status: filterState.selectedStatus,
                        date: filterState.pickedDate,
                        time: filterState.pickedTime,
                      );
                    }
                  },
                  icon: const Icon(Icons.tune, color: Colors.white, size: 24),
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class TaskList extends StatelessWidget {
  final List<TaskModel> tasks;
  final Color Function(TaskModel) getStatusColor;
  final Function(TaskModel) onTapTask;

  const TaskList({
    super.key,
    required this.tasks,
    required this.getStatusColor,
    required this.onTapTask,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemBuilder: (_, index) {
        final task = tasks[index];
        return TaskCard(
          task: task,
          getStatusColor: getStatusColor,
          onTap: () => onTapTask(task),
        );
      },
    );
  }
}

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final Color Function(TaskModel) getStatusColor;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.getStatusColor,
  });

  bool isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final taskDate = task.taskDateTime;

    final isCompleted = task.isDone;
    final isMissed =
        !isCompleted && taskDate.isBefore(now) && !isSameDay(taskDate, now);
    final isUpcoming = !isCompleted && taskDate.isAfter(now);

    final status = isCompleted
        ? 'Done'
        : (isMissed ? 'Missed' : (isUpcoming ? 'Upcoming' : 'In Progress'));

    final statusColor = isMissed
        ? Colors.red
        : isCompleted
        ? Colors.green
        : isUpcoming
        ? Colors.blue
        : Colors.orange;

    final statusIcon = isMissed
        ? Icons.error_outline
        : isCompleted
        ? Icons.check_circle
        : isUpcoming
        ? Icons.schedule
        : Icons.timelapse;

    final typeIcon = task.type == 'Home'
        ? Icons.home
        : task.type == 'Personal'
        ? Icons.person
        : Icons.work_outline_outlined;

    final typeColor = task.type == 'Home'
        ? Colors.pink
        : task.type == 'Personal'
        ? Colors.green
        : Colors.black;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.09),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                AppAssets.flag,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.description,
                    style: const TextStyle(color: Colors.black45, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(typeIcon, color: typeColor, size: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
