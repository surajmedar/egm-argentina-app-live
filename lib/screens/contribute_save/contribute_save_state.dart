part of 'contribute_save_cubit.dart';

@immutable
sealed class ContributeSaveState {}

final class ContributeSaveInitial extends ContributeSaveState {}
final class ContributeLoading extends ContributeSaveState {}
final class ContributeSuccess extends ContributeSaveState {}
final class ContributeLoaded extends ContributeSaveState {}
final class ContributeSaves extends ContributeSaveState {}
final class ContributeError extends ContributeSaveState {
  final String? message;
  ContributeError({this.message});
}
