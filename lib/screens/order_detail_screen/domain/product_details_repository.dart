import 'package:dartz/dartz.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/login_response.dart';
import '../../../models/response/product_details_response_model.dart';
import '../../../models/response/product_media_list_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../../../models/response/product_review_response_model.dart';
import '../../../network/api_enum.dart';

abstract class ProductDetailsRepository {
  Future<Either<ErrorException, ProductDetailsResponseModel?>> getProductDetails(id);
  Future<Either<ErrorException, LoginResponse?>> addToCart(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> addWishList(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> removeWishList(request);
  Future<Either<ErrorException, ProductMediaListResponseModel?>> getProductMediaList(id);
  Future<Either<ErrorException, ProductReviewResponseModel?>> getReview(id);
  Future<Either<ErrorException, ProductResponseModel?>> getSimilarProduct(id);
  Future<Either<ErrorException, CartDeleteResponseModel?>> submitReview(request);
  Future<Either<ErrorException, AddAddressResponseModel?>> saveOrder(request);
}