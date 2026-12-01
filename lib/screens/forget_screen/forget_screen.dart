import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/dialog_box.dart';
import 'forget_password_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';

class ForgetScreen extends StatefulWidget {
  const ForgetScreen({Key? key}) : super(key: key);

  @override
  ForgetScreenState createState() => ForgetScreenState();
}

class ForgetScreenState extends State<ForgetScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgetPasswordCubit>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        decoration: commonGradientContainer(),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
            listener: (context, state) {
              if (state is ForgetPasswordSuccess) {
                _showSuccessDialog(context, cubit);
              } else if (state is ForgetPasswordError) {
                CommonLoading.showSnackBar(context,
                    LangStrings.noDataLbl(context), SnackBarTypes.failure);
              }
            },
            builder: _blocBuilder,
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, ForgetPasswordCubit cubit) {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          text: LangStrings.succLbl(context),
          name:
              "${LangStrings.otpSentLbl(context)}\n${LangStrings.emailLbl(context)} ${emailController.text.trim()}",
          secname: LangStrings.okLbl(context),
          fun: () {
            Navigator.pop(context);
            final uId = cubit.userID;
            Navigator.popAndPushNamed(context, RouterName.newPasswordScreen,
                arguments: uId.toString());
          },
        );
      },
    );
  }

  Widget _blocBuilder(BuildContext context, ForgetPasswordState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 100),
          _buildLogo(),
          const SizedBox(height: 60),
          _buildTitle(context),
          _buildSubtitle(context),
          const SizedBox(height: 40),
          _buildEmailTextField(context),
          const SizedBox(height: 20),
          _buildSubmitButton(context, state),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: SvgPicture.asset("$svgAssetsBasePath/key.svg"),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return CustomText(
      text: LangStrings.forgotPassLbl(context),
      size: doubleExtraLargeFont,
      clr: whiteFFFFFFColor,
      fontWeight: medium,
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      LangStrings.dontWorrLbl(context),
      style: GoogleFonts.roboto(
        textStyle: const TextStyle(
          fontWeight: normal,
          color: whiteFFFFFFColor,
          fontSize: smallFont,
        ),
      ),
    );
  }

  Widget _buildEmailTextField(BuildContext context) {
    final cubit = context.read<ForgetPasswordCubit>();
    return CustomTextField(
      suffix: false,
      obSecure: false,
      type: "",
      hintText: LangStrings.emailLbl(context),
      textController: emailController,
      prefix: true,
      prefixIcon: "$svgAssetsBasePath/sms.svg",
      errorText: cubit.emailValidation,
    );
  }

  Widget _buildSubmitButton(BuildContext context, ForgetPasswordState state) {
    final cubit = context.read<ForgetPasswordCubit>();
    return ButtonWidget(
      isLoading: state is ForgetPasswordLoading,
      text: LangStrings.submitLbl(context),
      containerColor: orangeFEBB22Color,
      fun: () {
        cubit
            .forgetPassValidations(context, emailController.text)
            .then((value) {
          if (value) {
            if (context.mounted) {
              FocusScope.of(context).unfocus();
            }
            cubit.getRegistration(emailController.text);
          }
        });
      },
      width: double.infinity,
      height: 45,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    otpController.dispose();
    super.dispose();
  }
}
