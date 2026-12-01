import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../constants/constant_files.dart';
import '../../network/api_enum.dart';
import 'domain/change_pass_repository.dart';
import '../../models/response/common_response_model.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:egmfoundation/models/request/reset_password_request_model.dart';

part 'change_pass_state.dart';

@Injectable()
class ChangePassCubit extends Cubit<ChangePassState> {
  ChangePassCubit(this.repository) : super(ChangePassInitial());
  final ChangePassRepository repository;
  String? oldPassValidation = "";
  String? newPassValidation = "";
  String? confPassValidation = "";

  Future<void> changePass(
    String newPassword,
    String confirmPassword,
      String? existingPassword,
  ) async {
    emit(ChangePassLoading());
    final loginRequest = ResetPasswordRequestModel(
        userId: int.tryParse(UserSessionManager.getUserId()),
        existingPassword: existingPassword,
        newPassword: newPassword,
        retypePassword: confirmPassword);
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, CommonResponseModel?> changePassResult =
        await repository.changePassword(json);

    changePassResult.fold(
      (failure) => emit(ChangePassError(message: failure.message)),
      (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(CommonResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(ChangePassSuccess());
    } else {
      emit(ChangePassError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  passValidations(BuildContext context, String password, String confPassword,
      String oldPassword) async {
    newPassValidation = password == "" ? LangStrings.newPassLbl(context) : "";
    confPassValidation =
        confPassword == "" ? LangStrings.confPass(context) : "";
    oldPassValidation =
        oldPassword == "" ? LangStrings.oldPassLbl(context) : "";
    if (password != confPassword) {
      emit(PassNotMatched());
      return false;
    }
    emit(ChangePassValidation());
    return newPassValidation == "" &&
            confPassValidation == "" &&
            oldPassValidation == ""
        ? true
        : false;
  }
}
