import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/request/cart_list_request_model.dart';
import 'package:egmfoundation/models/response/cart_count_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:notification_center/notification_center.dart';
import '../../models/request/cart_count_request_model.dart';
import '../../models/request/cart_delete_all.dart';
import '../../models/request/cart_delete_request_model.dart';
import '../../models/request/cart_product_quantity_request_model.dart';
import '../../models/response/cart_delete_response_model.dart';
import '../../models/response/cart_list_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/cart_list_repository.dart';

part 'cart_list_state.dart';

@Injectable()
class CartListCubit extends Cubit<CartListState> {
  CartListCubit(this.repository) : super(CartListInitial());
  final CartListRepository repository;

  List<CartProductList>? cartProductList;
  CartModel? cartModel;
  String? cartTotalCount = "";

  Future<void> getCartList(bool isLoader) async {
    if (isLoader) {
      emit(CartListLoading());
    }

    final loginRequest =
        CartListRequestModel(userId: UserSessionManager.getUserId());
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, CartListResponseModel?> result =
        await repository.getCartList(json);
    result.fold(
      (failure) => emit(CartListFailure(message: failure.message)),
      (response) => _handleAddToCartResponse(response!),
    );
  }

  void _handleAddToCartResponse(CartListResponseModel response) {
    NotificationCenter().notify('updateCounter', data: 1);
    if (response.cartModel != null) {
      cartModel = response.cartModel;
      cartProductList = response.cartModel?.cartProductList ?? [];
      emit(CartListLoaded());
    } else {
      emit(CartListFailure(message: response.message));
    }
  }

  Future<void> deleteCart(String? id) async {
    final cartRequest = CartDeleteRequestModel(cartProductMappingId: id);
    final json = jsonEncode(cartRequest);
    final Either<ErrorException, CartDeleteResponseModel?> loginResult =
        await repository.deleteCart(json);

    loginResult.fold(
      (failure) => emit(CartListFailure(message: failure.message)),
      (response) => _handleCartResponse(response!),
    );
  }

  void _handleCartResponse(CartDeleteResponseModel response) {
    NotificationCenter().notify('updateCounter', data: 1);
    if (response.booleanModel != null) {
      getCartList(false);
    } else {
      emit(CartListFailure(message: response.message));
    }
  }

  Future<void> cartCount() async {
    final cartRequest =
        CartCountRequestModel(userId: UserSessionManager.getUserId());
    final json = jsonEncode(cartRequest);
    final Either<ErrorException, CartCountResponseModel?> countResult =
        await repository.cartCount(json);

    countResult.fold(
      (failure) => emit(CartListFailure(message: failure.message)),
      (response) => _handleCartCountResponse(response!),
    );
  }

  void _handleCartCountResponse(CartCountResponseModel response) {
    cartTotalCount = response.response;
    emit(CartListLoaded());
  }

  Future<void> deleteAllCart() async {
    final cartRequest =
        CartDeleteAllRequestModel(userId: UserSessionManager.getUserId());
    final json = jsonEncode(cartRequest);
    final Either<ErrorException, CartDeleteResponseModel?> loginResult =
        await repository.deleteAllCart(json);

    loginResult.fold(
      (failure) => emit(CartListFailure(message: failure.message)),
      (response) => _handleDeleteAllCartResponse(response!),
    );
  }

  void _handleDeleteAllCartResponse(CartDeleteResponseModel response) {
    NotificationCenter().notify('updateCounter', data: 1);
    if (response.booleanModel != null) {
      getCartList(false);
    } else {
      emit(CartListFailure(message: response.message));
    }
  }

  Future<void> cartProductUpdate({
    int? cartProductMappingId,
    int? productId,
    int? quantity,
  }) async {
    final cartRequest = CartProductQuantityRequestModel(
        cartProductMappingId: cartProductMappingId,
        userId: int.tryParse(UserSessionManager.getUserId()),
        productId: productId,
        quantity: quantity);
    final json = jsonEncode(cartRequest);
    final Either<ErrorException, CartDeleteResponseModel?> updateProductResult =
        await repository.cartProductUpdate(json);

    updateProductResult.fold(
      (failure) => emit(CartListFailure(message: failure.message)),
      (response) => _handleCartProductResponse(response!),
    );
  }

  void _handleCartProductResponse(CartDeleteResponseModel response) {
    NotificationCenter().notify('updateCounter', data: 1);
    if (response.booleanModel != null) {
      getCartList(false);
    } else {
      emit(CartListFailure(message: response.message));
    }
  }
}
