import 'package:dartz/dartz.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../network/api_enum.dart';

abstract class AddAddressRepository {
  Future<Either<ErrorException, AddAddressResponseModel?>> addAddress(request);
  Future<Either<ErrorException, AddAddressResponseModel?>> updateAddress(request);
}