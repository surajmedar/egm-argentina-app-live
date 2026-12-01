import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:egmfoundation/models/request/profile_request_model.dart';
import 'package:egmfoundation/models/response/cart_delete_response_model.dart';
import 'package:egmfoundation/models/response/common_response_model.dart';
import 'package:egmfoundation/models/response/phone_code_list.dart';
import 'package:egmfoundation/models/response/profile_response_model.dart';
import 'package:egmfoundation/screens/edit_profile_screen/domain/edit_profile_repository.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:notification_center/notification_center.dart';
import '../../constants/constant_files.dart';
import '../../constants/constant_text.dart';
import '../../models/response/user_detail_response_model.dart';
import '../../network/api_enum.dart';
import '../../network/constants.dart';
import '../login_screen/domain/login_repository.dart';

part 'edit_profile_state.dart';

@Injectable()
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(this.editProfileRepository, this.repository)
      : super(EditProfileInitial());
  final EditProfileRepository editProfileRepository;
  final LoginRepository repository;

  ProfileResponseModel savedRes = ProfileResponseModel();
  TextEditingController emailController = TextEditingController();
  TextEditingController fNameController = TextEditingController();
  TextEditingController lNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  String selectedCountryCode = "+54";
  int? mediaId;
  List<PhoneCodeList>? phoneCodeList;
  String? fNameValidation = "";
  String? lNameValidation = "";
  String? emailNameValidation = "";
  String? contactValidation = "";
  File? image;

  Future<void> getProfileDetail() async {
    emit(EditProfileLoading());
    final Either<ErrorException, ProfileResponseModel?> profileResult =
        await editProfileRepository.getProfile(UserSessionManager.getUserId());
    profileResult.fold(
      (failure) => emit(EditProfileError(message: failure.message)),
      (response) => handleRes(response!),
    );
  }

  handleRes(ProfileResponseModel savedRes) async {
    emailController.text = savedRes.userModel?.email ?? "";
    fNameController.text = savedRes.userModel?.fName ?? "";
    lNameController.text = savedRes.userModel?.lName ?? "";
    phoneController.text = savedRes.userModel?.contactNumber ?? "";
    selectedCountryCode = savedRes.userModel?.countryPhoneCode == ""
        ? "+54"
        : savedRes.userModel?.countryPhoneCode ?? "";
    mediaId = savedRes.userModel?.mediaId ?? 0;
    emit(EditProfileRefresh());
  }

  Future<bool> profileValidations(BuildContext context, String fName,
      String lName, String email, String contact) async {
    fNameValidation = fName == "" ? LangStrings.namePlHolder(context) : "";
    lNameValidation = lName == "" ? LangStrings.namePlHolder(context) : "";
    emailNameValidation = (email != "" && !emailRegex.hasMatch(email))
        ? LangStrings.emailPatternVali(context)
        : "";
    contactValidation = (contact != "" && contact.length < 10)
        ? LangStrings.contactValidVali(context)
        : "";

    bool isValid = (emailNameValidation == "" &&
            contactValidation == "" &&
            fNameValidation == "" &&
            lNameValidation == "")
        ? true
        : false;

    emit(EditProfileLoaded());
    return isValid;
  }

  Future<void> updateProfile(
      {String? fName,
      String? lName,
      String? email,
      String? countryCode,
      String? phoneNumber,
      int? mediaId}) async {
    emit(EditProfileButtonLoad());
    final profileRequest = ProfileRequestModel(
        userId: int.tryParse(UserSessionManager.getUserId()),
        fName: fName,
        lName: lName,
        email: email,
        countryPhoneCode: countryCode,
        contactNumber: phoneNumber,
        defaultLocaleId: 0,
        mediaId: mediaId);
    final json = jsonEncode(profileRequest);
    final Either<ErrorException, CartDeleteResponseModel?> loginResult =
        await editProfileRepository.updateProfile(json);

    loginResult.fold(
      (failure) => emit(EditProfileError(message: failure.message)),
      (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(CartDeleteResponseModel response) async {
    if (response.booleanModel != null) {
      await getUserDetail();
      emit(EditProfileSuccess(message: response.message));
    } else {
      emit(EditProfileError(message: response.message));
    }
  }

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (pickedFile != null) {
      image = File(pickedFile.path);
      saveProfilePhoto(pickedFile.path);
    }
  }

  saveProfilePhoto(String? path) async {
    final dio = Dio();
    final headers = {
      'Client-RegisterOrgId': '1',
      'Client-AcademicYearId': '1',
      'Client-LocaleId': '1',
      'Client-DataProcess': '2'
    };

    final formData = FormData.fromMap({
      'ReferenceId': UserSessionManager.getUserId(),
      'ReferenceTypeId': '7',
      'MediaTypeId': '1',
      'uploadedFiles': await MultipartFile.fromFile(path ?? "")
    });

    try {
      final response = await dio.post(
        '${Constants.baseUrl2}UploadFiles',
        data: formData,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        var jsonResponse = response.data;
        mediaId = jsonResponse['booleanModel']['id'];
        emit(EditProfilePhoto());
      } else {
        emit(EditProfileError());
      }
    } catch (e) {
      emit(EditProfileError());
    }
  }

  Future<void> getPhoneCode() async {
    emit(EditProfileLoad());
    final Either<ErrorException, PhoneCodeResponseModel?> result =
        await editProfileRepository.getCode();
    result.fold(
      (failure) => emit(EditProfileError(message: failure.message)),
      (response) => phoneCodeRes(response!),
    );
  }

  phoneCodeRes(PhoneCodeResponseModel savRes) {
    phoneCodeList = savRes.phoneCodeList;
    emit(EditProfileCodeSuccess());
  }

  Future<void> getUserDetail() async {
    final Either<ErrorException, UserDetailResponseModel?> userDetailResult =
        await repository.getUserDetailLogin(UserSessionManager.getUserId());
    userDetailResult.fold(
      (failure) => emit(EditProfileError(message: failure.message)),
      (response) => _handleUserDetailResponse(response!),
    );
  }

  void _handleUserDetailResponse(UserDetailResponseModel response) {
    if (response.result == false) {
      UserSessionManager.saveEmail(response.userModel?.email ?? "");
      UserSessionManager.saveUserName(response.userModel?.userName ?? "");
      UserSessionManager.saveUserImg(
          response.userModel?.profileImageName ?? "");
      UserSessionManager.saveMediaPathUrl(response.userModel?.mediaPath ?? "");
      UserSessionManager.saveMediaUniquePathUrl(
          response.userModel?.mediaUniqueName ?? "");
      NotificationCenter().notify("updateProfile");
    } else {
      emit(EditProfileError(message: response.message));
    }
  }

  Future<void> getUserDelete() async {
    emit(EditProfileLoading());
    final Either<ErrorException, CommonResponseModel?> userDetailResult =
    await repository.getAccountDelete(UserSessionManager.getUserId());
    userDetailResult.fold(
          (failure) => emit(EditProfileError(message: failure.message)),
          (response) => _handleUserDeleteResponse(response!),
    );
  }

  void _handleUserDeleteResponse(CommonResponseModel response) {
    if (response.booleanModel?.result ?? false) {
      emit(DeleteAccountState());
    } else {
      emit(EditProfileError(message: response.message));
    }
  }
}
