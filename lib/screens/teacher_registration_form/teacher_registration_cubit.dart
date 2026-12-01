import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/models/response/children_list_response_model.dart';
import 'package:egmfoundation/models/response/school_list_response_model.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/save_event_request_model.dart';
import '../../models/request/teacher_registration_request_model.dart';
import '../../models/response/common_response_model.dart';
import '../../models/response/event_list_response_model.dart';
import '../../models/response/phone_code_list.dart';
import '../../network/api_enum.dart';
import '../../utils/common_extension.dart';
import '../../utils/user_session_manager.dart';
import 'domain/teacher_registration_repository.dart';

part 'teacher_registration_state.dart';

@Injectable()
class TeacherRegistrationCubit extends Cubit<TeacherRegistrationState> {
  TeacherRegistrationCubit(this.repository)
      : super(TeacherRegistrationInitial());
  final TeacherRegistrationRepository repository;
  List<EventList>? eventList;
  List<SchoolList>? schoolList;
  List<ChildrenList>? childrenList;
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController otherObsController = TextEditingController();
  TextEditingController churchController = TextEditingController();
  bool selDrop = false;
  bool selChildrenDrop = false;
  bool selSchoolDrop = false;
  bool otherObsValidation = false;
  bool nameValidation = false;
  bool emailValidation = false;
  bool phoneValidation = false;
  bool selectedEventValid = false;
  bool childrenValid = false;
  bool schoolValid = false;
  bool churchValid = false;
  final eventRandom = "EVNT-${generateRandomString(10)}";
  int selectEventId = 0;
  int selectChildrenId = 0;
  int selectSchoolId = 0;
  final countryPicker = const FlCountryCodePicker();
  String selectedCountryCode = '+54';
  List<PhoneCodeList>? phoneCodeList = [];
  final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

  Future<void> getEvent() async {
    emit(TeacherRegistrationLoading());
    final Either<ErrorException, EventListResponseModel?> eventListResult =
        await repository.getEventList();
    eventListResult.fold(
        (failure) => emit(TeacherRegistrationError(message: failure.message)),
        (response) => handleRes(response!));
  }

  handleRes(EventListResponseModel response) {
    eventList = response.eventList;
    emit(TeacherRegistrationSuccess());
  }

  selectEventListFun() {
    selDrop = !selDrop;
    emit(TeacherRegistrationRefresh());
  }

  selectChildrenListFun() {
    selChildrenDrop = !selChildrenDrop;
    emit(TeacherRegistrationRefresh());
  }

  selectSchoolListFun() {
    selSchoolDrop = !selSchoolDrop;
    emit(TeacherRegistrationRefresh());
  }

  Future<bool> teacherValidation(
    BuildContext context, {
    String? name,
    String? email,
    String? number,
    String? selectEvent,
    String? otherObs,
    String? churchName,
  }) async {
    nameValidation = name!.isEmpty;
    emailValidation = email!.isEmpty || !emailRegex.hasMatch(email);
    phoneValidation = number!.isEmpty;
    selectEvent == LangStrings.selectEventLbl(context)
        ? selectedEventValid = true
        : false;
    otherObsValidation = otherObs!.isEmpty;
    churchValid = churchName!.isEmpty;
    bool isValid = !(nameValidation ||
        emailValidation ||
        phoneValidation ||
        selectedEventValid ||
        otherObsValidation ||
        churchValid);

    emit(TeacherRegistrationRefresh());
    return isValid;
  }

  Future<void> saveTeacher(
      String? name,
      String email,
      String phone,
      String countryCode,
      int eventId,
      String othObs,
      String churchName,
      String randomEvent) async {
    emit(TeacherRegistrationTeacherRegLoad());
    final eventRequest = TeacherRegistrationRequestModel(
        eventRequestId: 0,
        userId: int.tryParse(UserSessionManager.getUserId()),
        name: name,
        email: email,
        countryPhoneCode: countryCode,
        contactNumber: phone,
        eventId: eventId,
        churchName: churchName,
        comments: othObs,
        eventRequestCode: randomEvent,
        eventRequestStatusId: 0);
    final json = jsonEncode(eventRequest);
    final Either<ErrorException, CommonResponseModel?> teacherResult =
        await repository.saveTeacher(json);

    teacherResult.fold(
      (failure) => emit(TeacherRegistrationError(message: failure.message)),
      (response) => _handleEveResponse(response!),
    );
  }

