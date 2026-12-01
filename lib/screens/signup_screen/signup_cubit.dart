import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../constants/constant_files.dart';
import '../../constants/constant_text.dart';
import '../../models/response/login_response.dart';
import '../../models/response/user_detail_response_model.dart';
import '../../utils/user_session_manager.dart';
import 'domain/sign_up_repository.dart';
import 'package:egmfoundation/models/request/registration_model.dart';

part 'signup_state.dart';

@Injectable()
class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.repository) : super(SignupInitial());
  SignUpRepository repository;

  String? fNameValidation = "";
  String? lNameValidation = "";
  String? userNameValidation = "";
  String? passwordValidation = "";

  Future<void> getRegistration(
      String fName, String lName, String? email, String password) async {
    emit(SignupLoading());
    final loginRequest = RegistrationRequest(
        fName: fName,
        lName: lName,
        userName: email,
        email: email,
        password: password,
        approvalId: 1,
        isPasswordChangeRequired: false,
        roleId: 3,
        defaultLocaleId: 1);
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, LoginResponse?> loginResult =
        await repository.getRegistration(json);

    loginResult.fold(
      (failure) => emit(SignupError(message: failure.message)),
      (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(LoginResponse response) {
    if (response.booleanModel?.result == true) {
      getUserDetail("${response.booleanModel?.id ?? ""}");
    } else {
      emit(SignupError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<void> getUserDetail(String? id) async {
    final Either<ErrorException, UserDetailResponseModel?> userDetailResult =
        await repository.getUserDetailLogin(id);

    userDetailResult.fold(
      (failure) => emit(SignupError(message: failure.message)),
      (response) => _handleUserDetailResponse(response!),
    );
  }

  void _handleUserDetailResponse(UserDetailResponseModel response) {
    if (response.result == false) {
      final userModel = response.userModel;
      UserSessionManager.saveLogin(true);
      UserSessionManager.saveEmail(userModel?.email ?? "");
      UserSessionManager.saveUserId("${userModel?.userId ?? ""}");
      UserSessionManager.saveFName(userModel?.fName ?? "");
      UserSessionManager.saveLName(userModel?.lName ?? "");
      UserSessionManager.saveUserName(userModel?.userName ?? "");
      UserSessionManager.saveFullName(userModel?.fullName ?? "");
      UserSessionManager.saveUserImg(userModel?.profileImageName ?? "");
      UserSessionManager.saveRoleId("${userModel?.roleId ?? ""}");

      emit(SignupSuccess(message: response.message));
    } else {
      emit(SignupError(message: response.message));
    }
  }

  Future<bool> registrationValidations(BuildContext context, String fName,
      String lName, String email, String password) async {
    fNameValidation = fName == "" ? LangStrings.fNameEmptyVali(context) : "";
    lNameValidation = lName == "" ? LangStrings.lNameEmptyVali(context) : "";
    userNameValidation = email == ""
        ? LangStrings.emailEmptyVali(context)
        : !emailRegex.hasMatch(email)
            ? LangStrings.emailPatternVali(context)
            : "";
    passwordValidation =
        password == "" ? LangStrings.passEmptyVali(context) : "";
    bool isValid =
        userNameValidation == "" && passwordValidation == "" ? true : false;

    emit(SignupValidation());
    return isValid;
  }
}
