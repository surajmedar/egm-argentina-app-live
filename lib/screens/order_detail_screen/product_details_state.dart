part of 'product_details_cubit.dart';

sealed class ProductDetailsState {}

final class ProductDetailsInitial extends ProductDetailsState {}
final class ProductDetailsLoading extends ProductDetailsState {}
final class ProductAddToCartLoading extends ProductDetailsState {}
final class ProductDetailsLoaded extends ProductDetailsState {}
final class ProductDetailsSuccess extends ProductDetailsState {
  final String? message;
  ProductDetailsSuccess({this.message});
}
final class ProductDetailsFailure extends ProductDetailsState {
  final String? message;
  ProductDetailsFailure({this.message});
}

final class ProductDetailsRefresh extends ProductDetailsState {}

final class WishListAdd extends ProductDetailsState {
  final String? message;
  WishListAdd({this.message});
}

final class WishListRemove extends ProductDetailsState {
  final String? message;
  WishListRemove({this.message});
}
final class ProductDetailsOrderLoading extends ProductDetailsState {}
final class ProductDetailsOrderSuccess extends ProductDetailsState {}