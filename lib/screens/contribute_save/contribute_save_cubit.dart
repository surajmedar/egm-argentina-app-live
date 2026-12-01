import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/request/save_contribute_request_model.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/common_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/common_extension.dart';
import '../../utils/user_session_manager.dart';
import 'domain/contribute_save_repository.dart';

part 'contribute_save_state.dart';

@Injectable()
class ContributeSaveCubit extends Cubit<ContributeSaveState> {
  ContributeSaveCubit(this.repository) : super(ContributeSaveInitial());

  final ContributeSaveRepository repository;

  // Controllers
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final numberController = TextEditingController();
  final volunteerDescriptionController = TextEditingController();
  final publisherDescriptionController = TextEditingController();
  final churchController = TextEditingController();
  final addressController = TextEditingController();

  // Validation Flags
  bool volunteerDescriptionValidation = false;
  bool publisherDescriptionValidation = false;
  bool nameValidation = false;
  bool emailValidation = false;
  bool addressValidation = false;
  bool phoneValidation = false;
  bool churchValid = false;

  // Constants
  final String contributeRandom = "CON-${generateRandomString(10)}";
  final FlCountryCodePicker countryPicker = const FlCountryCodePicker();
  String selectedCountryCode = '+54';
  final RegExp emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

  Future<bool> validateContributions({
    required String name,
    required String email,
    required String number,
    required String address,
    required String churchName,
    required String volunteerDescription,
    required String publisherDescription,
  }) async {

    nameValidation = name.isEmpty;
    emailValidation = email.isEmpty || !emailRegex.hasMatch(email);
    phoneValidation = number.isEmpty;
    churchValid = churchName.isEmpty;
    addressValidation = churchName.isEmpty;
    // volunteerDescriptionValidation = volunteerDescription.isEmpty;
    // publisherDescriptionValidation = publisherDescription.isEmpty;

    bool isValid = !(nameValidation ||
        emailValidation ||
        phoneValidation ||
        churchValid ||
        addressValidation
        // volunteerDescriptionValidation ||
        // publisherDescriptionValidation
    );

    emit(ContributeLoaded());
    return isValid;

  }

  Future<void> saveContribution({
    required String name,
    required String email,
    required String countryCode,
    required String phone,
    required String address,
    required String churchName,
    required bool asPublishedAuthor,
    required bool asVolunteer,
    required String volunteerDescription,
    required String publisherDescription,
  }) async {
    emit(ContributeLoading());

    final contRequest = SaveContributeRequestModel(
      contributeId: 0,
      customerId: int.tryParse(UserSessionManager.getUserId()),
      contributeRequestNumber: contributeRandom,
      name: name,
      email: email,
      countryPhoneCode: countryCode,
      contactNumber: phone,
      address: address,
      churchName: churchName,
      asPublishedAuthor: true,
      asVolunteer: true,
      volunteerDescription: volunteerDescription,
      publisherDescription: publisherDescription,
    );

    final json = jsonEncode(contRequest);
    final Either<ErrorException, CommonResponseModel?> contResult = await repository.saveContributeData(json);

    contResult.fold(
          (failure) => emit(ContributeError(message: failure.message)),
          (response) => _handleContResponse(response!),
    );
  }

  void _handleContResponse(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(ContributeSaves());
    } else {
      emit(ContributeError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }
}
