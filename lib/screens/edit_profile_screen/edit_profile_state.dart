part of 'edit_profile_cubit.dart';

@immutable
sealed class EditProfileState {}

final class EditProfileInitial extends EditProfileState {}
final class EditProfileLoading extends EditProfileState {}
final class EditProfileSuccess extends EditProfileState {
  final String? message;
  EditProfileSuccess({this.message});
}
final class EditProfileError extends EditProfileState {
  final String? message;
  EditProfileError({this.message});
}
final class EditProfileRefresh extends EditProfileState {}
final class EditProfileButtonLoad extends EditProfileState {}
final class EditProfileLoaded extends EditProfileState {}
final class EditProfilePhoto extends EditProfileState {}
final class EditProfileLoad extends EditProfileState {}
final class EditProfileCodeSuccess extends EditProfileState {}
final class EditProfileSuccessPhoto extends EditProfileState {}
final class EditProfileIsPhoto extends EditProfileState {}
final class DeleteAccountState extends EditProfileState {
  final String? message;
  DeleteAccountState({this.message});
}
