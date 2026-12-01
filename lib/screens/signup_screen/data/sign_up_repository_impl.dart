import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/login_response.dart';
import 'package:egmfoundation/models/response/user_detail_response_model.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/network/api_service.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/signup_screen/domain/sign_up_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: SignUpRepository)
class SignUpRepositoryImpl implements SignUpRepository {
  @override
  Future<Either<ErrorException, LoginResponse?>> getRegistration(
      request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.userRegistrationApi, json: request, dataProcess: "2");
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
}
