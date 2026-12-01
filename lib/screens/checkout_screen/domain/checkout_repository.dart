import 'package:dartz/dartz.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/payment_select_response_model.dart';
import '../../../models/response/shipping_response_model.dart';
import '../../../network/api_enum.dart';

abstract class CheckoutRepository {
  Future<Either<ErrorException, AddAddressResponseModel?>> saveOrder(request);
  Future<Either<ErrorException, PaymentSelectResponseModel?>> getPaymentList(id);
  Future<Either<ErrorException, ShippingResponseModel?>> getShippingList(id);
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(request);
}