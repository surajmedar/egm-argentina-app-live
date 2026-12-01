import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/add_address_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/login_response.dart';
import '../../../models/response/product_details_response_model.dart';
import '../../../models/response/product_media_list_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../../../models/response/product_review_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/product_details_repository.dart';

@Singleton(as: ProductDetailsRepository)
class ProductRepositoryImpl implements ProductDetailsRepository {
  @override
  Future<Either<ErrorException, ProductDetailsResponseModel?>>
      getProductDetails(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.getProductDetailsApi}$id", dataProcess: "1");
      final responseData = ProductDetailsResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, LoginResponse?>> addToCart(request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.addToCartApi, json: request, dataProcess: "2");
      final responseData = LoginResponse.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> addWishList(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.addWishList, json: request, dataProcess: "2");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> removeWishList(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.removeWishList, json: request, dataProcess: "4");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ProductMediaListResponseModel?>>
      getProductMediaList(id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.productMediaList}1/$id", dataProcess: "1");
      final responseData =
          ProductMediaListResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ProductReviewResponseModel?>> getReview(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.reviewList}$id", dataProcess: "1");
      final responseData = ProductReviewResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ProductResponseModel?>> getSimilarProduct(
      id) async {
    try {
      final response = await ApiHelper()
          .apiGet(url: "${APIUrl.similarProductList}$id", dataProcess: "1");
      final responseData = ProductResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> submitReview(
      request) async {
    try {
      final response = await ApiHelper()
          .apiPost(url: APIUrl.submitReview, json: request, dataProcess: "2");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, AddAddressResponseModel?>> saveOrder(
      request) async {
    try {
      final response = await ApiHelper().apiPost(
          url: APIUrl.saveDigitalOrderApi, json: request, dataProcess: "2");
      final responseData = AddAddressResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}
