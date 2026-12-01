import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/models/response/cart_list_response_model.dart';
import '../../../models/response/cart_count_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';

abstract class CartListRepository {
  Future<Either<ErrorException, CartListResponseModel?>> getCartList(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteCart(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteAllCart(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> cartProductUpdate(request);
  Future<Either<ErrorException, CartCountResponseModel?>> cartCount(request);
}