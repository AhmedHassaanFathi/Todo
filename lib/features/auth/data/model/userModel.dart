import '../../../../core/utils/app_assets.dart';

class UserModel {
  late String id;
  late String username;
  late String email;
  String? password;
  late String? image = AppAssets.flag;
  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.password,
     this.image,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    // password = json['password'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['username'] = username;
    data['email'] = email;
    data['password'] = password;
    data['image'] = image;
    return data;
  }





}