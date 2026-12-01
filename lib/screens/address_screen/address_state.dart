part of 'address_cubit.dart';

sealed class AddressState {}

final class AddressInitial extends AddressState {}
final class AddressLoading extends AddressState {}
final class AddressLoaded extends AddressState {}
final class AddressSuccess extends AddressState {
  final String? message;
  AddressSuccess({this.message});
}
final class AddressError extends AddressState {
  final String? message;
  AddressError({this.message});
}
