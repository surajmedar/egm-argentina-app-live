import 'package:dartz/dartz.dart';

import '../../../models/response/address_detail_response_model.dart';
import '../../../network/api_enum.dart';

abstract class AddressDetailRepository {
  Future<Either<ErrorException, AddressDetailResponseModel?>> getAddressDetail(id);
}