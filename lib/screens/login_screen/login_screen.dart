import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:egmfoundation/screens/login_screen/login_cubit.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/language_provider/language_screen.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';
import '../../utils/router_name.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _checkLanguageCode();
  }

  void _checkLanguageCode() {
    if (UserSessionManager.getLanguageCode().isEmpty) {
      Future.delayed(const Duration(microseconds: 500), () {
        _showLanguageBottomSheet();
      });
    }
  }

  void _showLanguageBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(callBack: () {});
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    return Container(
      decoration: commonGradientContainer(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: BlocConsumer<LoginCubit, LoginState>(
              listener: (context, state) {
                if (state is LoginSuccess) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RouterName.landingScreen,
                    (route) => false,
                  );
                } else if (state is LoginError) {
                  CommonLoading.showSnackBar(
                    context,
                    state.message ?? "",
                    SnackBarTypes.failure,
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 150),
                    Center(
                      child: CustomText(
                        text: LangStrings.welcomeBackLbl(context),
                        size: doubleExtraLargeFont,
                        clr: whiteFFFFFFColor,
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(height: 50),
                    CustomTextField(
                      suffix: false,
                      obSecure: false,
                      type: "email",
                      hintText: LangStrings.emailPlHolder(context),
                      textController: emailController,
                      prefix: true,
                      prefixIcon: "$svgAssetsBasePath/sms.svg",
                      errorText: cubit.userNameValidation,
                    ),
                    const SizedBox(height: 4),
                    CustomTextField(
                      suffix: true,
                      obSecure: true,
                      type: "",
                      hintText: LangStrings.passwordPlHolder(context),
                      textController: passwordController,
                      prefix: true,
                      prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                      errorText: cubit.passwordValidation,
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouterName.forgotPassword,
                          );
                        },
                        child: CustomText(
                          text: LangStrings.forgotPassLbl(context),
                          size: mediumFont,
                          clr: Colors.amber,
                          fontWeight: normal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ButtonWidget(
                      isLoading: state is LoginLoading,
                      text: LangStrings.signInBtn(context),
                      containerColor: orangeFEBB22Color,
                      fun: () {
                        cubit
                            .loginValidations(
                              context,
                              emailController.text,
                              passwordController.text,
                            )
                            .then((value) {
                              if (value) {
                                if (context.mounted) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(FocusNode());
                                  cubit.getLogin(
                                    emailController.text,
                                    passwordController.text,
                                  );
                                }
                              }
                            });
                      },
                      width: double.infinity,
                      height: 45,
                    ),
                    const SizedBox(height: 20),
                    _buildSignUpRow(context),
                    const SizedBox(height: 20),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            text: '${LangStrings.dontHaveAccountLbl(context)} ',
            style: const TextStyle(
              fontSize: mediumFont,
              fontWeight: normal,
              color: whiteFFFFFFColor,
            ),
            children: <TextSpan>[
              TextSpan(
                text: LangStrings.signUpLbl(context),
                style: const TextStyle(
                  fontSize: mediumFont,
                  color: Colors.amber,
                  fontWeight: normal,
                ),
                recognizer:
                    TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pushNamed(context, RouterName.signup);
                      },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
