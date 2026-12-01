part of 'donate_amount_cubit.dart';

sealed class DonateAmountState {}

final class DonateAmountInitial extends DonateAmountState {}
final class DonateAmountLoading extends DonateAmountState {}
final class DonateAmountLoaded extends DonateAmountState {}
final class DonateAmountRefresh extends DonateAmountState {}
final class CurrencyRefresh extends DonateAmountState {}
final class DonationSuccess extends DonateAmountState {
  final String? message;
  DonationSuccess({this.message});
}
final class DonationError extends DonateAmountState {
  final String? message;
  DonationError({this.message});
}

final class DonationValidation extends DonateAmountState {
  final String? message;
  DonationValidation({this.message});
}
final class TermsAndConditionVali extends DonateAmountState {}
final class DonateAmountCodeLoad extends DonateAmountState {}
final class DonateAmountCodeSuccess extends DonateAmountState {}

final class GetCurrencyLoading extends DonateAmountState {}
final class GetCurrencySuccess extends DonateAmountState {}
final class GetCurrencyError extends DonateAmountState {
  final String? message;
  GetCurrencyError({this.message});
}

final class GetAmountLoading extends DonateAmountState {}
final class GetAmountSuccess extends DonateAmountState {}
final class GetAmountError extends DonateAmountState {
  final String? message;
  GetAmountError({this.message});
}
