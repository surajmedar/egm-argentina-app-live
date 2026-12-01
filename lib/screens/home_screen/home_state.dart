part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}
class HomeSuccess extends HomeState {
  final String? message;
  HomeSuccess({this.message});
}
class HomeProduct extends HomeState {
  final String? message;
  HomeProduct({this.message});
}
class HomeFailure extends HomeState {
  final String? message;
  HomeFailure({this.message});
}

class HomeWishToggle extends HomeState {}
class HomeOnChangeLanguage extends HomeState {}