import 'package:dartz/dartz.dart';

import '../../../models/response/common_response_model.dart';
import '../../../network/api_enum.dart';

abstract class ChangePassRepository {
  Future<Either<ErrorException, CommonResponseModel?>> changePassword(request);
}