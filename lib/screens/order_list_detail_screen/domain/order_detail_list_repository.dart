import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/order_detail_list_response_model.dart';
import '../../../models/response/address_detail_response_model.dart';
import '../../../network/api_enum.dart';

abstract class OrderDetailListRepository {
  Future<Either<ErrorException, OrderDetailListResponseModel?>> getOrderDetailList(id);
  Future<Either<ErrorException, AddressDetailResponseModel?>> getBillingAddressDetail(id);
  Future<Either<ErrorException, AddressDetailResponseModel?>> getShippingAddressDetail(id);
}