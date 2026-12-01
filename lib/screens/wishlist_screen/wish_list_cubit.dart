import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/wish_list_request_model.dart';
import '../../models/response/cart_delete_response_model.dart';
import '../../models/response/wishlist_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/wish_list_repository.dart';

part 'wish_list_state.dart';

@Injectable()
class WishListCubit extends Cubit<WishListState> {
  WishListCubit(this.repository) : super(WishListInitial());
  final WishListRepository repository;
  List<ListOfWish>? listOfWish;

  Future<void> getWishList() async {
    emit(WishListLoading());
    final Either<ErrorException, WishListResponseModel?> wishListResult =
    await repository.getWishList(UserSessionManager.getUserId());
    wishListResult.fold(
          (failure) => emit(WishListError(message: failure.message)),
          (response) => _handleOrdersResponse(response!),
    );
  }

  void _handleOrdersResponse(WishListResponseModel response) {
    if (response.wishList != null) {
      listOfWish = response.wishList?.listOfWish ?? [];
      emit(WishListSuccess());
    } else {
      emit(WishListError(message: response.message));
    }
  }

  Future<void> removeWishList({int? userId, int? productId, int? index}) async {
    final addWishListRequest = WishListRequestModel(
        userId: userId,
        productId: productId
    );
    final json = jsonEncode(addWishListRequest);
    final Either<ErrorException, CartDeleteResponseModel?> wishResult = await repository.removeWishList(json);

    wishResult.fold(
          (failure) => emit(WishListError(message: failure.message)),
          (response) => _handleCartResponse(response!, productId!),
    );
  }

  void _handleCartResponse(CartDeleteResponseModel response, int productId) {
    if (response.booleanModel != null) {
      listOfWish?.removeWhere((item) => item.productId == productId);
      getWishList();
      emit(WishListRemoved());
    } else {
      emit(WishListError(message: response.message));
    }
  }
}
