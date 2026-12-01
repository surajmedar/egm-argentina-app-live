part of 'address_detail_cubit.dart';

sealed class AddressDetailState {}

final class AddressDetailInitial extends AddressDetailState {}
final class AddressDetailLoading extends AddressDetailState {}
final class AddressDetailSuccess extends AddressDetailState {}
final class AddressDetailError extends AddressDetailState {
  final String? message;
  AddressDetailError({this.message});
}
