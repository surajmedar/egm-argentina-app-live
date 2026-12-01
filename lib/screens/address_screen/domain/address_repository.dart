import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/models/response/address_list_response_model.dart';
import 'package:egmfoundation/models/response/cart_delete_response_model.dart';



abstract class AddressRepository {
  Future<Either<ErrorException, AddressListResponseModel?>> getAddress(id);
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteAddress(id);
}