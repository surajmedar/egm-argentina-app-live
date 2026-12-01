part of 'country_cubit.dart';

@immutable
sealed class CountryState {}

final class CountryInitial extends CountryState {}
final class CountryLoading extends CountryState {}
final class CountrySuccess extends CountryState {
  final CountryResponseModel countryResponseModel;
  CountrySuccess(this.countryResponseModel);
}
final class CountryError extends CountryState {
  final String message;
  CountryError(this.message);
}

final class DropdownState extends CountryState {
  final bool isOpen;
  DropdownState({required this.isOpen});
}

final class CountrySelected extends CountryState {
  final String selectedCountry;
  CountrySelected(this.selectedCountry);
}


final class StateOfCountryLoading extends CountryState {}
final class StateOfCountrySuccess extends CountryState {
  final CountryResponseModel countryResponseModel;
  StateOfCountrySuccess(this.countryResponseModel);
}
final class StateOfCountryError extends CountryState {
  final String message;
  StateOfCountryError(this.message);
}


final class CityLoading extends CountryState {}
final class CitySuccess extends CountryState {
  final CountryResponseModel countryResponseModel;
  CitySuccess(this.countryResponseModel);
}
final class CityError extends CountryState {
  final String message;
  CityError(this.message);
}

final class AddressValidation extends CountryState {}
final class CountryAddressErr extends CountryState {
  final String? message;
  CountryAddressErr({this.message});
}
final class AddressSuccess extends CountryState {
  final String? message;
  AddressSuccess({this.message});
}