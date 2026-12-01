part of 'order_detail_list_cubit.dart';

sealed class OrderDetailListState {}

final class OrderDetailListInitial extends OrderDetailListState {}
final class OrderDetailListLoading extends OrderDetailListState {}
final class OrderDetailListSuccess extends OrderDetailListState {}
final class OrderDetailListError extends OrderDetailListState {
  final String? message;
  OrderDetailListError({this.message});
}