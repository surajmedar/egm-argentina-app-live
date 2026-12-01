import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/wishlist_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/wish_list_repository.dart';

@Singleton(as: WishListRepository)
class WishListRepositoryImpl implements WishListRepository {
  @override
  Future<Either<ErrorException, WishListResponseModel?>> getWishList(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.wishList}$id", dataProcess: "1");
      final responseData = WishListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> removeWishList(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.removeWishList, json: request, dataProcess: "4");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}