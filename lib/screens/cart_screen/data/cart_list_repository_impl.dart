import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/cart_count_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../network/api_service.dart';
import '../domain/cart_list_repository.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/models/response/cart_list_response_model.dart';

@Singleton(as: CartListRepository)
class CartListRepositoryImpl implements CartListRepository {
  @override
  Future<Either<ErrorException, CartListResponseModel?>> getCartList(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.getCartListApi, json: request, dataProcess: "2");
      final responseData = CartListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteCart(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.cartDeleteApi, json: request, dataProcess: "2");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartCountResponseModel?>> cartCount(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.cartCountApi, json: request, dataProcess: "2");
      final responseData = CartCountResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> deleteAllCart(
      request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.cartDeleteAllApi, json: request, dataProcess: "3");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> cartProductUpdate(
      request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.updateCartProduct, json: request, dataProcess: "3");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
