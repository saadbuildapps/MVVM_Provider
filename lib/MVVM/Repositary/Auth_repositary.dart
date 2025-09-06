import 'package:wholeflutter_course/MVVM/Data/Network/BaseApiServices.dart';
import 'package:wholeflutter_course/MVVM/Data/Network/NetworkApiServices.dart';
import 'package:wholeflutter_course/MVVM/Resources/Components/app_url2.dart';

class Authrepositary {
//  final   BaseApiSevices _apiSevices = Networkapiservices();
  final BaseApiSevices _apiSevices = Networkapiservices();

  Future<dynamic> loginAPi(dynamic data) async {
    try {
      dynamic responce =
          await _apiSevices.getPostApiResponce(AppUrl2.loginEndpont, data);

      return responce;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> registerApi(dynamic data) async {
    try {
      dynamic responce = await _apiSevices.getPostApiResponce(
          AppUrl2.registerApiEndpont, data);

      return responce;
    } catch (e) {
      rethrow;
    }
  }
}
