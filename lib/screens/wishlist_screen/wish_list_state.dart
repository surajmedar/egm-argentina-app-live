part of 'wish_list_cubit.dart';


sealed class WishListState {}

final class WishListInitial extends WishListState {}
final class WishListLoading extends WishListState {}
final class WishListSuccess extends WishListState {}
final class WishListError extends WishListState {
  final String? message;
  WishListError({this.message});
}

final class WishListRemoved extends WishListState {}