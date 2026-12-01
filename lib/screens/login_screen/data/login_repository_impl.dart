import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/login_response.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/network/api_service.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/login_screen/domain/login_repository.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/store_response_model.dart';
import '../../../models/response/user_detail_response_model.dart';

@Singleton(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository {
  @override
  Future<Either<ErrorException, LoginResponse?>> getLogin(request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.loginApi, json: request, dataProcess: "2");
      final responseData = LoginResponse.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, UserDetailResponseModel?>> getUserDetailLogin(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.userDetailApi}$id", dataProcess: "1");
      final responseData = UserDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, StoreResponseModel?>> getStoreData(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.storeDataApi}/$id", dataProcess: "1");
      final responseData = StoreResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CommonResponseModel?>> getAccountDelete(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.userDeleteApi}$id", dataProcess: "4");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
