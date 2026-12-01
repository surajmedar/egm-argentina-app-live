import 'package:dartz/dartz.dart';

import '../../../models/response/contribute_response_model.dart';
import '../../../network/api_enum.dart';

abstract class ContributeRepository {
  Future<Either<ErrorException, ContributeResponseModel?>> getContribute(id);
}