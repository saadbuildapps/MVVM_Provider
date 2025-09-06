import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wholeflutter_course/MVVM/Models/userModel.dart';
import 'package:wholeflutter_course/MVVM/Repositary/Auth_repositary.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/utiles/utils.dart';
import 'package:wholeflutter_course/MVVM/View_Model/user_view_model.dart';

class AutthViewModel with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;

    notifyListeners();
  }

  bool _signUP_loading = false;
  bool get SignUP_loading => _signUP_loading;

  void setSignUPLoading(bool value) {
    _signUP_loading = value;

    notifyListeners();
  }

  final _myrepositary = Authrepositary();

  Future<void> loginApi(dynamic data, BuildContext context) async {
    setLoading(true);
    _myrepositary.loginAPi(data).then((value) {
      final userprefrances = Provider.of<UserViewModel>(context, listen: false);
      userprefrances.saveUser(UserModel(token: value['token'].toString()));

      Utils2.flushBarErrorMessage('Login Successfully', context);
      Navigator.pushNamed(context, RoutesName.home);
      setLoading(false);
    }).onError((error, stackTrace) {
      setLoading(false);

      Utils2.flushBarErrorMessage(error.toString(), context);
    });
  }

  Future<void> signUpApi(dynamic data, BuildContext context) async {
    setSignUPLoading(true);
    _myrepositary.registerApi(data).then((value) {
      Navigator.pushNamed(context, RoutesName.home);

      Utils2.flushBarErrorMessage('SignUp Successfully', context);
      setSignUPLoading(false);
    }).onError((error, stackTrace) {
      setSignUPLoading(false);

      Utils2.flushBarErrorMessage(error.toString(), context);
    });
  }
}
