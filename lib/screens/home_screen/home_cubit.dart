import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/request/wish_list_request_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/product_request_model.dart';
import '../../models/response/banner_response_model.dart';
import '../../models/response/blog_response_model.dart';
import '../../models/response/cart_delete_response_model.dart';
import '../../models/response/category_response_model.dart';
import '../../models/response/product_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/home_repository.dart';

part 'home_state.dart';

@Injectable()
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.repository) : super(HomeInitial());
  HomeRepository repository;
  List<SliderBanners>? sliderBanners = [];
  List<CategoryList>? categoryList = [];
  List<ProductList>? productList = [];
  List<ProductList>? arrivalList = [];
  List<BlogList>? blogList = [];

  onChangeLanguage() {
    getBanners();
    getCategories();
    emit(HomeOnChangeLanguage());
  }

  Future<void> getBanners() async {
    final Either<ErrorException, BannerResponseModel?> storeResult =
        await repository.getBanners(UserSessionManager.getBannerId());
    storeResult.fold(
      (failure) => emit(HomeFailure(message: failure.message)),
      (response) => _handleBannersResponse(response!),
    );
  }

  void _handleBannersResponse(BannerResponseModel response) {
    if (response.result != null) {
      sliderBanners = response.bannerModel?.sliderBanners;
      emit(HomeSuccess());
    } else {
      emit(HomeFailure(message: response.message));
    }
  }

  Future<void> getCategories() async {
    emit(HomeLoading());
    final Either<ErrorException, CategoryResponseModel?> storeResult =
        await repository.getCategories(UserSessionManager.getCatalogId());
    storeResult.fold(
      (failure) => emit(HomeFailure(message: failure.message)),
      (response) => _handleCategoriesResponse(response!),
    );
  }

  void _handleCategoriesResponse(CategoryResponseModel response) {
    if (response.result != null) {
      categoryList = response.categoryListModel?.categoryList
              ?.where((e) => e.isActive == false)
              .toList() ??
          [];
      emit(HomeSuccess());
    }
  }

  Future<void> getProducts(String field, catId) async {
    final loginRequest = ProductRequestModel(
        isSearch: "true",
        pageIndex: "0",
        pageSize: "",
        sortColumn: "",
        sortOrder: "",
        where: Where(
            groupOp: "", rules: [Rules(field: field, op: "eq", data: catId)]));
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, ProductResponseModel?> storeResult =
        await repository.getProducts(json);
    storeResult.fold(
      (failure) => emit(HomeFailure(message: failure.message)),
      (response) => _handleProductsResponse(response!, field),
    );
  }

  void _handleProductsResponse(ProductResponseModel response, String field) {
    if (response.result != null) {
      if (field == "IsBestSeller") {
        final productData = response.productListModel?.productList
                ?.where((e) => e.isActive == false)
                .toList() ??
            [];
        productList = productData;
      } else if (field == "IsNewArrival") {
        final productData = response.productListModel?.productList
                ?.where((e) => e.isActive == false)
                .toList() ??
            [];
        arrivalList = productData;
      }
      emit(HomeProduct());
    }
  }

  Future<void> getBlogs(int? id) async {
    final Either<ErrorException, BlogResponseModel?> storeResult =
        await repository.getBlogs(id);
    storeResult.fold(
      (failure) => emit(HomeFailure(message: failure.message)),
      (response) => _handleBlogResponse(response!),
    );
  }

  void _handleBlogResponse(BlogResponseModel response) {
    if (response.result != null) {
      blogList = response.blogListModel?.blogList ?? [];
      emit(HomeSuccess());
    }
  }

  Future<void> addWishList(
      {int? userId,
      int? productId,
      bool? isAddToFav,
      int? index,
      String? isArrival}) async {
    final addWishListRequest =
        WishListRequestModel(userId: userId, productId: productId);
    final json = jsonEncode(addWishListRequest);
    final Either<ErrorException, CartDeleteResponseModel?> wishResult;

    if (isAddToFav == false) {
      wishResult = await repository.addWishList(json);
    } else {
      wishResult = await repository.removeWishList(json);
    }

    wishResult.fold(
      (failure) => emit(HomeFailure(message: failure.message)),
      (response) => _handleCartResponse(response!, index!, isArrival),
    );
  }

  void _handleCartResponse(
      CartDeleteResponseModel response, int index, String? isArrival) {
    if (response.booleanModel != null) {
      isArrival == "isArrival"
          ? arrivalList![index].isAddedInWishList =
              !arrivalList![index].isAddedInWishList!
          : productList?[index].isAddedInWishList =
              !productList![index].isAddedInWishList!;
      emit(HomeSuccess());
    } else {
      emit(HomeFailure(message: response.message));
    }
  }
}
