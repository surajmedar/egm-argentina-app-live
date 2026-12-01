import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/orders_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/order_repository.dart';

@Singleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  @override
  Future<Either<ErrorException, OrdersResponseModel?>> getOrders(userId, id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getOrderListApi}$userId/$id", dataProcess: "1");
      final responseData = OrdersResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

}