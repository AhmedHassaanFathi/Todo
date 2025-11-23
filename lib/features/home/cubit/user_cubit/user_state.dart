import '../../../auth/data/model/userModel.dart';
// import '../../../auth/data/models/user_model.dart';

abstract class UserState{}

class UserInitial extends UserState{}
class UserLoading extends UserState{}
class UserSuccess extends UserState
{
  UserModel user;
  UserSuccess({required this.user});
}
class UserError extends UserState
{
  String error;
  UserError({required this.error});
}