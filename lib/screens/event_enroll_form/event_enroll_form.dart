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
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import '../teacher_registration_form/teacher_registration_cubit.dart';

class EventEnrollForm extends StatefulWidget {
  const EventEnrollForm({super.key});

  @override
  State<EventEnrollForm> createState() => _EventEnrollFormState();
}

class _EventEnrollFormState extends State<EventEnrollForm> {
  String? selectedEvent = "";
  String? selectGroupChild = "";
  String? selectSchool = "";

  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() async {
    context.read<TeacherRegistrationCubit>().getEvent();
    context.read<TeacherRegistrationCubit>().getChildren();
    context.read<TeacherRegistrationCubit>().getSchool();
    context.read<TeacherRegistrationCubit>().getPhoneCode();
    selectedEvent = LangStrings.selectEventLbl(context);
    selectGroupChild = LangStrings.selectGroupChildLbl(context);
    selectSchool = LangStrings.selectSchoolLbl(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TeacherRegistrationCubit>();
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
            backgroundColor: whiteFFFFFFColor,
            automaticallyImplyLeading: false,
            toolbarHeight: 70,
            elevation: 0.0,
            flexibleSpace: AllAppBar(
              callBack: () {
                initialApi();
              },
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
                    )))),
        drawer: const CommonDrawer(),
        body: BlocConsumer<TeacherRegistrationCubit, TeacherRegistrationState>(
          listener: (context, state) {
            if (state is TeacherRegistrationEventEnroll) {
              CommonLoading.showSnackBar(
                  context,
                  LangStrings.dataAddLbl(context),
                  SnackBarTypes.success);
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Scrollbar(
                thumbVisibility: true,
                trackVisibility: true,
                thickness: 3,
                scrollbarOrientation: ScrollbarOrientation.left,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                            text: LangStrings.eveEnrolLbl(context),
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
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: SizedBox(
                                        height: 500,
                                        child: cubit.phoneCodeList?.length ==
                                                    null ||
                                                (cubit.phoneCodeList?.isEmpty ??
                                                    false)
                                            ? Text(
                                                LangStrings.noDataLbl(context))
                                            : ListView.builder(
                                                shrinkWrap: true,
                                                itemCount:
                                                    cubit.phoneCodeList?.length,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return ListTile(
                                                    title: Text(cubit
                                                            .phoneCodeList?[
                                                                index]
                                                            .text ??
                                                        ""),
                                                    onTap: () {
                                                      setState(() {
                                                        cubit.selectedCountryCode =
                                                            cubit
                                                                    .phoneCodeList?[
                                                                        index]
                                                                    .id ??
                                                                "";
                                                      });
                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                  );
                                                },
                                              ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 13.0),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border:
                                        Border.all(color: greyWhiteE7DFDFColor),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5.0))),
                                child: Text(cubit.selectedCountryCode,
                                    style:
                                        const TextStyle(color: Colors.black)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: CustomTextField(
                                  suffix: false,
                                  obSecure: false,
                                  type: "number",
                                  hintText:
                                      LangStrings.contactEmptyVali(context),
                                  textController: cubit.numberController,
                                  prefix: true,
                                  prefixIcon: "$svgAssetsBasePath/sms.svg",
                                  errorColor: cubit.phoneValidation),
                            ),
                          ],
                        ),
                        Card(
                          color: whiteFFFFFFColor,
                          child: InkWell(
                            onTap: () {
                              cubit.selectEventListFun();
                              cubit.selectedEventValid = false;
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.only(left: 12, right: 10),
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: whiteFFFFFFColor,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(2)),
                                  border: Border.all(
                                      color: cubit.selectedEventValid == true
                                          ? redE74C3CColor
                                          : greysD4D4D4Color)),
                              child: Row(
                                children: [
                                  Text(selectedEvent ?? "",
                                      style: TextStyle(
                                        fontWeight: normal,
                                        color: cubit.selectedEventValid == true
                                            ? redE74C3CColor
                                            : lightGrey4A4A4AColor,
                                        fontSize: smallFont,
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                  const Spacer(),
                                  const Icon(Icons.arrow_drop_down_outlined)
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: cubit.selDrop,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.separated(
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                height: 5,
                              ),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: cubit.eventList?.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () {
                                    cubit.selectEventListFun();
                                    selectedEvent =
                                        cubit.eventList?[index].text;
                                    cubit.selectEventId =
                                        cubit.eventList?[index].id ?? 0;
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                        color: whiteFFFFFFColor,
                                        border: Border.all(
                                            color: greys9E9E9EColor)),
                                    child: CustomText(
                                        text:
                                            cubit.eventList?[index].text ?? "",
                                        size: mediumFont,
                                        clr: greys9E9E9EColor,
                                        fontWeight: normal),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: whiteFFFFFFColor,
                          child: TextField(
                            controller: cubit.churchController,
                            decoration: InputDecoration(
                                fillColor: whiteFFF5F5F5Color,
                                hintText: LangStrings.churchLbl(context),
                                hintStyle: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontWeight: normal,
                                      fontSize: smallFont,
                                      color: cubit.churchValid == true
                                          ? redE74C3CColor
                                          : greys777777Color),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12.0),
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
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: whiteFFFFFFColor,
                          child: InkWell(
                            onTap: () {
                              cubit.selectChildrenListFun();
                              cubit.childrenValid = false;
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.only(left: 12, right: 10),
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: whiteFFFFFFColor,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(2)),
                                  border: Border.all(
                                      color: cubit.childrenValid == true
                                          ? redE74C3CColor
                                          : greysD4D4D4Color)),
                              child: Row(
                                children: [
                                  Text(selectGroupChild ?? "",
                                      style: TextStyle(
                                        fontWeight: normal,
                                        color: cubit.childrenValid == true
                                            ? redE74C3CColor
                                            : lightGrey4A4A4AColor,
                                        fontSize: smallFont,
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                  const Spacer(),
                                  const Icon(Icons.arrow_drop_down_outlined)
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: cubit.selChildrenDrop,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.separated(
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                height: 5,
                              ),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: cubit.childrenList?.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () {
                                    cubit.selectChildrenListFun();
                                    selectGroupChild =
                                        cubit.childrenList?[index].text;
                                    cubit.selectChildrenId =
                                        cubit.childrenList?[index].id ?? 0;
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                        color: whiteFFFFFFColor,
                                        border: Border.all(
                                            color: greys9E9E9EColor)),
                                    child: CustomText(
                                        text: cubit.childrenList?[index].text ??
                                            "",
                                        size: mediumFont,
                                        clr: greys9E9E9EColor,
                                        fontWeight: normal),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: whiteFFFFFFColor,
                          child: InkWell(
                            onTap: () {
                              cubit.selectSchoolListFun();
                              cubit.schoolValid = false;
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.only(left: 12, right: 10),
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: whiteFFFFFFColor,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(2)),
                                  border: Border.all(
                                      color: cubit.schoolValid == true
                                          ? redE74C3CColor
                                          : greysD4D4D4Color)),
                              child: Row(
                                children: [
                                  Text(selectSchool ?? "",
                                      style: TextStyle(
                                        fontWeight: normal,
                                        color: cubit.schoolValid == true
                                            ? redE74C3CColor
                                            : lightGrey4A4A4AColor,
                                        fontSize: smallFont,
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                  const Spacer(),
                                  const Icon(Icons.arrow_drop_down_outlined)
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: cubit.selSchoolDrop,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.separated(
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                height: 5,
                              ),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: cubit.schoolList?.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () {
                                    cubit.selectSchoolListFun();
                                    selectSchool =
                                        cubit.schoolList?[index].text;
                                    cubit.selectSchoolId =
                                        cubit.schoolList?[index].id ?? 0;
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                        color: whiteFFFFFFColor,
                                        border: Border.all(
                                            color: greys9E9E9EColor)),
                                    child: CustomText(
                                        text:
                                            cubit.schoolList?[index].text ?? "",
                                        size: mediumFont,
                                        clr: greys9E9E9EColor,
                                        fontWeight: normal),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        bottomNavigationBar:
            BlocBuilder<TeacherRegistrationCubit, TeacherRegistrationState>(
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: InkWell(
                onTap: () {
                  cubit
                      .eventValidation(
                    context,
                          name: cubit.nameController.text,
                          email: cubit.emailController.text,
                          number: cubit.numberController.text,
                          selectEvent: selectedEvent,
                          churchName: cubit.churchController.text,
                          selectChildren: selectGroupChild,
                          selectSchoolPar: selectSchool)
                      .then((val) {
                    if (val == true) {
                      cubit.saveEvent(
                        cubit.nameController.text,
                        cubit.emailController.text,
                        cubit.numberController.text,
                        cubit.selectedCountryCode,
                        cubit.selectEventId,
                        cubit.eventRandom,
                        cubit.churchController.text,
                        cubit.selectChildrenId,
                        cubit.selectSchoolId,
                      );
                    }
                  });
                },
                child: SafeArea(
                  child: Container(
                    width: double.infinity,
                    height: 40,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF0000),
                            Color(0xFFFF7878),
                            Color(0xFFFF0000),
                            Color(0xFFFF7878),
                            Color(0xFFFF0000),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        color: redF15151Color,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: state is TeacherRegistrationEventLoad
                          ? const SizedBox(
                              height: 15,
                              width: 15,
                              child: CircularProgressIndicator(
                                color: whiteFFFFFFColor,
                                strokeWidth: 1,
                              ))
                          : Text(
                              LangStrings.submitLbl(context),
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  fontWeight: bold,
                                  fontSize: largeMediumFont,
                                  color: whiteFFFFFFColor,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
