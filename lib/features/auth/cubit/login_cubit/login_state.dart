import '../../data/model/userModel.dart';

abstract class LoginState {  }
 
class InitialState extends LoginState {  }

class LoginPasswordVisibleState extends LoginState {  }
class LoginLoadingState extends LoginState { }

class LoginSuccessState extends LoginState { 
  final UserModel userModel;

  LoginSuccessState({required this.userModel});
}

class LoginErrorState extends LoginState { 
  final String error;

  LoginErrorState({required this.error});
}
