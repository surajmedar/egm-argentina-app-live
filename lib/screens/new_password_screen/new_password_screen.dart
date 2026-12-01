import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/router_name.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/dialog_box.dart';
import 'new_password_cubit.dart';

class NewPasswordScreen extends StatefulWidget {
  final String arguments;

  const NewPasswordScreen({Key? key, required this.arguments})
    : super(key: key);

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewPasswordCubit>();
    return Scaffold(
      body: SingleChildScrollView(
        child: BlocConsumer<NewPasswordCubit, NewPasswordState>(
          listener: (context, state) {
            if (state is NewPasswordSuccess) {
              showDialog(
                context: context,
                builder: (context) {
                  return Builder(
                    builder: (context) {
                      return DialogBox(
                        text: LangStrings.succLbl(context),
                        name: LangStrings.passChangeSucLbl(context),
                        secname: LangStrings.okLbl(context),
                        fun: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            RouterName.login,
                            (route) => false,
                          );
                        },
                      );
                    },
                  );
                },
              );
            }
            if (state is NewPasswordError) {
              CommonLoading.showSnackBar(
                context,
                LangStrings.failedMsg(context),
                SnackBarTypes.failure,
              );
            }
            if (state is NewPasswordNotMatch) {
              CommonLoading.showSnackBar(
                context,
                LangStrings.matchPass(context),
                SnackBarTypes.failure,
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  Center(
                    child: SvgPicture.asset("$svgAssetsBasePath/lock.svg"),
                  ),
                  const SizedBox(height: 40),
                  CustomText(
                    text: LangStrings.createNewPassLbl(context),
                    size: extraLargeFont,
                    clr: black000000Color,
                    fontWeight: medium,
                  ),
                  Text(
                    LangStrings.yourNewPassLbl(context),
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontWeight: normal,
                        color: lightGrey757575Color,
                        fontSize: smallFont,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  CustomTextField(
                    suffix: true,
                    obSecure: true,
                    type: "",
                    hintText: LangStrings.newPassLbl(context),
                    textController: newPasswordController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                    errorText: cubit.passwordValidation,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    suffix: true,
                    obSecure: true,
                    type: "",
                    hintText: LangStrings.confPass(context),
                    textController: confirmPasswordController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                    errorText: cubit.confPasswordValidation,
                  ),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.pleaseEnterLbl(context),
                    textController: otpController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/sms.svg",
                    errorText: cubit.otpValidation,
                  ),
                  const SizedBox(height: 20),
                  ButtonWidget(
                    isLoading: state is NewPasswordLoading,
                    text: LangStrings.confLbl(context),
                    containerColor: orangeFEBB22Color,
                    fun: () {
                      cubit
                          .newPassValidations(
                            context,
                            newPasswordController.text,
                            confirmPasswordController.text,
                            otpController.text,
                          )
                          .then((val) {
                            if (val == true) {
                              if (context.mounted) {
                                FocusScope.of(
                                  context,
                                ).requestFocus(FocusNode());
                                cubit.newPass(
                                  int.tryParse(widget.arguments),
                                  newPasswordController.text,
                                  otpController.text,
                                );
                              }
                            }
                          });
                    },
                    width: double.infinity,
                    height: 45,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
