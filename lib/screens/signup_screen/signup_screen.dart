import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/screens/signup_screen/signup_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final fNameController = TextEditingController();
  final lNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignupCubit>();
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: commonGradientContainer(),
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: BlocConsumer<SignupCubit, SignupState>(
            listener: (context, state) {
              if(state is SignupSuccess){
                CommonLoading.showSnackBar(context, LangStrings.dataAddLbl(context), SnackBarTypes.success);
                Navigator.pushNamedAndRemoveUntil(context,
                  RouterName.landingScreen, (route) => false,);
              } else if(state is SignupError){
                CommonLoading.showSnackBar(context, state.message ?? "", SnackBarTypes.failure);
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 80,
                  ),
                  Center(
                    child: CustomText(
                        text: LangStrings.createAccountLbl(context),
                        size: doubleExtraLargeFont,
                        clr: whiteFFFFFFColor,
                        fontWeight: medium),
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.fNamePlHolder(context),
                    textController: fNameController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/user.svg",
                    errorText: cubit.fNameValidation,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.lNamePlHolder(context),
                    textController: lNameController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/user.svg",
                    errorText: cubit.lNameValidation,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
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
                  const SizedBox(
                    height: 10,
                  ),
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
                  const SizedBox(
                    height: 10,
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  ButtonWidget(
                    text: LangStrings.signUpLbl(context),
                    containerColor: orangeFEBB22Color,
                    isLoading: state is SignupLoading,
                    fun: () {
                      cubit.registrationValidations(
                          context,
                          fNameController.text,
                          lNameController.text,
                          emailController.text,
                          passwordController.text).then((value) {
                        if (value) {
                          if (context.mounted) {
                            FocusScope.of(context).requestFocus(FocusNode());
                            cubit.getRegistration(
                                fNameController.text, lNameController.text,
                                emailController.text, passwordController.text);
                          }
                        }
                      });
                    },
                    width: double.infinity,
                    height: 45,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  lastText(),
                  const Spacer()
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  lastText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomText(
            text: LangStrings.alrActLbl(context),
            size: mediumFont,
            clr: whiteFFFFFFColor,
            fontWeight: normal),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, RouterName.login);
          },
          child: CustomText(
              text: LangStrings.signInBtn(context),
              size: mediumFont,
              clr: Colors.amber,
              fontWeight: normal),
        ),
      ],
    );
  }

}
