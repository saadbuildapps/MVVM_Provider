import 'dart:convert';
import 'dart:io';

import 'package:wholeflutter_course/MVVM/Data/Exceptions/app_exceptions.dart';
import 'package:wholeflutter_course/MVVM/Data/Network/BaseApiServices.dart';
import 'package:http/http.dart'  as http ; 

class Networkapiservices extends BaseApiSevices {
  @override
  Future getGetApiResponce(String url) async {
    dynamic responcejson;
    try {
      final responce =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

      responcejson = returnResponce(responce);
    } on SocketException {
      throw FetchDataException();
    }

    return responcejson;
  }

  @override
  Future getPostApiResponce(String url, dynamic data) async {
    dynamic responcejson;
    try {
      http.Response response = await   http.post(Uri.parse(url), body: data)
          .timeout( const Duration(seconds: 10));

      responcejson = returnResponce(response);
    } on SocketException {
      throw FetchDataException('No internet connection');
    }

    return responcejson;
  }

  dynamic returnResponce(http.Response responce) {
    dynamic responcejson;
    switch (responce.statusCode) {
      case 200:
        {
          // dynamic responcejson= jsonDecode(responce.body);

          responcejson = jsonDecode(responce.body);
          return responcejson;
        }
      case 400:
        {
          throw BadRequestException(responce.body.toString());
        }

      case 404:
        {
          throw UnauthorizedException(responce.body.toString());
        }

      default:
        {
          throw FetchDataException(
              "Error  occurred while communicating with server "
                      'with status  code' +
                  responce.statusCode.toString());
        }
    }
  }
}
