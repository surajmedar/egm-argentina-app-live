import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:egmfoundation/language_provider/app_language.dart';
import 'package:egmfoundation/models/request/add_address_request_model.dart';
import 'package:egmfoundation/models/response/add_address_response_model.dart';
import 'package:egmfoundation/models/response/country_response_model.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../constants/constant_files.dart';
import '../../constants/constant_text.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/add_address_repository.dart';

part 'country_state.dart';

@Injectable()
class CountryCubit extends Cubit<CountryState> {
  CountryCubit(this.addAddressRepository) : super(CountryInitial());
  AddAddressRepository addAddressRepository;

  String? nameValidation = "";
  String? emailValidation = "";
  String? phoneController = "";
  String? landController = "";
  String? postCodeController = "";
  String? addressController = "";

  bool countryEmpty = false;
  bool stateEmpty = false;
  bool cityEmpty = false;

  getCountry() async {
    emit(CountryLoading());

    final headers = {
      'Client-RegisterOrgId': '1',
      'Client-AcademicYearId': '1',
      'Client-RoleId': '1',
      'Client-RoleTypeId': '1',
      'Client-LoginAsUserId': '1',
      'Client-DataProcess': '1',
      'Client-LocaleId': '1'
    };
    final dio = Dio();
    try {
      final response = await dio.request(
        '${Constants.baseUrl}Address/GetCountrySelectList/',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      if (response.statusCode == 200) {
        final countryListResponseModel = CountryResponseModel.fromJson(response.data);
        emit(CountrySuccess(countryListResponseModel));
      } else {
        emit(CountryError('Unexpected status code: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) {
        emit(CountryError(
            'Bad response: ${e.response?.statusCode} ${e.response?.statusMessage}'));
      } else if (e.type == DioExceptionType.connectionError) {
        emit(CountryError('Failed to lookup host: ${e.message}'));
      } else {
        emit(CountryError('Request failed: ${e.message}'));
      }
    } catch (e) {
      emit(CountryError('An unexpected error occurred: $e'));
    }
  }

  void toggleDropdown(bool isOpen) {
    emit(DropdownState(isOpen: isOpen));
  }

  void selectCountry(String country) {
    emit(CountrySelected(country));
  }

  getState(int? selectedCountryId) async {
    emit(StateOfCountryLoading());

    final headers = {
      'Client-RegisterOrgId': '1',
      'Client-AcademicYearId': '1',
      'Client-RoleId': '1',
      'Client-RoleTypeId': '1',
      'Client-LoginAsUserId': UserSessionManager.getUserId(),
      'Client-DataProcess': '1',
      'Client-LocaleId': etLanguageId()
    };
    final dio = Dio();
    try {
      var response = await dio.request(
        '${Constants.baseUrl}Address/GetStateSelectList/$selectedCountryId',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      if (response.statusCode == 200) {
        final stateListResponseModel = CountryResponseModel.fromJson(response.data);
        emit(StateOfCountrySuccess(stateListResponseModel));
      } else {
        emit(StateOfCountryError('Unexpected status code: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) {
        emit(StateOfCountryError(
            'Bad response: ${e.response?.statusCode} ${e.response?.statusMessage}'));
      } else if (e.type == DioExceptionType.connectionError) {
        emit(StateOfCountryError('Failed to lookup host: ${e.message}'));
      } else {
        emit(StateOfCountryError('Request failed: ${e.message}'));
      }
    } catch (e) {
      emit(StateOfCountryError('An unexpected error occurred: $e'));
    }
  }

  getCity(int? selectedStateId) async {
    emit(CityLoading());

    final headers = {
      'Client-RegisterOrgId': '1',
      'Client-AcademicYearId': '1',
      'Client-RoleId': '1',
      'Client-RoleTypeId': '1',
      'Client-LoginAsUserId': UserSessionManager.getUserId(),
      'Client-DataProcess': '1',
      'Client-LocaleId': etLanguageId()
    };
    final dio = Dio();
    try {
      final response = await dio.request(
        '${Constants.baseUrl}Address/GetCitySelectList/$selectedStateId',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      if (response.statusCode == 200) {
        final stateListResponseModel = CountryResponseModel.fromJson(response.data);
        emit(CitySuccess(stateListResponseModel));
      } else {
        emit(CityError('Unexpected status code: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) {
        emit(CityError(
            'Bad response: ${e.response?.statusCode} ${e.response?.statusMessage}'));
      } else if (e.type == DioExceptionType.connectionError) {
        emit(CityError('Failed to lookup host: ${e.message}'));
      } else {
        emit(CityError('Request failed: ${e.message}'));
      }
    } catch (e) {
      emit(CityError('An unexpected error occurred: $e'));
    }
  }

  Future<bool> addressValidations(
      BuildContext context,String name,
      String email, String phone,
      String landmark,
      String postCode,
      String address,
      String? selectedCountry,
      String? selectedState,
      String? selectedCity,
      ) async {
    nameValidation = name == "" ? LangStrings.enterTheNameLbl(context) : "";
    emailValidation = email == "" ? LangStrings.emailEmptyVali(context) : !emailRegex.hasMatch(email)
        ? LangStrings.emailPatternVali(context)
        : "";
    phoneController = phone == "" ? LangStrings.contactEmptyVali(context) : "";
    landController = landmark == "" ? LangStrings.enterLandMarkLbl(context) : "";
    postCodeController = postCode == "" ? LangStrings.postCodeLbl(context) : "";
    addressController = address == "" ? LangStrings.enterTheAddressLbl(context) : "";

    if(selectedCountry == null){
      countryEmpty = true;
    } else {
      countryEmpty = false;
    }

    if(selectedState == null){
      stateEmpty = true;
    } else {
      stateEmpty = false;
    }

    if(selectedCity == null){
      cityEmpty = true;
    } else {
      cityEmpty = false;
    }

    bool isValid = (nameValidation == "" &&
        emailValidation == "" &&
        phoneController == "" &&
        landController == "" &&
    postCodeController == "" &&
    addressController == "" &&
        countryEmpty == false &&
        stateEmpty == false &&
        cityEmpty == false) ? true : false;

    emit(AddressValidation());
    return isValid;
  }

  Future<void> addAddress(
      int? addressId,
      String? name,
      String? email,
      String phone,
      int country,
      int state,
      int city,
      String pinCode,
      String countryCode,
      String address,
      String landMark,
      ) async {
    emit(CountryLoading());
    final userId = int.tryParse(UserSessionManager.getUserId());
    final addressRequest = AddAddressRequestModel(
       addressId: addressId,
      userId: userId,
      displayName: name,
      emailId: email,
      contactNumber: phone,
      countryId: country,
      stateId: state,
      cityId: city,
      addressLine1: address,
      addressLine2: "",
      addressLine3: "",
      countryPhoneCode: countryCode,
      landmark: landMark,
      pinCode: pinCode
    );
    final json = jsonEncode(addressRequest);
    final Either<ErrorException, AddAddressResponseModel?> addressResult;

    if(addressId != 0){
      addressResult = await addAddressRepository.updateAddress(json);
    }else{
      addressResult = await addAddressRepository.addAddress(json);
    }

    addressResult.fold(
          (failure) => emit(CountryAddressErr(message: failure.message)),
          (response) => _handleLoginResponse(response!, addressId),
    );
  }
  void _handleLoginResponse(AddAddressResponseModel response, int? addressId) {
    if (response.result != null) {
      emit(AddressSuccess(message: addressId != 0 ? "Address updated successfully" : "Address added successfully"));
    } else {
      emit(CountryAddressErr(message: response.booleanModel?.message));
    }
  }
}
