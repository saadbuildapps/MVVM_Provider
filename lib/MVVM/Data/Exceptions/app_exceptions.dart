class AppExceptions implements Exception {
  final _message;

  final _prefix;
  AppExceptions([this._message, this._prefix]);

  @override // 
  String toString() {
    return '$_prefix,$_message';
  }
}



class FetchDataException extends AppExceptions {
  FetchDataException([String? message])
      : super(message, 'Error during Communication');
}

class BadRequestException extends AppExceptions {

BadRequestException([String? message]) : super(message, 'invalid request');
}

class UnauthorizedException extends AppExceptions {
  UnauthorizedException([String? message])
      : super(message, 'unauthorized messgage');
}

class InvalidInputException extends AppExceptions {
  InvalidInputException([String? message]) : super(message, 'invalid input');
}

