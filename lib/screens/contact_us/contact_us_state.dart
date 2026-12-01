part of 'contact_us_cubit.dart';

sealed class ContactUsState {}

final class ContactUsInitial extends ContactUsState {}
final class ContactUsLoading extends ContactUsState {}
final class ContactUsSuccess extends ContactUsState {}
final class ContactUsError extends ContactUsState {
  final String? message;
  ContactUsError({this.message});
}
final class ContactUsLoaded extends ContactUsState {}
final class ContactUsCodeLoaded extends ContactUsState {}
final class ContactValidation extends ContactUsState {}
