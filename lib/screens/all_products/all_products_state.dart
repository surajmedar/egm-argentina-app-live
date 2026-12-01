part of 'all_products_cubit.dart';

sealed class AllProductsState {}

final class AllProductsInitial extends AllProductsState {}
class AllProductsLoading extends AllProductsState {}
class AllProductsSuccess extends AllProductsState {
  final String? message;
  AllProductsSuccess({this.message});
}
class AllProductsProduct extends AllProductsState {
  final String? message;
  AllProductsProduct({this.message});
}
class AllProductsFailure extends AllProductsState {
  final String? message;
  AllProductsFailure({this.message});
}

class AllProductsWishListLoaded extends AllProductsState {}
