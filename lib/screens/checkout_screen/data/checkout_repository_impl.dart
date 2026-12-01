import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/payment_select_response_model.dart';
import '../../../models/response/shipping_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import 'package:egmfoundation/screens/checkout_screen/domain/checkout_repository.dart';

@Singleton(as: CheckoutRepository)
class CheckoutRepositoryImpl implements CheckoutRepository {
  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> saveOrder(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.saveOrderApi, json: request, dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, PaymentSelectResponseModel?>> getPaymentList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getPaymentListApi}$id", dataProcess: "1");
      final responseData = PaymentSelectResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ShippingResponseModel?>> getShippingList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getShippingListApi}$id", dataProcess: "1");
      final responseData = ShippingResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> saveCourse(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.saveCourseOrderApi, json: request, dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}