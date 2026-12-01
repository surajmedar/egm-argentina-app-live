import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/request/forg_pass_req_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../constants/constant_files.dart';
import '../../constants/constant_text.dart';
import '../../models/response/login_response.dart';
import '../../network/api_enum.dart';
import 'domain/forget_password_repository.dart';

part 'forget_password_state.dart';

@Injectable()
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this.repository) : super(ForgetPasswordInitial());
  ForgetPasswordRepository repository;

  String? emailValidation = "";
  int? userID = 0;

  Future<void> getRegistration(String? email) async {
    emit(ForgetPasswordLoading());
    final forgetReq = ForgetPassReqModel(
      userName: email,
       );
    final json = jsonEncode(forgetReq);
    final Either<ErrorException, LoginResponse?> forgetResult =
    await repository.forgetPassword(json);

    forgetResult.fold(
          (failure) => emit(ForgetPasswordError(message: failure.message)),
          (response) => _handleLoginResponse(response!),
    );
  }

  void _handleLoginResponse(LoginResponse response) {
    if (response.booleanModel?.result ?? true) {
      userID = response.booleanModel?.id ?? 0;
       emit(ForgetPasswordSuccess());
    } else {
      emit(ForgetPasswordError(message: response.booleanModel?.errorMessage ?? ""));
    }
  }

  Future<bool> forgetPassValidations( BuildContext context, String email) async {
    emailValidation = email == ""
        ? LangStrings.emailEmptyVali(context)
        : !emailRegex.hasMatch(email)
        ? LangStrings.emailPatternVali(context)
        : "";

    emit(ForgetPasswordValid());
    bool isValid = emailValidation == "" ? true : false;
    return isValid;
  }
}
