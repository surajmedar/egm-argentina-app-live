import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/common_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/change_pass_repository.dart';

@Singleton(as: ChangePassRepository)
class ChangePassRepositoryImpl implements ChangePassRepository {
  @override
  Future<Either<ErrorException, CommonResponseModel?>> changePassword(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.changePassword,
          json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}