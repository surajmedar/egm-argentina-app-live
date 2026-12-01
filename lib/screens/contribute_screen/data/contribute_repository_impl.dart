import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/contribute_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/contribute_repository.dart';

@Singleton(as: ContributeRepository)
class ContributeRepositoryImpl implements ContributeRepository {
  @override
  Future<Either<ErrorException, ContributeResponseModel?>> getContribute(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.getContributeApi}$id", dataProcess: "1");
      final responseData = ContributeResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}