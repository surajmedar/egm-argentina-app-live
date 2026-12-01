part of 'order_list_cubit.dart';

sealed class OrderListState {}

final class OrderListInitial extends OrderListState {}
class OrderListLoading extends OrderListState {}
class OrderListEmpty extends OrderListState {}
class OrderListSuccess extends OrderListState {
  final String? message;
  OrderListSuccess({this.message});
}
class OrderListProduct extends OrderListState {
  final String? message;
  OrderListProduct({this.message});
}
class OrderListFailure extends OrderListState {
  final String? message;
  OrderListFailure({this.message});
}