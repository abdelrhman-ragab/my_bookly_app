import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  const Failure(this.errMessage);
}

class ServiceFailure extends Failure {
  ServiceFailure(super.errMessage);

  factory ServiceFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServiceFailure("Connection Timeout with ApiServer");
      case DioExceptionType.sendTimeout:
        return ServiceFailure("Send Timeout with ApiServer");
      case DioExceptionType.receiveTimeout:
        return ServiceFailure("Receive Timeout with ApiServer");

      case DioExceptionType.badResponse:
        return ServiceFailure.fromRsponse(
          dioError.response!.statusCode!,
          dioError.response!.data,
        );
      case DioExceptionType.cancel:
        return ServiceFailure("Request to ApiServer was canceled");
      case DioExceptionType.connectionError:
        return ServiceFailure("Connection Error");
      case DioExceptionType.unknown:
        if (dioError.message!.contains("SocketException")) {
          return ServiceFailure("Unexpected Error, please try again");
        }
        return ServiceFailure("An unknown error occurred. Please try again later.");
      default:
        return ServiceFailure("Oops, There was an Error, please try again");
    }
  }

  factory ServiceFailure.fromRsponse(int statusCode, dynamic respons) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServiceFailure(respons["error"]["message"]);
    } else if (statusCode == 404) {
      return ServiceFailure("Your request not found, please try later!");
    } else if (statusCode == 500) {
      return ServiceFailure("Internal Server Error, please try later!");
    } else {
      return ServiceFailure("Oops, There was an Error, please try again");
    }
  }
}
