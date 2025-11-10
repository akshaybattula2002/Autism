class MyException implements Exception {
  String? heading;
  String? msg;

  MyException({this.heading, this.msg});

  @override
  String toString() {
    return '$heading: $msg';
  }
}

class UnAuthorisedException extends MyException {
  UnAuthorisedException(String msg)
      : super(heading: "Unauthorized Exception", msg: msg);
}

class FetchDataException extends MyException {
  FetchDataException(String msg) : super(heading: "Fetch Exception", msg: msg);
}

class BadRequestException extends MyException {
  BadRequestException(String msg)
      : super(heading: "BadRequest Exception", msg: msg);
}

class InvalidInputException extends MyException {
  InvalidInputException(String msg)
      : super(heading: "InvalidInput Exception", msg: msg);
}
