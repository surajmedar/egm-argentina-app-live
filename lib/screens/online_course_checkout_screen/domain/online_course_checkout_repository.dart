import 'package:dartz/dartz.dart';

import '../../../models/response/add_address_response_model.dart';
import '../../../network/api_enum.dart';

abstract class OnlineCourseCheckoutRepository {
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(request);
}