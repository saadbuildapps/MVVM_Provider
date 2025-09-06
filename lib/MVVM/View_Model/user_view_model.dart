import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wholeflutter_course/MVVM/Models/userModel.dart';

class UserViewModel with ChangeNotifier {
  Future<bool> saveUser(UserModel usermodel) async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('token', usermodel.token.toString());
    notifyListeners();
    return true;
  }

  Future <UserModel> getUser() async {
    final SharedPreferences sp = await SharedPreferences.getInstance();

     final String? token = sp.getString('token');
    return UserModel(token: token.toString());
  }

  Future<bool> removeToken()async
  {
     final SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove('token');
    return sp.clear();

  }
}
