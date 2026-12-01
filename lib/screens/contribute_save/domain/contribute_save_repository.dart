import 'package:dartz/dartz.dart';
import '../../../network/api_enum.dart';
import '../../../models/response/common_response_model.dart';

abstract class ContributeSaveRepository {
  Future<Either<ErrorException, CommonResponseModel?>> saveContributeData(request);
}