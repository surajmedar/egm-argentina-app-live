import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/login_response.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/forget_password_repository.dart';

@Singleton(as: ForgetPasswordRepository)
class ForgetPasswordRepositoryImpl implements ForgetPasswordRepository {
  @override
  Future<Either<ErrorException, LoginResponse?>> forgetPassword(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.forgetPasswordApi, json: request, dataProcess: "1");
      final responseData = LoginResponse.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
