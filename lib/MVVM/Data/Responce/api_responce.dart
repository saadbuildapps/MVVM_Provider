import 'package:wholeflutter_course/MVVM/Data/Responce/status.dart';

class ApiResponce<T> {
  Status? status;
  T? data;
  String? message;

  ApiResponce({this.data, this.message, this.status});

  ApiResponce.loading() : status = Status.LOADING;
  ApiResponce.completed(this.data) : status = Status.COMPLETED;
  ApiResponce.error(this.message) : status = Status.ERROR;
  @override
  String toString() {
    return "Status: \n $status Message \n $message Data \n $data";
  }
}
