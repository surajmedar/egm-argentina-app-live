import 'package:dartz/dartz.dart';
import '../../../models/response/login_response.dart';
import '../../../network/api_enum.dart';

abstract class NewPasswordRepository {
  Future<Either<ErrorException, LoginResponse?>> newPassword(request);
}