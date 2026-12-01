import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/banner_response_model.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/network/api_service.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:injectable/injectable.dart';
import '../../../models/response/blog_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/category_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../domain/home_repository.dart';

@Singleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  @override
  Future<Either<ErrorException, BannerResponseModel?>> getBanners(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.bannersApi}$id", dataProcess: "1");
      final responseData = BannerResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CategoryResponseModel?>> getCategories(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.topCategoriesApi}$id", dataProcess: "1");
      final responseData = CategoryResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, ProductResponseModel?>> getProducts(request) async {
    try {
      final response = await ApiHelper().apiPost(url:APIUrl.getProductsApi, json: request, dataProcess: "2");
      final responseData = ProductResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, BlogResponseModel?>> getBlogs(id) async {
    try {
      final response = await ApiHelper().apiGet(url: "${APIUrl.getBlogApi}$id", dataProcess: "1");
      final responseData = BlogResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }

  @override
  Future<Either<ErrorException, CartDeleteResponseModel?>> addWishList(request) async {
    try {
      final response = await ApiHelper().apiPost(url: APIUrl.addWishList, json: request, dataProcess: "2");
      final responseData = CartDeleteResponseModel.fromJson(response.data);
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