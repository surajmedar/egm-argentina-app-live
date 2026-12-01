import 'package:dartz/dartz.dart';

import '../../../models/response/common_response_model.dart';
import '../../../models/response/phone_code_list.dart';
import '../../../network/api_enum.dart';

abstract class ContactUsRepository {
  Future<Either<ErrorException, CommonResponseModel?>> saveContact(request);
  Future<Either<ErrorException, PhoneCodeResponseModel?>> getCode();
}