import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todooo/features/auth/cubit/register_cubit/register_state.dart';
import 'package:todooo/features/auth/data/repo/auth_repo.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(InitialState());
  XFile? image;

  static RegisterCubit get(context) => BlocProvider.of(context);
  var formKey = GlobalKey<FormState>();
  bool result = true;
  bool passwordSecure = true;
  bool confirmPasswordSecure = true;

  final usernameController = TextEditingController();
  final emailController = TextEditingController();

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  void changePasswordVisibility() {
    passwordSecure = !passwordSecure;
    emit(RegisterPasswordVisible());
  }

  void changeConfirmPasswordVisibility() {
    confirmPasswordSecure = !confirmPasswordSecure;
    emit(RegisterChangeConfirmPasswordVisibility());
  }

  onRegisterPressed() async {
    if (!formKey.currentState!.validate()) return;

    emit(RegisterLoadingState());

    AuthRepo auth = AuthRepo();

    var response = await auth.register(
      name: usernameController.text,
      email: emailController.text,
      password: passwordController.text,
    );
    response.fold(
      (String error) => emit(RegisterErrorState(error: error)),
      (userModel) => emit(RegisterSuccessState(userModel: userModel)),
    );
  }
}
