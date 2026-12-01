part of 'my_learn_cubit.dart';

sealed class MyLearnState {}

final class MyLearnInitial extends MyLearnState {}
final class MyLearnLoading extends MyLearnState {}
final class MyLearnSuccess extends MyLearnState {}
final class MyLearnEmpty extends MyLearnState {}
final class MyLearnError extends MyLearnState {
  final String? message;
  MyLearnError({this.message});
}
final class MyLearnRefresh extends MyLearnState {}
