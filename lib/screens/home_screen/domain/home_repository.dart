import 'package:dartz/dartz.dart';
import '../../../models/response/banner_response_model.dart';
import '../../../models/response/blog_response_model.dart';
import '../../../models/response/cart_delete_response_model.dart';
import '../../../models/response/category_response_model.dart';
import '../../../models/response/product_response_model.dart';
import '../../../network/api_enum.dart';

abstract class HomeRepository {
  Future<Either<ErrorException, BannerResponseModel?>> getBanners(id);
  Future<Either<ErrorException, CategoryResponseModel?>> getCategories(id);
  Future<Either<ErrorException, ProductResponseModel?>> getProducts(request);
  Future<Either<ErrorException, BlogResponseModel?>> getBlogs(id);
  Future<Either<ErrorException, CartDeleteResponseModel?>> addWishList(request);
  Future<Either<ErrorException, CartDeleteResponseModel?>> removeWishList(request);
}