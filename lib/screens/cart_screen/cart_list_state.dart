part of 'cart_list_cubit.dart';

sealed class CartListState {}

final class CartListInitial extends CartListState {}
final class CartListLoading extends CartListState {}
final class CartListLoaded extends CartListState {}
final class CartListSuccess extends CartListState {
  final String? message;
  CartListSuccess({this.message});
}
final class CartListFailure extends CartListState {
  final String? message;
  CartListFailure({this.message});
}

final class CartUpdated extends CartListState {
  List<CartProductList>? cartProductList;
  CartUpdated(this.cartProductList);
}
