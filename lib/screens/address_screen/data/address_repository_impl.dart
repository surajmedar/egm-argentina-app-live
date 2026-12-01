import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/address_repository.dart';
import '../../../models/response/address_list_response_model.dart';
import 'package:egmfoundation/models/response/cart_delete_response_model.dart';

@Singleton(as: AddressRepository)
class AddressRepositoryImpl implements AddressRepository {
  @override
  Future<Either<ErrorException, AddressListResponseModel?>> getAddress(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.getAddressApi}$id", dataProcess: "1");
      final responseData = AddressListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteAddress(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.deleteAddress}$id", dataProcess: "4");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
