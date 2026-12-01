import 'package:dartz/dartz.dart';

import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/wishlist_response_model.dart';
import '../../../network/api_enum.dart';

abstract class WishListRepository {
  Future<Either<ErrorException, WishListResponseModel?>> getWishList(id);
  Future<Either<ErrorException, CartDeleteResponseModel?>> removeWishList(request);
}