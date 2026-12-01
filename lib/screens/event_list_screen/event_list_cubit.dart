import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/constant_text.dart';
import 'package:egmfoundation/models/request/save_event_data_request_model.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/models/response/phone_code_list.dart';
import 'package:egmfoundation/models/response/registered_event_list_response_model.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/screens/event_list_screen/domain/event_list_repository.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'event_list_state.dart';

@Injectable()
class EventListCubit extends Cubit<EventListState> {
  EventListCubit(this.eventListRepository) : super(EventListInitial());

  final EventListRepository eventListRepository;
  List<EventsList>? eventList = [];
  List<RegisteredEventsList>? registeredEventsList = [];
  List<PhoneCodeList>? phoneCodeList;
  String phoneNumberCode = '+54';
  String pasterPhoneNumberCode = '+54';
  String totalPrice = '0';
  int participantCount = 0;

  String? nameValidation = "";
  String? emailValidation = "";
  String? phoneValidation = "";
  String? addressValidation = "";
  String? numberOfChildrenValidation = "";
  String? pasterNameValidation = "";
  String? pasterEmailValidation = "";
  String? pasterPhoneValidation = "";
  String? pasterAddressValidation = "";
  String? numberOfParticipantValidation = "";

  List<String?> participantNameValidationList = [];
  List<String?> participantEmailValidationList = [];
  List<String?> participantPhoneValidationList = [];
  List<String?> participantAddressValidationList = [];

  Future<void> getEventsList() async {
    emit(EventListLoading());
    final Either<ErrorException, EventsListResponseModel?> donationResult =
    await eventListRepository.getEventList();
    donationResult.fold(
          (failure) => emit(EventListError(message: failure.message)),
          (response) => _handleResponse(response!),
    );
  }

  void _handleResponse(EventsListResponseModel response) {
    if (response.eventList != null) {
      eventList = response.eventList?.eventList ?? [];
      emit(EventListSuccess());
    } else {
      eventList = [];
      emit(EventListEmpty());
    }
  }

  Future<void> getPhoneCode() async {
    emit(EventListLoading());

    final Either<ErrorException, PhoneCodeResponseModel?> result =
    await eventListRepository.getCode();
    result.fold(
          (failure) => emit(EventListError(message: failure.message)),
          (response) => _phoneCodeRes(response!),
    );
  }

  void _phoneCodeRes(PhoneCodeResponseModel response) {
    phoneCodeList = response.phoneCodeList;
    emit(EventListRefresh());
  }

  void selectedPhoneNumberCode(String selectedValue) {
    phoneNumberCode = selectedValue;
    emit(EventListRefresh());
  }

  void selectedPasterPhoneNumberCode(String selectedValue) {
    pasterPhoneNumberCode = selectedValue;
    emit(EventListRefresh());
  }

  getTotalPrice(String price, String participant) {
    if (participant.isEmpty) {
      totalPrice = (double.parse(price) * 0).toString();
      participantCount = 0;
    } else {
      totalPrice = (double.parse(price) * double.parse(participant)).toString();
      participantCount = int.parse(participant);
    }
    emit(EventListParticipantCount());
  }

  TextEditingController textTotalPrice(TextEditingController controller) {
    controller.text = totalPrice;
    return controller;
  }

  void initializeParticipantValidationLists(int count) {
    participantNameValidationList = List.filled(count, '');
    participantEmailValidationList = List.filled(count, '');
    participantPhoneValidationList = List.filled(count, '');
    participantAddressValidationList = List.filled(count, '');
    emit(EventListInitial());
  }

  bool _isEmpty(String value) => value.trim().isEmpty;

  String _validateEmail(String email, BuildContext context) {
    if (_isEmpty(email)) return LangStrings.emailEmptyVali(context);
    if (!emailRegex.hasMatch(email)) return LangStrings.emailPatternVali(context);
    return "";
  }

