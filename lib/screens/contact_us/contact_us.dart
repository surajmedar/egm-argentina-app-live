import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text_field.dart';
import 'contact_us_cubit.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final emailController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final numberController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    initialApi();
  }
  void initialApi() {
    final cubit = context.read<ContactUsCubit>();
    cubit.getPhoneCode();
  }
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContactUsCubit>();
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
      body: BlocConsumer<ContactUsCubit, ContactUsState>(
        listener: (context, state) {
          if (state is ContactUsSuccess) {
            CommonLoading.showSnackBar(context,
                LangStrings.dataAddedLbl(context), SnackBarTypes.success);
            Navigator.pop(context);
          }
          if (state is ContactUsError) {
            CommonLoading.showSnackBar(
                context, state.message ?? "", SnackBarTypes.failure);
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return Scrollbar(
            thumbVisibility: true,
            trackVisibility: true,
            thickness: 3,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(
                        firstNameController,
                        LangStrings.firstNameLbl(context),
                        "",
                        "$svgAssetsBasePath/user.svg",
                        cubit.firstNameValidation),
                    _buildTextField(
                        lastNameController,
                        LangStrings.lastNameLbl(context),
                        "",
                        "$svgAssetsBasePath/user.svg",
                        cubit.lastNameValidation),
                    _buildTextField(
                        emailController,
                        LangStrings.emailPlHolder(context),
                        "email",
                        "$svgAssetsBasePath/sms.svg",
                        cubit.emailValidation),
                    _buildPhoneNumberField(cubit),
                    _buildTextField(messageController, "message", "",
                        "$svgAssetsBasePath/sms.svg", cubit.messageValid),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: ButtonWidget(
              isLoading: false,
              text: LangStrings.confLbl(context),
              containerColor: orangeFEBB22Color,
              fun: () => _handleValidation(cubit,context),
              width: double.infinity,
              height: 40,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      String type, String prefixIcon, String? errorColor) {
    return type == "number"
        ? CustomNumberField(
            suffix: false,
            obSecure: false,
            type: type,
            maxLength: 10,
            hintText: hint,
            textController: controller,
            prefix: true,
            prefixIcon: prefixIcon,
            errorColor: errorColor?.isNotEmpty,
          )
        : CustomTextField(
            suffix: false,
            obSecure: false,
            type: type,
            hintText: hint,
            textController: controller,
            prefix: true,
            prefixIcon: prefixIcon,
            errorColor: errorColor?.isNotEmpty,
          );
  }

  Widget _buildPhoneNumberField(ContactUsCubit cubit) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _showPhoneCodeDialog(cubit),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 13.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: greyWhiteE7DFDFColor),
              borderRadius: const BorderRadius.all(Radius.circular(5.0)),
            ),
            child: Text(cubit.selectedCountryCode,
                style: const TextStyle(color: Colors.black)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildTextField(
              numberController,
              LangStrings.contactNumberLbl(context),
              "number",
              "$svgAssetsBasePath/call.svg",
              cubit.phoneValidation),
        ),
      ],
    );
  }

  Future<void> _handleValidation(ContactUsCubit cubit, BuildContext context) async {
    final isValid = await cubit.contactValidations(
      context,
      firstNameController.text,
      lastNameController.text,
      emailController.text,
      numberController.text,
      messageController.text,
    );

    if (isValid) {

      await cubit.saveContact(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        email: emailController.text,
        countryPhoneCode: cubit.selectedCountryCode,
        number:  numberController.text,
        message: messageController.text
      );
    }
  }
  Future<void> _showPhoneCodeDialog(ContactUsCubit cubit) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: SizedBox(
            height: 500,
            child: cubit.phoneCodeList?.isEmpty ?? true
                ? Text(LangStrings.noDataLbl(context))
                : ListView.builder(
              shrinkWrap: true,
              itemCount: cubit.phoneCodeList?.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(cubit.phoneCodeList![index].text ?? ""),
                  onTap: () {
                    setState(() {
                      cubit.selectedCountryCode =
                          cubit.phoneCodeList![index].id ?? "";
                    });
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
