import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/product_response_model.dart';
import '../../models/response/search_product_response_model.dart';
import '../../network/api_enum.dart';
import 'domain/search_product_repository.dart';

part 'search_product_state.dart';

@Injectable()
class SearchProductCubit extends Cubit<SearchProductState> {
  final SearchProductRepository searchProductRepository;

  SearchProductCubit(this.searchProductRepository) : super(SearchProductInitial());

  List<ProductList>? productList;
  List<ProductList>? filteredProductList;

  Future<void> searchList(String searchText) async {
    emit(SearchProductLoading());
    final Either<ErrorException, SearchProductResponseModel?> result =
    await searchProductRepository.getSearchList(searchText);
    result.fold(
          (failure) => emit(SearchProductError(message: failure.message)),
          (response) => _handleResponse(response!),
    );
  }

  void _handleResponse(SearchProductResponseModel response) {
    if (response.result != null && response.productListModel?.productList != null) {
      productList = response.productListModel!.productList;
      filteredProductList = List.from(productList!);
      emit(SearchProductSuccess());
    } else {
      emit(SearchProductEmpty());
    }
  }

  void filterProducts(String query) {
    filteredProductList = query.isEmpty
        ? List.from(productList!)
        : productList!
        .where((product) =>
        product.productName!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    emit(filteredProductList!.isEmpty ? SearchProductEmpty() : SearchProductSuccess());
  }
}
