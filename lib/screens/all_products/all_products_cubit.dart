import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/product_request_model.dart';
import '../../models/request/wish_list_request_model.dart';
import '../../models/response/cart_delete_response_model.dart';
import '../../models/response/product_response_model.dart';
import '../../network/api_enum.dart';
import '../home_screen/domain/home_repository.dart';

part 'all_products_state.dart';

@Injectable()
class AllProductsCubit extends Cubit<AllProductsState> {
  AllProductsCubit(this.repository) : super(AllProductsInitial());
  HomeRepository repository;
  List<ProductList>? allProductList = [];

  Future<void> getProducts(String field, catId, bool isFav) async {
    isFav == true ? "":
    emit(AllProductsLoading());
    final loginRequest = ProductRequestModel(
        isSearch: "true",
        pageIndex: "0",
        pageSize: "0",
        sortColumn: "",
        sortOrder: "",
        where: Where(
            groupOp: "", rules: [Rules(field: field, op: "eq", data: catId)]));
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, ProductResponseModel?> storeResult =
        await repository.getProducts(json);
    storeResult.fold(
      (failure) => emit(AllProductsFailure(message: failure.message)),
      (response) => _handleProductsResponse(
        response!,
      ),
    );
  }

  void _handleProductsResponse(ProductResponseModel response) {
    if (response.result != null) {
      allProductList = response.productListModel?.productList
              ?.where((e) => e.isActive == false)
              .toList() ??
          [];
      emit(AllProductsSuccess());
    }
  }

  Future<void> addWishList({int? userId, int? productId, bool? isAddToFav}) async {
    final addWishListRequest = WishListRequestModel(
        userId: userId,
        productId: productId
    );
    final json = jsonEncode(addWishListRequest);
    final Either<ErrorException, CartDeleteResponseModel?> wishResult;

    if(isAddToFav == false){
      wishResult =  await repository.addWishList(json);
    }else{
      wishResult = await repository.removeWishList(json);
    }

    wishResult.fold(
          (failure) => emit(AllProductsFailure(message: failure.message)),
          (response) => _handleCartResponse(response!),
    );
  }

  void _handleCartResponse(CartDeleteResponseModel response) {
    if (response.booleanModel != null) {
      emit(AllProductsWishListLoaded());
    } else {
      emit(AllProductsFailure(message: response.message));
    }
  }
}
