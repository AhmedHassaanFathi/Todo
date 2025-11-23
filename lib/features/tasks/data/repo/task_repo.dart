import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:todooo/features/tasks/data/model/taskModel.dart';

// class TaskRepo {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // المسار: users/{userId}/tasks
//   CollectionReference<Map<String, dynamic>> _tasksCollection(String userId) {
//     return _firestore.collection('users').doc(userId).collection('tasks');
//   }

//   // إضافة تاسك
//   Future<void> addTask(String userId, TaskModel task) async {
//     await _tasksCollection(userId).add(task.toJson());
//   }

//   // تحديث تاسك
//   Future<void> updateTask(String userId, String taskId, TaskModel task) async {
//     await _tasksCollection(userId).doc(taskId).update(task.toJson());
//   }

//   // مسح تاسك
//   Future<void> deleteTask(String userId, String taskId) async {
//       await _tasksCollection(userId).doc(taskId).delete();
//   }

//   // جلب كل التاسكات (ستريم علشان التحديث لحظي)
//   Stream<List<TaskModel>> getTasks(String userId) {
//     return _tasksCollection(userId).snapshots().map((snapshot) {
//       return snapshot.docs.map((doc) {
//         return TaskModel.fromJson(doc.data()!, doc.id);
//       }).toList();
//     });
//   }

//   // جلب تاسك واحدة
//   Future<TaskModel?> getTaskById(String userId, String taskId) async {
//     final doc = await _tasksCollection(userId).doc(taskId).get();
//     if (doc.exists) {
//       return TaskModel.fromJson(doc.data()!, doc.id);
//     }
//     return null;
//   }
// }

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:dartz/dartz.dart';
// import 'package:todooo/features/tasks/data/model/taskModel.dart';

class TaskRepo {
  // Singleton
  TaskRepo._privateConstructor();
  static final TaskRepo _instance = TaskRepo._privateConstructor();
  factory TaskRepo() => _instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // final CollectionReference _tasksCollection =
  //     FirebaseFirestore.instance.collection('tasks');
 CollectionReference<Map<String, dynamic>> _tasksCollection(String userId) {
    return _firestore.collection('users').doc(userId).collection('tasks');
  }

  Future<Either<String, TaskModel>> addTask(TaskModel task) async {
    try {
      final docRef = await _tasksCollection(task.userId).add(task.toJson());
      final newTask = task.copyWith(id: docRef.id);
      return Right(newTask);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<TaskModel>>> getTasks(String userId) async {
    try {
      final snapshot =
          await _tasksCollection(userId).where('userId', isEqualTo: userId).get();
      final tasks = snapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data(), doc.id))
          .toList();
      return Right(tasks);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, Unit>> updateTask(TaskModel task) async {
    try {
      await _tasksCollection(task.userId).doc(task.id).update(task.toJson());
      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, Unit>> deleteTask(String userId, String taskId) async {
    try {
      await _tasksCollection(userId).doc(taskId).delete();
      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

