import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:egmfoundation/models/response/login_response.dart';
import 'package:egmfoundation/network/api_enum.dart';
import '../../../models/response/store_response_model.dart';
import '../../../models/response/user_detail_response_model.dart';

abstract class LoginRepository {
  Future<Either<ErrorException, LoginResponse?>> getLogin(request);
  Future<Either<ErrorException, UserDetailResponseModel?>> getUserDetailLogin(id);
  Future<Either<ErrorException, StoreResponseModel?>> getStoreData(id);
  Future<Either<ErrorException, CommonResponseModel?>> getAccountDelete(id);
}