  void _handleEveResponse(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(TeacherRegistrationTeacherReg());
    } else {
      emit(TeacherRegistrationError(
          message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<void> getChildren() async {
    emit(TeacherRegistrationLoading());
    final Either<ErrorException, ChildrenListResponseModel?>
        childrenListResult = await repository.getChildrenList();
    childrenListResult.fold(
        (failure) => emit(TeacherRegistrationError(message: failure.message)),
        (response) => handleChildrenRes(response!));
  }

  handleChildrenRes(ChildrenListResponseModel response) {
    childrenList = response.childrenList;
    emit(TeacherRegistrationSuccess());
  }

  Future<void> getSchool() async {
    emit(TeacherRegistrationLoading());
    final Either<ErrorException, SchoolListResponseModel?> schoolListResult =
        await repository.getSchoolList();
    schoolListResult.fold(
        (failure) => emit(TeacherRegistrationError(message: failure.message)),
        (response) => handleSchoolRes(response!));
  }

  handleSchoolRes(SchoolListResponseModel response) {
    schoolList = response.schoolList;
    emit(TeacherRegistrationSuccess());
  }

  Future<void> saveEvent(
    String? name,
    String email,
    String phone,
    String countryCode,
    int eventId,
    String churchName,
    String randomEvent,
    int childrenId,
    int schoolId,
  ) async {
    emit(TeacherRegistrationEventLoad());
    final eventRequest = SaveEventRequestModel(
      eventRequestId: 0,
      userId: int.tryParse(UserSessionManager.getUserId()),
      name: name,
      email: email,
      countryPhoneCode: countryCode,
      contactNumber: phone,
      eventId: eventId,
      churchName: churchName,
      eventRequestCode: randomEvent,
      eventRequestStatusId: 1,
      workWithGroupOfChildrenId: childrenId,
      experienceId: schoolId,
    );
    final json = jsonEncode(eventRequest);
    final Either<ErrorException, CommonResponseModel?> eveResult =
        await repository.saveEvent(json);

    eveResult.fold(
      (failure) => emit(TeacherRegistrationError(message: failure.message)),
      (response) => _handleEventResponse(response!),
    );
  }

  void _handleEventResponse(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(TeacherRegistrationEventEnroll());
    } else {
      emit(TeacherRegistrationError(
          message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<bool> eventValidation(
    BuildContext context, {
    String? name,
    String? email,
    String? number,
    String? selectEvent,
    String? selectChildren,
    String? selectSchoolPar,
    String? churchName,
  }) async {
    nameValidation = name!.isEmpty;
    emailValidation = email!.isEmpty || !emailRegex.hasMatch(email);
    phoneValidation = number!.isEmpty;
    selectEvent == LangStrings.selectEventLbl(context)
        ? selectedEventValid = true
        : false;
    selectChildren == LangStrings.selectGroupChildLbl(context)
        ? childrenValid = true
        : false;
    selectSchoolPar == LangStrings.selectSchoolLbl(context)
        ? schoolValid = true
        : false;
    churchValid = churchName!.isEmpty;
    bool isValid = !(nameValidation ||
        emailValidation ||
        phoneValidation ||
        selectedEventValid ||
        churchValid);

    emit(TeacherRegistrationRefresh());
    return isValid;
  }

  Future<void> getPhoneCode() async {
    emit(TeacherRegistrationEventCodeLoad());
    final Either<ErrorException, PhoneCodeResponseModel?> result =
        await repository.getCode();
    result.fold(
      (failure) => emit(TeacherRegistrationError(message: failure.message)),
      (response) => phoneCodeRes(response!),
    );
  }

  phoneCodeRes(PhoneCodeResponseModel savRes) {
    phoneCodeList = savRes.phoneCodeList;
    emit(TeacherRegistrationEventCodeSuccess());
  }
}
