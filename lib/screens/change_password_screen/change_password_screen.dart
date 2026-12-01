import 'package:egmfoundation/constants/constant_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/router_name.dart';
import '../../utils/user_session_manager.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import 'change_pass_cubit.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final passwordController = TextEditingController();
  final confPasswordController = TextEditingController();
  final oldPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChangePassCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(
          callBack: () {},
        ),
        leading: Builder(
            builder: (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Image.asset(
                    CommonImage.drawerImage,
                    height: 30,
                  ),
                ))),
      ),
      drawer: const CommonDrawer(),
      body: SingleChildScrollView(
        child: BlocConsumer<ChangePassCubit, ChangePassState>(
          listener: (context, state) {
            if (state is ChangePassSuccess) {
              UserSessionManager.clearSession();
              CommonLoading.showSnackBar(
                  context,
                  "${LangStrings.passChangeSucLbl(context)}!!",
                  SnackBarTypes.success);
              Navigator.pushNamedAndRemoveUntil(
                  context, RouterName.login, (Route route) => false);
            } else if(state is PassNotMatched){
              CommonLoading.showSnackBar(context,
                  LangStrings.passNotMatchVali(context), SnackBarTypes.failure);
            } else if(state is ChangePassError){
              CommonLoading.showSnackBar(context,
                  state.message ?? "", SnackBarTypes.failure);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                      text: "${LangStrings.oldPassLbl(context)} :",
                      size: mediumFont,
                      clr: black000000Color,
                      fontWeight: medium),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomTextField(
                    suffix: true,
                    obSecure: true,
                    type: "",
                    hintText: LangStrings.oldPassLbl(context),
                    textController: oldPasswordController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                    errorText: cubit.oldPassValidation,
                  ),
                  CustomText(
                      text: "${LangStrings.newPassLbl(context)} :",
                      size: mediumFont,
                      clr: black000000Color,
                      fontWeight: medium),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomTextField(
                    suffix: true,
                    obSecure: true,
                    type: "",
                    hintText: LangStrings.newPassLbl(context),
                    textController: passwordController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                    errorText: cubit.newPassValidation,
                  ),
                  CustomText(
                      text: "${LangStrings.confPass(context)} :",
                      size: mediumFont,
                      clr: black000000Color,
                      fontWeight: medium),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomTextField(
                    suffix: true,
                    obSecure: true,
                    type: "",
                    hintText: LangStrings.confPass(context),
                    textController: confPasswordController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/passwordcheck.svg",
                    errorText: cubit.confPassValidation,
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        color: whiteFFFFFFColor,
        child: BlocBuilder<ChangePassCubit, ChangePassState>(
          builder: (context, state) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: ButtonWidget(
                  isLoading: state is ChangePassLoading,
                  text: LangStrings.submitLbl(context),
                  containerColor: orangeFEBB22Color,
                  fun: () {
                    cubit
                        .passValidations(
                      context,
                      passwordController.text,
                      confPasswordController.text,
                      oldPasswordController.text,
                    ).then((value) {
                      if(value){
                        cubit.changePass(
                          passwordController.text,
                          confPasswordController.text,
                          oldPasswordController.text,
                        );
                      }
                    });
                  },
                  width: double.infinity,
                  height: 40,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
