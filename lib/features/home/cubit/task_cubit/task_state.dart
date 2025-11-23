
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../tasks/data/model/taskModel.dart';


 class TasksState {
  final List<TaskModel> tasks;
  final String username;

  TasksState({this.tasks = const [], this.username = ""});
  TasksState copyWith({
    List<TaskModel>? tasks,
    String? username,
  }) {
    return TasksState(
      tasks: tasks ?? this.tasks,
      username: username ?? this.username,
    );
  }
}
class TasksInitial extends TasksState {
  @override
  final String username;
  TasksInitial({this.username = ""});
}


class TasksLoading extends TasksState {}

class TasksError extends TasksState {
  @override
  final String error;
  TasksError({required this.error});
}

class TasksSuccess extends TasksState {
  
  @override
  final List<TaskModel> tasks;
  TasksSuccess({required this.tasks});
}
