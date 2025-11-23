import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:todooo/features/auth/data/model/userModel.dart';

import '../../../tasks/data/model/taskModel.dart';

// class HomeRepo {
//   Future<Either<String, UserModel>> getUser() async {
//     try {
//       var userData = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(FirebaseAuth.instance.currentUser!.uid)
//           .get();
//       UserModel user = UserModel.fromJson(userData.data()!);
//       return Right(user);
//     } catch (e) {
//       return Left(e.toString());
//     }
//   }

//   Future<Either<String, List<TaskModel>>> getTasks() async {
//     try {
//       var response = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(FirebaseAuth.instance.currentUser!.uid)
//           .collection('tasks')
//           .get();
//       var tasks = response.docs
//           .map((e) => TaskModel.fromJson(e.data()))
//           .toList();
//       return Right(tasks);
//     } catch (e) {
//       return Left(e.toString());
//     }
//   }
// }


class HomeRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Either<String, UserModel>> getUser() async {
    try {
      var userData = await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();
      UserModel user = UserModel.fromJson(userData.data()!);
      return Right(user);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<TaskModel>>> getTasks() async {
    try {
      var response = await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('tasks')
          .get();

      var tasks = response.docs
          .map((e) => TaskModel.fromJson(e.data(), e.id))
          .toList();

      return Right(tasks);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> addTask(TaskModel task) async {
    try {
      var taskRef = _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('tasks')
          .doc();

      await taskRef.set(task.toJson());
      return Right("Task Added Successfully");
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> updateTask(
    String taskId,
    TaskModel task,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('tasks')
          .doc(taskId)
          .update(task.toJson());
      return Right("Task Updated Successfully");
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> deleteTask(String taskId) async {
    try {
      await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('tasks')
          .doc(taskId)
          .delete();
      return Right("Task Deleted Successfully");
    } catch (e) {
      return Left(e.toString());
    }
  }
}
