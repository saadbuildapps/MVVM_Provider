import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wholeflutter_course/MVVM/Models/userModel.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/View_Model/user_view_model.dart';

class Splashservices3 {
  Future<UserModel> getUserData() => UserViewModel().getUser();

  Future<void> checkAuthentification(BuildContext context) async {
    getUserData().then((value) async {
      {
        if (value.token == 'null' || value.token == '') {
          await Future.delayed(const Duration(seconds: 3));

          Navigator.pushNamed(context, RoutesName.login);
        } else {
          await Future.delayed(const Duration(seconds: 3));

          Navigator.pushNamed(context, RoutesName.home);
        }
      }
    }).onError((error, stackTrace) {
      if(kDebugMode)
    {
      print(error.toString());
    }
    });
  }
}
