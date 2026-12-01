import 'package:dartz/dartz.dart';
import '../../../models/response/login_response.dart';
import '../../../network/api_enum.dart';

abstract class ForgetPasswordRepository {
  Future<Either<ErrorException, LoginResponse?>> forgetPassword(request);
}