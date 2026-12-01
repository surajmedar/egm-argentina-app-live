import 'package:dartz/dartz.dart';
import 'package:egmfoundation/screens/order_list_detail_screen/domain/order_detail_list_repository.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/address_detail_response_model.dart';
import '../../../models/response/order_detail_list_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';

@Singleton(as: OrderDetailListRepository)
class OrderDetailListRepositoryImpl implements OrderDetailListRepository {
  @override
  Future<Either<ErrorException, OrderDetailListResponseModel?>>
      getOrderDetailList(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.orderDetailListApi}$id", dataProcess: "1");
      final responseData = OrderDetailListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddressDetailResponseModel?>>
      getBillingAddressDetail(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.getAddressDetail}$id", dataProcess: "1");
      final responseData = AddressDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddressDetailResponseModel?>>
      getShippingAddressDetail(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.getAddressDetail}$id", dataProcess: "1");
      final responseData = AddressDetailResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
