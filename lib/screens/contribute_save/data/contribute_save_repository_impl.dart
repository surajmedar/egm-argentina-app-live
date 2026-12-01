import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/common_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/contribute_save_repository.dart';

@Singleton(as: ContributeSaveRepository)
class ContributeSaveRepositoryImpl implements ContributeSaveRepository {
  @override
  Future<Either<ErrorException, CommonResponseModel?>> saveContributeData(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.saveContribute, json: request, dataProcess: "2");
      final responseData = CommonResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
