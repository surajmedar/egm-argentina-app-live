import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../constants/constant_files.dart';
import '../../models/request/new_password_request_model.dart';
import '../../models/response/login_response.dart';
import '../../network/api_enum.dart';
import 'domain/new_password_repository.dart';

part 'new_password_state.dart';

@Injectable()
class NewPasswordCubit extends Cubit<NewPasswordState> {
  NewPasswordCubit(this.repository) : super(NewPasswordInitial());

  final NewPasswordRepository repository;
  String? passwordValidation = "";
  String? confPasswordValidation = "";
  String? otpValidation = "";

  Future<void> newPass(
    int? userId,
    String? password,
    String? otp,
  ) async {
    emit(NewPasswordLoading());
    final newPassReq = NewPassReqModel(
      userId: userId,
      password: password,
      otp: otp,
    );
    final json = jsonEncode(newPassReq);
    final Either<ErrorException, LoginResponse?> forgetResult =
        await repository.newPassword(json);

    forgetResult.fold(
      (failure) => emit(NewPasswordError(message: failure.message)),
      (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(LoginResponse response) {
    if (response.booleanModel?.result ?? false) {
      emit(NewPasswordSuccess());
    } else {
      emit(
          NewPasswordError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<bool> newPassValidations(BuildContext context, String password,
      String confPass, String? otp) async {
    passwordValidation = password == "" ? LangStrings.newPassLbl(context) : "";
    confPasswordValidation =
        confPass == "" ? LangStrings.confPass(context) : "";
    otpValidation = otp == "" ? LangStrings.pleaseEnterLbl(context) : "";
    if (password != confPass) {
      emit(NewPasswordNotMatch());
      return false;
    }
    emit(NewPasswordVal());
    return passwordValidation == "" &&
            confPasswordValidation == "" &&
            otpValidation == ""
        ? true
        : false;
  }
}
