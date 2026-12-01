import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import 'contribute_save_cubit.dart';

class ContributeSave extends StatefulWidget {
  const ContributeSave({super.key});

  @override
  State<ContributeSave> createState() => _ContributeSaveState();
}

class _ContributeSaveState extends State<ContributeSave> {
  bool volunteer = false;
  bool publisher = false;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContributeSaveCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(callBack: () {},),
        leading: Builder(
            builder: (context) =>
                InkWell(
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
      body: BlocConsumer<ContributeSaveCubit, ContributeSaveState>(
        listener: (context, state) {
          if (state is ContributeSaves) {
            CommonLoading.showSnackBar(context,
                LangStrings.dataAddedLbl(context), SnackBarTypes.success);
            Navigator.pop(context);
          }
          if (state is ContributeError) {
            CommonLoading.showSnackBar(context,
                state.message ?? "", SnackBarTypes.failure);
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                      text: LangStrings.teachRegLbl(context),
                      size: extraLargeFont,
                      clr: black000000Color,
                      fontWeight: medium),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(LangStrings.regLbl(context),
                      style: GoogleFonts.roboto(
                        textStyle: const TextStyle(
                          fontWeight: normal,
                          color: lightGrey757575Color,
                          fontSize: smallFont,
                        ),
                      )),
                  const SizedBox(
                    height: 40,
                  ),
                  CustomTextField(
                      suffix: false,
                      obSecure: false,
                      type: "",
                      hintText: LangStrings.enterNameLbl(context),
                      textController: cubit.nameController,
                      prefix: true,
                      prefixIcon: "$svgAssetsBasePath/user.svg",
                      errorColor: cubit.nameValidation),
                  CustomTextField(
                      suffix: false,
                      obSecure: false,
                      type: "email",
                      hintText: LangStrings.enterEmailLbl(context),
                      textController: cubit.emailController,
                      prefix: true,
                      prefixIcon: "$svgAssetsBasePath/sms.svg",
                      errorColor: cubit.emailValidation),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final picked = await cubit.countryPicker
                              .showPicker(context: context);
                          if (picked != null) {
                            setState(() {
                              cubit.selectedCountryCode = picked.dialCode;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 13.0),
                          // margin: const  EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: greyWhiteE7DFDFColor),
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0))),
                          child: Text(cubit.selectedCountryCode,
                              style: const TextStyle(color: Colors.black)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: CustomNumberField(
                            suffix: false,
                            obSecure: false,
                            type: "number",
                            hintText: LangStrings.contactEmptyVali(context),
                            textController: cubit.numberController,
                            maxLength: 10,
                            prefix: true,
                            prefixIcon: "$svgAssetsBasePath/sms.svg",
                            errorColor: cubit.phoneValidation),
                      ),
                    ],
                  ),
                  TextField(
                    controller: cubit.churchController,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: whiteFFFFFFColor,
                        hintText: LangStrings.churchLbl(context),
                        hintStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              fontWeight: normal,
                              fontSize: smallFont,
                              color: cubit.churchValid == true
                                  ? redE74C3CColor
                                  : greys777777Color),
                        ),
                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: cubit.churchValid == true
                                  ? redE74C3CColor
                                  : greyWhiteE7DFDFColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: cubit.churchValid == true
                                    ? redE74C3CColor
                                    : greyWhiteE7DFDFColor)),
                        prefixIcon: Icon(
                          Icons.church_outlined,
                          color: cubit.churchValid == true
                              ? redE74C3CColor
                              : greys9E9E9EColor,
                        )),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CustomTextField(
                      suffix: false,
                      obSecure: false,
                      type: "",
                      hintText: LangStrings.enterTheAddressLbl(context),
                      textController: cubit.addressController,
                      prefix: true,
                      prefixIcon: "$svgAssetsBasePath/sms.svg",
                      errorColor: cubit.addressValidation),
                  Row(
                    children: [
                      Checkbox(
                        activeColor: redE74C3CColor,
                        value: volunteer,
                        onChanged: (bool? newValue) {
                          setState(() {
                            volunteer = newValue!;
                          });
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      Expanded(
                        child: CustomText(
                            text: LangStrings.asAVolunteerConferences(context),
                            size: mediumFont,
                            clr: black000000Color,
                            fontWeight: normal),
                      ),
                    ],
                  ),
                  Visibility(
                    visible: volunteer,
                    child: Card(
                      color: whiteFFFFFFColor,
                      child: TextField(
                        controller: cubit.volunteerDescriptionController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          fillColor: whiteFFF5F5F5Color,
                          hintText: LangStrings.vaulunteerDescLbl(context),
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                fontWeight: normal,
                                fontSize: smallFont,
                                color:
                                cubit.volunteerDescriptionValidation == true
                                    ? redE74C3CColor
                                    : greys777777Color),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 12.0),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                cubit.volunteerDescriptionValidation == true
                                    ? redE74C3CColor
                                    : greyWhiteE7DFDFColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color:
                                  cubit.volunteerDescriptionValidation == true
                                      ? redE74C3CColor
                                      : greyWhiteE7DFDFColor)),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        activeColor: redE74C3CColor,
                        value: publisher,
                        onChanged: (bool? newValue) {
                          setState(() {
                            publisher = newValue!;
                          });
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                       CustomText(
                        text: LangStrings.asAPublishedAuthor(context),
                        size: mediumFont,
                        clr: black000000Color,
                        fontWeight: normal, overFlow: TextOverflow.ellipsis,),
                    ],
                  ),
                  Visibility(
                    visible: publisher,
                    child: Card(
                      color: whiteFFFFFFColor,
                      child: TextField(
                        controller: cubit.publisherDescriptionController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          fillColor: whiteFFF5F5F5Color,
                          hintText: LangStrings.publishAuthorDescription(context),
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                fontWeight: normal,
                                fontSize: smallFont,
                                color:
                                cubit.publisherDescriptionValidation == true
                                    ? redE74C3CColor
                                    : greys777777Color),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 12.0),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                cubit.publisherDescriptionValidation == true
                                    ? redE74C3CColor
                                    : greyWhiteE7DFDFColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color:
                                  cubit.publisherDescriptionValidation == true
                                      ? redE74C3CColor
                                      : greyWhiteE7DFDFColor)),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<ContributeSaveCubit, ContributeSaveState>(
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.all(10),
            color: whiteFFFFFFColor,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: ButtonWidget(
                  isLoading: state is ContributeLoading,
                  text: LangStrings.submitLbl(context),
                  containerColor: orangeFEBB22Color,
                  fun: () {
                    cubit.validateContributions(
                      name: cubit.nameController.text,
                      email: cubit.emailController.text,
                      number: cubit.numberController.text,
                      address: cubit.addressController.text,
                      churchName: cubit.churchController.text,
                      volunteerDescription: cubit.volunteerDescriptionController
                          .text,
                      publisherDescription: cubit.publisherDescriptionController
                          .text,
                    ).then((val) {
                      if (val == true) {
                        cubit.saveContribution(
                         name: cubit.nameController.text,
                         email: cubit.emailController.text,
                         countryCode: cubit.selectedCountryCode,
                         phone: cubit.numberController.text,
                         address: cubit.addressController.text,
                         churchName: cubit.churchController.text,
                         asPublishedAuthor: publisher,
                         asVolunteer: volunteer,
                         volunteerDescription: cubit.volunteerDescriptionController.text,
                         publisherDescription: cubit.publisherDescriptionController.text,
                        );
                      }
                    });
                  },
                  width: double.infinity,
                  height: 40,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
