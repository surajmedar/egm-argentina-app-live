import 'package:dartz/dartz.dart';
import '../../../models/response/orders_response_model.dart';
import '../../../network/api_enum.dart';

abstract class OrderRepository {
  Future<Either<ErrorException, OrdersResponseModel?>> getOrders(userId, id);
}