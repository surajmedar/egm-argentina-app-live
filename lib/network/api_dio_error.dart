import 'package:dio/dio.dart';
import 'api_enum.dart';

abstract class ApiDioCallError {
  factory ApiDioCallError.timeout() => const ApiTimeout();

  factory ApiDioCallError.serverError() => const ServerError();

  factory ApiDioCallError.invalidUser() => const InvalidUser();

  factory ApiDioCallError.failure(ApiError error) => ApiFailureDio(error);

  factory ApiDioCallError.callFailure(Response response) {
    if (response.statusCode == 409) {
      return UnauthorizedDioCallFailure(response);
    }
    return ApiDioCallFailure(response);
  }

  const ApiDioCallError();
}

class ServerError extends ApiDioCallError {
  const ServerError();

  @override
  String toString() => 'Server error, Please try again';
}

class InvalidUser extends ApiDioCallError {
  const InvalidUser();

  @override
  String toString() => 'invalid';
}

class ApiTimeout extends ApiDioCallError {
  const ApiTimeout();

  @override
  String toString() => 'Api Timeout, Please try again';
}

class UnauthorizedDioCallFailure extends ApiDioCallError {
  final Response response;

  const UnauthorizedDioCallFailure(this.response);

  @override
  String toString() {
    return "";
  }
}

class UnauthorizedExceptionDio implements Exception {
  final UnauthorizedDioCallFailure data;

  UnauthorizedExceptionDio(this.data);
}

class ApiFailureDio extends ApiDioCallError {
  final ApiError error;

  const ApiFailureDio(this.error);

  @override
  String toString() => error.errorMessage ?? 'Server Error';
}

class ApiDioCallFailure extends ApiDioCallError {
  final Response response;

  ApiDioCallFailure(this.response);

  @override
  String toString() {
    return "";
  }
}

ErrorException getErrorFromException(dynamic err) {
  if (err is ApiTimeout) {
    return const ErrorException(key: 'ApiTimeout', message: 'Api call timed-out');
  } else if (err is ApiDioCallError) {
    return ErrorException(key: err.toString(), message: err.toString());
  } else if (err is ErrorException) {
    return ErrorException(
        key: err.message.toString(),message: err.message.toString());
  } else if (err is ArgumentError) {
    return const ErrorException(
        key: "", message: "Network error, Please try again");
  } else if (err is UnimplementedError) {
    return ErrorException(key: err.toString(), message: err.message.toString());
  } else if (err is TypeError) {
    return ErrorException(key: err.toString(), message: err.toString());
  } else {
    return ErrorException(key: err, message: err.toString());
  }
}