  Future<bool> validateParticipant(
      BuildContext context,
      int index, {
        required String name,
        required String email,
        required String phone,
        required String address,
      }) async {
    participantNameValidationList[index] =
    _isEmpty(name) ? LangStrings.participantNameVali(context) : null;

    participantEmailValidationList[index] = _isEmpty(email)
        ? LangStrings.participantEmailVali(context)
        : (!emailRegex.hasMatch(email)
        ? LangStrings.emailPatternVali(context)
        : null);

    participantPhoneValidationList[index] = _isEmpty(phone) || phone.length < 10
        ? LangStrings.participantPhoneVali(context)
        : null;

    participantAddressValidationList[index] =
    _isEmpty(address) ? LangStrings.participantAddressVali(context) : null;

    final isValid = [
      participantNameValidationList[index],
      participantEmailValidationList[index],
      participantPhoneValidationList[index],
      participantAddressValidationList[index],
    ].every((e) => e == null);

    emit(EventListValidation());
    return isValid;
  }

// Validates the entire event registration form including participant fields
  Future<bool> eventValidations(
      BuildContext context, {
        required String name,
        required String email,
        required String phone,
        required String address,
        required String numberOfChildren,
        required String pasterName,
        required String pasterEmail,
        required String pasterPhone,
        required String pasterAddress,
        required String numberOfParticipant,
        required List<TextEditingController> participantName,
        required List<TextEditingController> participantEmail,
        required List<TextEditingController> participantPhone,
        required List<TextEditingController> participantAddress,
      }) async {
    nameValidation = _isEmpty(name) ? LangStrings.enterTheNameLbl(context) : "";
    emailValidation = _validateEmail(email, context);
    phoneValidation = _isEmpty(phone) ? LangStrings.contactEmptyVali(context) : "";
    addressValidation = _isEmpty(address) ? LangStrings.addAddressLbl(context) : "";
    numberOfChildrenValidation = _isEmpty(numberOfChildren) ? LangStrings.numberOfChildrenVali(context) : "";

    pasterNameValidation = _isEmpty(pasterName) ? LangStrings.pasterNameVali(context) : "";
    pasterEmailValidation = _validateEmail(pasterEmail, context);
    pasterPhoneValidation = _isEmpty(pasterPhone) ? LangStrings.pasterPhoneVali(context) : "";
    pasterAddressValidation = _isEmpty(pasterAddress) ? LangStrings.pasterAddressVali(context) : "";
    numberOfParticipantValidation = _isEmpty(numberOfParticipant) ? LangStrings.numberOfParticipantVali(context) : "";

    bool isValid = [
      nameValidation,
      emailValidation,
      phoneValidation,
      addressValidation,
      numberOfChildrenValidation,
      pasterNameValidation,
      pasterEmailValidation,
      pasterPhoneValidation,
      pasterAddressValidation,
      numberOfParticipantValidation,
    ].every((e) => e?.isEmpty ?? false);

    if (isValid) {
      final count = participantName.length;
      participantNameValidationList = List.filled(count, null);
      participantEmailValidationList = List.filled(count, null);
      participantPhoneValidationList = List.filled(count, null);
      participantAddressValidationList = List.filled(count, null);

      for (int i = 0; i < count; i++) {
        final valid = await validateParticipant(
          context,
          i,
          name: participantName[i].text,
          email: participantEmail[i].text,
          phone: participantPhone[i].text,
          address: participantAddress[i].text,
        );
        if (!valid) {
          isValid = false;
          break;
        }
      }
    }

    emit(EventListValidation());
    return isValid;
  }


  Future saveEvent(BuildContext context, {
    required int eventId,
    required String name,
    required String email,
    required String phone,
    required String address,
    required String numberOfChildren,
    required String pasterName,
    required String pasterEmail,
    required String pasterPhone,
    required String pasterAddress,
    required String numberOfParticipant,
    required String price,
    required String totalPrice,
    required List<ParticipantJsonListModel> participantJsonList,
  }) async {
    final userId = int.tryParse(UserSessionManager.getUserId());
    final eventRequest = SaveEventDataRequestModel(
      id: 0,
      eventId: eventId,
      userId: userId ?? 0,
      fullName: name,
      email: email,
      address: address,
      countryPhoneCode: phoneNumberCode,
      contactNumber: phone,
      numberOfChilderCare: int.parse(numberOfChildren),
      pastorFullName: pasterName,
      pastorEmail: pasterEmail,
      pastorCountryPhoneCode: pasterPhoneNumberCode,
      pastorContactNumber: pasterPhone,
      pastorAddress: pasterAddress,
      registrationQuantity: int.parse(numberOfParticipant),
      eventPrice: double.parse(price),
      totalPrice: double.parse(totalPrice),
      paymentStatusId: 2,
      registrationStatusId: 2,
      receiptNumber: generateCustomId(),
      participantJsonList: jsonEncode(participantJsonList),
    );
    final json = jsonEncode(eventRequest);
    emit(EventListLoading());
    final Either<ErrorException, CommonResponseModel?> result =
    await eventListRepository.saveEventRegistration(json);
    result.fold(
          (failure) => emit(EventListError(message: failure.message)),
          (response) => _saveEventRes(response!),
    );
  }

  void _saveEventRes(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(EventAddedSuccess());
    } else {
      emit(EventListError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<void> getRegisteredEventsList() async {
    final userId = int.tryParse(UserSessionManager.getUserId());
    emit(EventListLoading());
    final Either<ErrorException, RegisteredEventListResponseModel?> donationResult =
    await eventListRepository.getRegisteredEventList(userId);
    donationResult.fold(
          (failure) => emit(EventListError(message: failure.message)),
          (response) => _handleRegisteredEventResponse(response!),
    );
  }

  void _handleRegisteredEventResponse(RegisteredEventListResponseModel response) {
    if (response.registeredEventsListModel != null) {
      registeredEventsList = response.registeredEventsListModel?.registeredEventsList ?? [];
      emit(EventListSuccess());
    } else {
      registeredEventsList = [];
      emit(EventListEmpty());
    }
  }
}
