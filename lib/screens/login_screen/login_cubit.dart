import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/constant_text.dart';
import 'package:egmfoundation/models/request/login_request.dart';
import 'package:egmfoundation/models/response/login_response.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:egmfoundation/screens/login_screen/domain/login_repository.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/user_detail_response_model.dart';

part 'login_state.dart';

@Injectable()
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repository) : super(LoginInitial());
  final LoginRepository repository;

  String? userNameValidation = "";
  String? passwordValidation = "";

  Future<void> getLogin(String? email, String password) async {
    emit(LoginLoading());
    final loginRequest = LoginRequest(userName: email, password: password);
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, LoginResponse?> loginResult =
        await repository.getLogin(json);

    loginResult.fold(
      (failure) => emit(LoginError(message: failure.message)),
      (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(LoginResponse response) {
    if (response.booleanModel?.result == true) {
      getUserDetail("${response.booleanModel?.id ?? ""}");
    } else {
      emit(LoginError(message: response.booleanModel?.message ?? ""));
    }
  }

  Future<void> getUserDetail(String? id) async {
    final Either<ErrorException, UserDetailResponseModel?> userDetailResult =
        await repository.getUserDetailLogin(id);

    userDetailResult.fold(
      (failure) => emit(LoginError(message: failure.message)),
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
      UserSessionManager.saveMediaPathUrl(userModel?.mediaPath ?? "");
      UserSessionManager.saveMediaUniquePathUrl(
          userModel?.mediaUniqueName ?? "");

      emit(LoginSuccess(message: response.message));
    } else {
      emit(LoginError(message: response.message));
    }
  }

  Future<bool> loginValidations(
      BuildContext context, String email, String password) async {
    userNameValidation = email == ""
        ? LangStrings.emailEmptyVali(context)
        : !emailRegex.hasMatch(email)
            ? LangStrings.emailPatternVali(context)
            : "";
    passwordValidation =
        password == "" ? LangStrings.passEmptyVali(context) : "";
    bool isValid =
        userNameValidation == "" && passwordValidation == "" ? true : false;

    emit(LoginValidation());
    return isValid;
  }
}
