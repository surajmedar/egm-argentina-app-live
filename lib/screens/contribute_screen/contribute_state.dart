part of 'contribute_cubit.dart';

sealed class ContributeState {}

final class ContributeInitial extends ContributeState {}
final class ContributeLoading extends ContributeState {}
final class ContributeSuccess extends ContributeState {}
final class ContributeError extends ContributeState {
  final String? message;
  ContributeError({this.message});
}
