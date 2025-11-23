import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todooo/features/auth/data/repo/auth_repo.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(InitialState());

  static LoginCubit get(context) => BlocProvider.of(context);
  bool passwordSecuer = true;
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  final AuthRepo repo = AuthRepo();
  XFile? image;

  final passwordController = TextEditingController();
  void togglePasswordVisibility() {
    passwordSecuer = !passwordSecuer;
    emit(LoginPasswordVisibleState());
  }

  void onLoginPressed() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    emit(LoginLoadingState());

    try {
      // Firebase Auth login
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      print("✅ Login success for user: ${credential.user?.uid}");

      // Firestore user data check
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(credential.user!.uid)
          .get();

      if (!doc.exists) {
        print("❌ No user data found in Firestore");
        emit(LoginErrorState(error: "No user data found in Firestore"));
        return;
      }

      // استدعاء AuthRepo
      final userModel = await repo.getUserData(credential.user!.uid);
      emit(LoginSuccessState(userModel: userModel));
    } on FirebaseAuthException catch (e) {
      print("❌ FirebaseAuth Error: ${e.code} - ${e.message}");
      emit(LoginErrorState(error: e.message ?? "Authentication failed"));
    } on FirebaseException catch (e) {
      print("❌ Firestore Error: ${e.code} - ${e.message}");
      emit(LoginErrorState(error: e.message ?? "Firestore error"));
    } catch (e) {
      print("❌ Unexpected Error: $e");
      emit(LoginErrorState(error: "Unexpected error: $e"));
    }
  }
}
