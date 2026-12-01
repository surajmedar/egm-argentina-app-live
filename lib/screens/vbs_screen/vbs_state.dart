part of 'vbs_cubit.dart';

sealed class VbsState {}

final class VbsInitial extends VbsState {}
final class VbsLoading extends VbsState {}
final class VbsSuccess extends VbsState {}
final class VbsError extends VbsState {
  final String? message;
  VbsError({this.message});
}
