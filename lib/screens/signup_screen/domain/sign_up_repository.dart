import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/login_response.dart';
import 'package:egmfoundation/network/api_enum.dart';
import '../../../models/response/user_detail_response_model.dart';

abstract class SignUpRepository {
  Future<Either<ErrorException, LoginResponse?>> getRegistration(request);
  Future<Either<ErrorException, UserDetailResponseModel?>> getUserDetailLogin(id);
}