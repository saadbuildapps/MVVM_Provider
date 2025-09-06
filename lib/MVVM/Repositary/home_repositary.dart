import 'package:wholeflutter_course/MVVM/Data/Network/BaseApiServices.dart';
import 'package:wholeflutter_course/MVVM/Data/Network/NetworkApiServices.dart';
import 'package:wholeflutter_course/MVVM/Models/MoviesListModel.dart';
import 'package:wholeflutter_course/MVVM/Resources/Components/app_url2.dart';

class Homerepositary {
  final BaseApiSevices _baseApiSevices = Networkapiservices();

  Future<dynamic> getMoviesList() async {
    try {
      dynamic responce =
          await _baseApiSevices.getGetApiResponce(AppUrl2.moviesListEndPoint);
    return   responce = MovieLIstModel.fromJson(responce);
    } catch (e) {

rethrow;
    }
  }
}
