import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/login_response.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/new_password_repository.dart';

@Singleton(as: NewPasswordRepository)
class NewPasswordRepositoryImpl implements NewPasswordRepository {
  @override
  Future<Either<ErrorException, LoginResponse?>> newPassword(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.newPassword,
          json: request,
          dataProcess: "1");
      final responseData = LoginResponse.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}