import 'package:flutter/cupertino.dart';
import 'package:wholeflutter_course/MVVM/Data/Responce/api_responce.dart';
import 'package:wholeflutter_course/MVVM/Models/MoviesListModel.dart';
import 'package:wholeflutter_course/MVVM/Repositary/home_repositary.dart';


class HomeViewModel with ChangeNotifier {
  final _homeScreenRep = Homerepositary();
  ApiResponce<MovieLIstModel> movieList = ApiResponce.loading();

  setMoviesList(ApiResponce<MovieLIstModel> responseMoviesList) {
    movieList = responseMoviesList;
    notifyListeners();
  }

  Future<void> fetchMoviesListApi() async {
    setMoviesList(ApiResponce.loading());

    _homeScreenRep.getMoviesList().then((value) {
      setMoviesList(ApiResponce.completed(value));
    }).onError((error, stackTrace) {
      setMoviesList(ApiResponce.error(error.toString()));
    });
  }
}