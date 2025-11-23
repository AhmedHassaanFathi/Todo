import '../../data/model/userModel.dart';

abstract class RegisterState {}

class InitialState extends RegisterState {}
class RegisterPasswordVisible extends RegisterState {}
class RegisterChangeConfirmPasswordVisibility extends RegisterState {}

class RegisterLoadingState extends RegisterState {}
class RegisterSuccessState extends RegisterState {
  final UserModel userModel;

  RegisterSuccessState({required this.userModel});
}
class RegisterErrorState extends RegisterState {
  final String error;

  RegisterErrorState({required this.error});
}
