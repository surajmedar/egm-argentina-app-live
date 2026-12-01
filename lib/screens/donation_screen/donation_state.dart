part of 'donation_cubit.dart';

sealed class DonationState {}

final class DonationInitial extends DonationState {}
final class DonationLoading extends DonationState {}
final class DonationSuccess extends DonationState {
  final String? message;
  DonationSuccess({this.message});
}
final class DonationEmpty extends DonationState {}
final class DonationError extends DonationState {
  final String? message;
  DonationError({this.message});
}
