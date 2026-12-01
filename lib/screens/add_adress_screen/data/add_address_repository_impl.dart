import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../models/response/add_address_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/add_address_repository.dart';

@Singleton(as: AddAddressRepository)
class AddAddressRepositoryImpl implements AddAddressRepository {
  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> addAddress(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.addAddressApi, json: request, dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> updateAddress(request) async {
    try {
      final response = await ApiHelper().apiPost(
          url:APIUrl.addAddressApi,
          json: request, dataProcess: "3");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}