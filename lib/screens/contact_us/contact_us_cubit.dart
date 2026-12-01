import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../constants/constant_files.dart';
import '../../constants/constant_text.dart';
import '../../models/request/contact_us_request_model.dart';
import '../../models/response/common_response_model.dart';
import '../../models/response/phone_code_list.dart';
import '../../network/api_enum.dart';
import 'domain/contact_us_repository.dart';

part 'contact_us_state.dart';

@Injectable()
class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit(this.contactUsRepository) : super(ContactUsInitial());
  final ContactUsRepository contactUsRepository;
  List<PhoneCodeList>? phoneCodeList;

  String selectedCountryCode = '+54';

  String? firstNameValidation;
  String? lastNameValidation;
  String? emailValidation;
  String? phoneValidation;
  String? messageValid;

  bool _isValid() {
    return [
      firstNameValidation,
      lastNameValidation,
      emailValidation,
      phoneValidation,
      messageValid
    ].every((validation) => validation == null);
  }
  Future<bool> contactValidations(BuildContext context,
      String fName, String lName, String email, String contact, String message) async {
    firstNameValidation = fName.isEmpty ? LangStrings.namePlHolder(context) : null;
    lastNameValidation = lName.isEmpty ? LangStrings.namePlHolder(context) : null;
    emailValidation = _validateEmail(email, context);
    phoneValidation = contact.isEmpty ? LangStrings.contactEmptyVali(context) : null;
    messageValid = message.isEmpty ? LangStrings.donorAddressEmptyVali(context) : null;

    emit(ContactValidation());
    return _isValid();
  }
  String? _validateEmail(String email, BuildContext context) {
    if (email.isEmpty) return LangStrings.emailEmptyVali(context);
    if (!emailRegex.hasMatch(email)) {
      return LangStrings.emailPatternVali(context);
    }
    return null;
  }
  Future<void> saveContact({
    required String firstName,
    required String lastName,
    required String email,
    required String countryPhoneCode,
    required String number,
    required String message,
  }) async {
    emit(ContactUsLoading());

    final contRequest = ContactUsRequestModel(
        enquiryId: 0,
        firstName: firstName,
        lastName: lastName,
        email: email,
        countryPhoneCode: countryPhoneCode,
        contactNumber: number,
        message: message,
        enquiryStatusId: 1);

    final json = jsonEncode(contRequest);
    final Either<ErrorException, CommonResponseModel?> contResult =
        await contactUsRepository.saveContact(json);

    contResult.fold(
      (failure) => emit(ContactUsError(message: failure.message)),
      (response) => _handleContResponse(response!),
    );
  }

  void _handleContResponse(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(ContactUsSuccess());
    } else {
      emit(ContactUsError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<void> getPhoneCode() async {
    emit(ContactUsLoaded());

    final Either<ErrorException, PhoneCodeResponseModel?> result =
    await contactUsRepository.getCode();
    result.fold(
          (failure) => emit(ContactUsError(message: failure.message)),
          (response) => _phoneCodeRes(response!),
    );
  }

  void _phoneCodeRes(PhoneCodeResponseModel response) {
    phoneCodeList = response.phoneCodeList;
    emit(ContactUsCodeLoaded());
  }
}
